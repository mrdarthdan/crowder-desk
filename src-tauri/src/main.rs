// Hide the console window on Windows in release builds.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    // On a Wayland desktop (Kubuntu's default), windows can't keep themselves behind
    // other windows, restore their position, or grab a global shortcut. Running under
    // XWayland keeps all three working. CROWDER_DESK_WAYLAND=1 opts out.
    #[cfg(target_os = "linux")]
    {
        let wayland = std::env::var_os("WAYLAND_DISPLAY").is_some();
        if wayland
            && std::env::var_os("GDK_BACKEND").is_none()
            && std::env::var_os("CROWDER_DESK_WAYLAND").is_none()
        {
            std::env::set_var("GDK_BACKEND", "x11");
        }
    }
    crowder_desk_lib::run()
}
