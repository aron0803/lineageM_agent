package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class FitWindowsLinearLayout extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p141.InterfaceC2687 f559;

    public FitWindowsLinearLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // android.view.View
    public boolean fitSystemWindows(android.graphics.Rect rect) {
        p141.InterfaceC2687 interfaceC2687 = this.f559;
        if (interfaceC2687 != null) {
            interfaceC2687.m9559(rect);
        }
        return super.fitSystemWindows(rect);
    }

    public void setOnFitSystemWindowsListener(p141.InterfaceC2687 interfaceC2687) {
        this.f559 = interfaceC2687;
    }
}
