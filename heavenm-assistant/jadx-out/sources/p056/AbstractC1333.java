package p056;

/* JADX INFO: renamed from: ᨈ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1333 extends p056.C1334<android.view.View> {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f6327;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f6328;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.Rect f6329;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.Rect f6330;

    public AbstractC1333() {
        this.f6329 = new android.graphics.Rect();
        this.f6330 = new android.graphics.Rect();
        this.f6327 = 0;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public static int m6133(int i) {
        if (i == 0) {
            return 8388659;
        }
        return i;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final void m6134(int i) {
        this.f6328 = i;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final int m6135() {
        return this.f6328;
    }

    /* JADX INFO: renamed from: ᓕ */
    public int mo2821(android.view.View view) {
        return view.getMeasuredHeight();
    }

    /* JADX INFO: renamed from: ᚑ */
    public abstract android.view.View mo2822(java.util.List<android.view.View> list);

    /* JADX INFO: renamed from: ᯤ */
    public float mo2824(android.view.View view) {
        return 1.0f;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final int m6136() {
        return this.f6327;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final int m6137(android.view.View view) {
        if (this.f6328 == 0) {
            return 0;
        }
        float fMo2824 = mo2824(view);
        int i = this.f6328;
        return p143.C2758.m9805((int) (fMo2824 * i), 0, i);
    }

    @Override // p056.C1334
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void mo6138(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, int i) {
        android.view.View viewMo2822 = mo2822(coordinatorLayout.m673(view));
        if (viewMo2822 == null) {
            super.mo6138(coordinatorLayout, view, i);
            this.f6327 = 0;
            return;
        }
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        android.graphics.Rect rect = this.f6329;
        rect.set(coordinatorLayout.getPaddingLeft() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin, viewMo2822.getBottom() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin, (coordinatorLayout.getWidth() - coordinatorLayout.getPaddingRight()) - ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin, ((coordinatorLayout.getHeight() + viewMo2822.getBottom()) - coordinatorLayout.getPaddingBottom()) - ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
        p116.C2488 lastWindowInsets = coordinatorLayout.getLastWindowInsets();
        if (lastWindowInsets != null && p116.C2415.m8682(coordinatorLayout) && !p116.C2415.m8682(view)) {
            rect.left += lastWindowInsets.m8989();
            rect.right -= lastWindowInsets.m8985();
        }
        android.graphics.Rect rect2 = this.f6330;
        p116.C2478.m8951(m6133(c0166.f807), view.getMeasuredWidth(), view.getMeasuredHeight(), rect, rect2, i);
        int iM6137 = m6137(viewMo2822);
        view.layout(rect2.left, rect2.top - iM6137, rect2.right, rect2.bottom - iM6137);
        this.f6327 = rect2.top - viewMo2822.getBottom();
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䆛 */
    public boolean mo736(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, int i, int i2, int i3, int i4) {
        android.view.View viewMo2822;
        p116.C2488 lastWindowInsets;
        int i5 = view.getLayoutParams().height;
        if ((i5 != -1 && i5 != -2) || (viewMo2822 = mo2822(coordinatorLayout.m673(view))) == null) {
            return false;
        }
        int size = android.view.View.MeasureSpec.getSize(i3);
        if (size <= 0) {
            size = coordinatorLayout.getHeight();
        } else if (p116.C2415.m8682(viewMo2822) && (lastWindowInsets = coordinatorLayout.getLastWindowInsets()) != null) {
            size += lastWindowInsets.m8987() + lastWindowInsets.m8976();
        }
        int iMo2821 = size + mo2821(viewMo2822);
        int measuredHeight = viewMo2822.getMeasuredHeight();
        if (m6139()) {
            view.setTranslationY(-measuredHeight);
        } else {
            iMo2821 -= measuredHeight;
        }
        coordinatorLayout.m680(view, i, i2, android.view.View.MeasureSpec.makeMeasureSpec(iMo2821, i5 == -1 ? 1073741824 : Integer.MIN_VALUE), i4);
        return true;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean m6139() {
        return false;
    }

    public AbstractC1333(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f6329 = new android.graphics.Rect();
        this.f6330 = new android.graphics.Rect();
        this.f6327 = 0;
    }
}
