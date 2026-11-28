import WidgetKit

/// Called from Rust (lib.rs, `reload_widgets`): asks iOS to redraw Crowder Desk's home and
/// lock screen widgets now, so they pick up outings and tasks added elsewhere (for example
/// in the Shoot Planner app) as soon as Crowder Desk is opened. Reloads asked for while the
/// app is in the foreground don't count against the widgets' daily refresh budget.
@_cdecl("crowder_reload_widgets")
public func crowderReloadWidgets() {
    DispatchQueue.main.async {
        WidgetCenter.shared.reloadAllTimelines()
    }
}
