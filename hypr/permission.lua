hl.config({
	ecosystem = {
		enforce_permissions = true,
		no_update_news = true,
	},
})

hl.permission(
	"/nix/store/[a-z0-9]{32}-grim-[0-9.]*/bin/grim",
	"screencopy",
	"allow"
)
