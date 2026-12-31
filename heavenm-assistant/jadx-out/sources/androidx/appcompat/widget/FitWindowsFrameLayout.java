package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class FitWindowsFrameLayout extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p141.InterfaceC2687 f558;

    public FitWindowsFrameLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // android.view.View
    public boolean fitSystemWindows(android.graphics.Rect rect) {
        p141.InterfaceC2687 interfaceC2687 = this.f558;
        if (interfaceC2687 != null) {
            interfaceC2687.m9559(rect);
        }
        return super.fitSystemWindows(rect);
    }

    public void setOnFitSystemWindowsListener(p141.InterfaceC2687 interfaceC2687) {
        this.f558 = interfaceC2687;
    }
}
