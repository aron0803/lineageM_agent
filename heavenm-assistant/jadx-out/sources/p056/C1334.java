package p056;

/* JADX INFO: renamed from: ᨈ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1334<V extends android.view.View> extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<V> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f6331;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f6332;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p056.C1337 f6333;

    public C1334() {
        this.f6331 = 0;
        this.f6332 = 0;
    }

    /* JADX INFO: renamed from: 㙼 */
    public boolean mo2817(int i) {
        p056.C1337 c1337 = this.f6333;
        if (c1337 != null) {
            return c1337.m6148(i);
        }
        this.f6331 = i;
        return false;
    }

    /* JADX INFO: renamed from: 㳪 */
    public void mo6138(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
        coordinatorLayout.m692(v, i);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
        mo6138(coordinatorLayout, v, i);
        if (this.f6333 == null) {
            this.f6333 = new p056.C1337(v);
        }
        this.f6333.m6145();
        this.f6333.m6146();
        int i2 = this.f6331;
        if (i2 != 0) {
            this.f6333.m6148(i2);
            this.f6331 = 0;
        }
        int i3 = this.f6332;
        if (i3 == 0) {
            return true;
        }
        this.f6333.m6147(i3);
        this.f6332 = 0;
        return true;
    }

    /* JADX INFO: renamed from: 䀻 */
    public int mo2818() {
        p056.C1337 c1337 = this.f6333;
        if (c1337 != null) {
            return c1337.m6144();
        }
        return 0;
    }

    public C1334(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f6331 = 0;
        this.f6332 = 0;
    }
}
