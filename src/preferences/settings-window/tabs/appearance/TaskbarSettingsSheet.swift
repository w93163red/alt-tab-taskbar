import Cocoa

class TaskbarSettingsSheet: SheetWindow {
    private static let title = NSLocalizedString("Taskbar", comment: "")
    private static let labelHeight = NSLocalizedString("Taskbar height", comment: "")
    private static let labelItemHeight = NSLocalizedString("Item height", comment: "")
    private static let labelIconSize = NSLocalizedString("Icon size", comment: "")
    private static let labelFontSize = NSLocalizedString("Font size", comment: "")
    private static let labelSpaces = NSLocalizedString("Show windows from Spaces", comment: "")
    private static let labelMinimized = NSLocalizedString("Show minimized windows", comment: "")
    private static let labelHidden = NSLocalizedString("Show hidden windows", comment: "")
    private static let labelFullscreen = NSLocalizedString("Show fullscreen windows", comment: "")

    /// Pre-build search index for the open-button. See `SettingsSearchIndex.sheetSearchableStrings`.
    static let searchableStrings: [String] = [title, labelHeight, labelItemHeight, labelIconSize,
        labelFontSize, labelSpaces, labelMinimized, labelHidden, labelFullscreen]

    override func makeContentView() -> NSView {
        let table = TableGroupView(title: Self.title, width: SheetWindow.width)
        let refresh = { TaskbarManager.shared.updateContents() }
        let sliders: [(key: String, label: String, min: Double, max: Double, ticks: Int, unit: String,
                       action: () -> Void)] = [
            ("taskbarHeight", Self.labelHeight, 24, 64, 9, "px", {
                TaskbarManager.shared.repositionAll()
                TaskbarManager.shared.adjustAllWindows()
            }),
            ("taskbarItemHeight", Self.labelItemHeight, 18, 48, 7, "px", refresh),
            ("taskbarIconSize", Self.labelIconSize, 12, 32, 5, "px", refresh),
            ("taskbarFontSize", Self.labelFontSize, 9, 16, 8, "pt", refresh),
        ]
        for setting in sliders {
            let slider = LabelAndControl.makeLabelWithSlider("", setting.key, setting.min, setting.max,
                setting.ticks, true, setting.unit, width: 180, extraAction: { _ in setting.action() })
            let indicator = slider[2] as! NSTextField
            indicator.alignment = .right
            indicator.fit(56, indicator.fittingSize.height)
            table.addRow(leftText: setting.label, rightViews: [slider[1], indicator])
        }

        table.addNewTable()
        let spacesToShow = LabelAndControl.makeDropdown("taskbarSpacesToShow",
            SpacesToShowPreference.allCases, extraAction: { _ in refresh() })
        table.addRow(leftText: Self.labelSpaces, rightViews: [spacesToShow])

        let filters = [
            ("taskbarShowMinimizedWindows", Self.labelMinimized),
            ("taskbarShowHiddenWindows", Self.labelHidden),
            ("taskbarShowFullscreenWindows", Self.labelFullscreen),
        ]
        let choices = ShowHowPreference.allCases.filter { $0 != .showAtTheEnd }
        for (key, label) in filters {
            let dropdown = LabelAndControl.makeDropdown(key, choices,
                extraAction: { _ in refresh() })
            table.addRow(leftText: label, rightViews: [dropdown])
        }

        table.fit()
        return table
    }
}
