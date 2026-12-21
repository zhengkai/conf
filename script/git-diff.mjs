#!/usr/bin/env node
import { closeSync } from 'node:fs';
import { pipeline } from 'node:stream/promises';
import { isatty } from 'node:tty';

const fg = n => `\x1b[38;5;${n}m`;
const reset = '\x1b[0m';
const file = fg(222) + '\x1b[48;5;235m\x1b[1m';
const added = fg(118);
const removed = fg(208);
const hunk = fg(222);
const normal = fg(252);
const tabSize = 4;

// 与原脚本 mb_strwidth (PHP 8.3) 一致的双列字符范围。
const wide = new RegExp(String.raw`[
	\u1100-\u115f\u231a-\u231b\u2329-\u232a\u23e9-\u23ec\u23f0\u23f3\u25fd-\u25fe\u2614-\u2615
	\u2648-\u2653\u267f\u2693\u26a1\u26aa-\u26ab\u26bd-\u26be\u26c4-\u26c5\u26ce\u26d4\u26ea
	\u26f2-\u26f3\u26f5\u26fa\u26fd\u2705\u270a-\u270b\u2728\u274c\u274e\u2753-\u2755\u2757
	\u2795-\u2797\u27b0\u27bf\u2b1b-\u2b1c\u2b50\u2b55\u2e80-\u2e99\u2e9b-\u2ef3\u2f00-\u2fd5
	\u2ff0-\u2ffb\u3000-\u303e\u3041-\u3096\u3099-\u30ff\u3105-\u312f\u3131-\u318e\u3190-\u31e3
	\u31f0-\u321e\u3220-\u3247\u3250-\u4dbf\u4e00-\ua48c\ua490-\ua4c6\ua960-\ua97c\uac00-\ud7a3
	\uf900-\ufaff\ufe10-\ufe19\ufe30-\ufe52\ufe54-\ufe66\ufe68-\ufe6b\uff01-\uff60\uffe0-\uffe6
	\u{16fe0}-\u{16fe4}\u{16ff0}-\u{16ff1}\u{17000}-\u{187f7}\u{18800}-\u{18cd5}
	\u{18d00}-\u{18d08}\u{1aff0}-\u{1aff3}\u{1aff5}-\u{1affb}\u{1affd}-\u{1affe}
	\u{1b000}-\u{1b122}\u{1b150}-\u{1b152}\u{1b164}-\u{1b167}\u{1b170}-\u{1b2fb}\u{1f004}\u{1f0cf}
	\u{1f18e}\u{1f191}-\u{1f19a}\u{1f200}-\u{1f202}\u{1f210}-\u{1f23b}\u{1f240}-\u{1f248}
	\u{1f250}-\u{1f251}\u{1f260}-\u{1f265}\u{1f300}-\u{1f320}\u{1f32d}-\u{1f335}
	\u{1f337}-\u{1f37c}\u{1f37e}-\u{1f393}\u{1f3a0}-\u{1f3ca}\u{1f3cf}-\u{1f3d3}
	\u{1f3e0}-\u{1f3f0}\u{1f3f4}\u{1f3f8}-\u{1f43e}\u{1f440}\u{1f442}-\u{1f4fc}\u{1f4ff}-\u{1f53d}
	\u{1f54b}-\u{1f54e}\u{1f550}-\u{1f567}\u{1f57a}\u{1f595}-\u{1f596}\u{1f5a4}\u{1f5fb}-\u{1f64f}
	\u{1f680}-\u{1f6c5}\u{1f6cc}\u{1f6d0}-\u{1f6d2}\u{1f6d5}-\u{1f6d7}\u{1f6dd}-\u{1f6df}
	\u{1f6eb}-\u{1f6ec}\u{1f6f4}-\u{1f6fc}\u{1f7e0}-\u{1f7eb}\u{1f7f0}\u{1f90c}-\u{1f93a}
	\u{1f93c}-\u{1f945}\u{1f947}-\u{1f9ff}\u{1fa70}-\u{1fa74}\u{1fa78}-\u{1fa7c}
	\u{1fa80}-\u{1fa86}\u{1fa90}-\u{1faac}\u{1fab0}-\u{1faba}\u{1fac0}-\u{1fac5}
	\u{1fad0}-\u{1fad9}\u{1fae0}-\u{1fae7}\u{1faf0}-\u{1faf6}\u{20000}-\u{2fffd}
	\u{30000}-\u{3fffd}
]`.replace(/\s/g, ''), 'u');

function expandTabs(body) {
	// 每个制表符都对齐到 4 的倍数，只需计算两个制表符之间的宽度。
	const parts = body.split('\t');
	for (let i = 0; i < parts.length - 1; i++) {
		let width = 0;
		for (const char of Buffer.from(parts[i], 'latin1').toString('utf8')) {
			width += wide.test(char) ? 2 : 1;
		}
		parts[i] += ' '.repeat(tabSize - width % tabSize);
	}
	return parts.join('');
}

function format(line) {
	const mode = line[0];
	const body = line.slice(1);
	if (mode === 'i' || !/[^ \t\n\r\0\v]/.test(body)) return '';
	if (line.startsWith('---') || line.startsWith('+++')) return '';
	if (body.includes('\t')) line = mode + expandTabs(body);

	switch (mode) {
		case '-': return removed + line + reset;
		case '+': return added + line + reset;
		case ' ': return normal + line + reset;
		case '@':
			return '\n' + line.replace(/@@(.*?)@@/gs, hunk + '@$1@' + normal) + reset;
		case 'd': {
			const path = line.match(/--git a\/(.+) b\//s)?.[1] ?? line;
			const name = path.replace(/^[ \t\n\r\0\v]+|[ \t\n\r\0\v]+$/g, '');
			return `\n    ${file} [ ${name} ] ${reset}\n`;
		}
		default: return line;
	}
}

async function* formatDiff(input) {
	// 用 latin1 原样传递字节，只在计算列宽时解码 UTF-8。保留原有换行符。
	let rest = '';
	for await (const chunk of input) {
		const lines = chunk.toString('latin1').split('\n');
		lines[0] = rest + lines[0];
		rest = lines.pop();
		const output = lines.map(line => format(line + '\n')).join('');
		if (output) yield Buffer.from(output, 'latin1');
	}
	if (rest) yield Buffer.from(format(rest), 'latin1');
}

try {
	await pipeline(process.stdin, formatDiff, process.stdout);
} catch (error) {
	// head 统计行数或用户提前退出 less 时，管道会关闭。
	if (error.code !== 'EPIPE') throw error;
}

// 管道中只有 stderr 连接终端时，避免 Node 退出时通过它恢复旧的终端设置，
// 覆盖 less 的单键输入模式。等格式化完成后再关闭，保留运行期间的错误输出。
if (!isatty(0) && !isatty(1) && isatty(2)) {
	closeSync(2);
}
