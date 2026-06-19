#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
THEME_OPTION="@tmux-gruvbox-material"
DEFAULT_THEME="dark-medium"

get() {
	local option="$1"
	local default_value="$2"
	local option_value
	option_value=$(tmux show-option -gqv "$option")
	[ -z "$option_value" ] && echo "$default_value" || echo "$option_value"
}

set() {
	tmux set-option -gq "$1" "$2"
}

main() {
	local theme="${1:-}"
	[ -z "$theme" ] && theme=$(get "$THEME_OPTION" "$DEFAULT_THEME")

	tmux source-file "$CURRENT_DIR/tmux-gruvbox-material-${theme}.conf"

	local shared_widget ; shared_widget=$(get "@widgets"                "#(~/.local/bin/tmux-widget)")
	local time_format   ; time_format=$(get  "@gruvbox_material_time_format"  "%T")
	local date_format   ; date_format=$(get  "@gruvbox_material_date_format"  "%Y-%m-%d")
	local widgets       ; widgets=$(get      "@gruvbox_material_widgets"      "$shared_widget")
	local status_intv   ; status_intv=$(get  "@gruvbox_material_status_interval" "5")

	# Reset any window-style dimming left by other themes
	set "window-style" ""
	set "window-active-style" ""

	set "status-interval" "$status_intv"
	set "status-right" "#[fg=#{@gruvbox_material_bg2}]#[fg=#{@gruvbox_material_fg},bg=#{@gruvbox_material_bg2}] #[fg=#{@gruvbox_material_fg},bg=#{@gruvbox_material_bg2}]${date_format}  ${time_format} #[fg=#{@gruvbox_material_bg3},bg=#{@gruvbox_material_bg2}]#[fg=#{@gruvbox_material_fg},bg=#{@gruvbox_material_bg3}] ${widgets} #[fg=#{@gruvbox_material_aqua},bg=#{@gruvbox_material_bg3},bold]#[fg=#{@gruvbox_material_bg_dim},bg=#{@gruvbox_material_aqua},bold] #h "
}

main "$@"
