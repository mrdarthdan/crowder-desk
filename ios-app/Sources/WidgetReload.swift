import Foundation
import WidgetKit

/// Asks iOS to redraw Crowder Desk's home and lock screen widgets now, so they pick up
/// outings and tasks added elsewhere (for example in the Shoot Planner app) as soon as
/// Crowder Desk is opened. Reloads asked for while the app is in the foreground don't
/// count against the widgets' daily refresh budget.
///
/// Rust (lib.rs, `reload_widgets`) finds this class by name through the Objective-C
/// runtime, so the Rust library doesn't need to link against it.
@objc(CrowderWidgetReloader)
public final class CrowderWidgetReloader: NSObject {
    @objc public static func reload() {
        DispatchQueue.main.async {
            WidgetCenter.shared.reloadAllTimelines()
        }
    }
}
