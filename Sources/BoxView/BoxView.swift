import AppKit

@IBDesignable public class BoxView: NSView {
    
    @IBInspectable public var borderColor: NSColor? {
        didSet {
            needsDisplay = true
        }
    }
    
    public override var wantsUpdateLayer: Bool {
        true
    }
    
    public override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        afterInit()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        if let borderColor = coder.decodeObject(of: NSColor.self, forKey: "borderColor") {
            self.borderColor = borderColor
        }
        afterInit()
    }

    private func afterInit() {
        wantsLayer = true
        layer?.borderWidth = 1
    }
    
    public override func encode(with coder: NSCoder) {
        super.encode(with: coder)
        coder.encode(borderColor, forKey: "borderColor")
    }
    
    public override func updateLayer() {
        super.updateLayer()
        layer?.borderColor = borderColor?.cgColor
    }
}
