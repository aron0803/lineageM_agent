package p141;

/* JADX INFO: renamed from: 䆛.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2746 extends android.widget.PopupWindow {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final boolean f11787 = false;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean f11788;

    public C2746(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        m9792(context, attributeSet, i, i2);
    }

    @Override // android.widget.PopupWindow
    public void showAsDropDown(android.view.View view, int i, int i2) {
        if (f11787 && this.f11788) {
            i2 -= view.getHeight();
        }
        super.showAsDropDown(view, i, i2);
    }

    @Override // android.widget.PopupWindow
    public void update(android.view.View view, int i, int i2, int i3, int i4) {
        if (f11787 && this.f11788) {
            i2 -= view.getHeight();
        }
        super.update(view, i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m9791(boolean z) {
        if (f11787) {
            this.f11788 = z;
        } else {
            p110.C2225.m7971(this, z);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9792(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, p078.C1691.f8775, i, i2);
        int i3 = p078.C1691.f8593;
        if (c2689M9561.m9575(i3)) {
            m9791(c2689M9561.m9574(i3, false));
        }
        setBackgroundDrawable(c2689M9561.m9576(p078.C1691.f8677));
        c2689M9561.m9573();
    }

    @Override // android.widget.PopupWindow
    public void showAsDropDown(android.view.View view, int i, int i2, int i3) {
        if (f11787 && this.f11788) {
            i2 -= view.getHeight();
        }
        super.showAsDropDown(view, i, i2, i3);
    }
}
