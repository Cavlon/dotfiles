#!/usr/bin/env bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  ##

# GDK BACKEND. Change to either wayland or x11 if having issues
BACKEND=wayland

# Check if rofi or yad is running and kill them if they are
if pidof rofi > /dev/null; then
  pkill rofi
fi

if pidof yad > /dev/null; then
  pkill yad
fi

# Launch yad with calculated width and height
GDK_BACKEND=$BACKEND yad \
    --center \
    --title="KooL Quick Cheat Sheet" \
    --no-buttons \
    --list \
    --column=Key: \
    --column=Description: \
    --column=Command: \
    --timeout-indicator=bottom \
"ESC" "Close Cheat Sheet" "" " = " "SUPER KEY (Windows Key Button)" "SUPER KEY" \
" SHIFT K" "Searchable Keybinds" "Search All Keybinds via rofi" \
" SHIFT E" "Hyprland Settings Menu" "" \
"" "" "" \
" ENTER" "Terminal" "(kitty)" \
" SHIFT ENTER" "DropDown Terminal" " Q to Close" \
" B" "Launch Browser" "(Default Browser)" \
" A" "Desktop Overview" "(AGS - if Installed)" \
" D" "Application Launcher" "(rofi-wayland)" \
" E" "Open File Manager" "(Thunar)" \
" S" "Google Search using rofi" "(rofi)" \
" Q" "Close Active Window" "Not Kill" \
" SHIFT Q " "Kill Active Window" "Kill" \
" ALT Mouse Scroll    " "Desktop Zoom" "Desktop Magnifier" \
" Alt V" "Clipboard Manager" "(cliphist)" \
" W" "Choose wallpaper" "Wallpaper Menu" \
" SHIFT W" "Choose wallpaper effects" "(imagemagick + swww)" \
"CTRL ALT W" "Random wallpaper" "(via swww)" \
" CTRL ALT B" "Hide/UnHide Waybar" "(waybar)" \
" CTRL B" "Choose waybar styles" "waybar Styles" \
" ALT B" "Choose waybar layout" "waybar Layout" \
" ALT R" "Reload Waybar swaync rofi" "CHECK NOTIFICATION FIRST!!!" \
" SHIFT N" "Launch Notification Panel" "(swaync Notification Center)" \
" Print" "Screenshot" "(grim)" \
" SHIFT Print" "Screenshot Region" "(grim + slurp)" \
" SHIFT S" "Screenshot Region" "(swappy)" \
" CTRL Print" "Screenshot Timer 5 secs " "(grim)" \
" CTRL SHIFT Print" "Screenshot Timer 10 secs " "(grim)" \
"ALT Print" "Screenshot Active Window" "Active Window Only" \
"CTRL ALT P" "Power Menu" "(wlogout)" \
"CTRL ALT L" "Screen Lock" "(hyprlock)" \
"CTRL ALT Del" "Log Out" "Hyprland Will Exit Immediately" \
" SHIFT F" "Fullscreen" "Toggles to Fullscreen" \
" CTL F" "Maximise Window" "Toggles Screen Maximise" \
" ALT L" "Toggle Dwindle | Master Layout" "Hyprland Layout" \
" SPACEBAR" "Toggle Window Float" "Single Window" \
" ALT SPACEBAR" "Toggle All Windows to Float" "All Windows" \
" ALT O" "Toggle Blur" "Normal or Less blur" \
" CTRL O" "Toggle Opaque ON or OFF" "Active Window Only" \
" SHIFT A" "Animations Menu" "Choose Animations via rofi" \
" CTRL R" "Rofi Themes Menu" "Choose Rofi Themes via rofi" \
" CTRL SHIFT R" "Rofi Themes Menu v2" "Choose Rofi Themes via Theme Selector (modified)" \
" SHIFT G" "Gamemode" "Toggle Off or On" \
" ALT E" "Rofi Emojis" "Emojis" \
" H" "Launch this Quick Cheat Sheet" "" \
"" "" "" \
"More tips:" "https://github.com/JaKooLit/Hyprland-Dots/wiki" ""\