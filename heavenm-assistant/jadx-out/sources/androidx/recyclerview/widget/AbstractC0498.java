package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0498 extends androidx.recyclerview.widget.RecyclerView.AbstractC0428 {

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f1990 = true;

    /* JADX INFO: renamed from: ϖ */
    public abstract boolean mo2261(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i, int i2, int i3, int i4);

    /* JADX INFO: renamed from: խ */
    public abstract boolean mo2262(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110, int i, int i2, int i3, int i4);

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public void m2426(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public void m2427(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m2428(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2429(abstractC0419);
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m2429(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
    }

    /* JADX INFO: renamed from: ᐂ */
    public abstract boolean mo2264(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419);

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m2430(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, boolean z) {
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m2431(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2441(abstractC0419);
        m2040(abstractC0419);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: ᡋ */
    public boolean mo2046(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431) {
        int i;
        int i2;
        int i3 = c0430.f1746;
        int i4 = c0430.f1744;
        if (abstractC04110.m1968()) {
            int i5 = c0430.f1746;
            i2 = c0430.f1744;
            i = i5;
        } else {
            i = c0431.f1746;
            i2 = c0431.f1744;
        }
        return mo2262(abstractC0419, abstractC04110, i3, i4, i, i2);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m2432(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public void m2433(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: ⰼ */
    public boolean mo2048(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431) {
        int i = c0430.f1746;
        int i2 = c0430.f1744;
        android.view.View view = abstractC0419.f1701;
        int left = c0431 == null ? view.getLeft() : c0431.f1746;
        int top = c0431 == null ? view.getTop() : c0431.f1744;
        if (abstractC0419.m1967() || (i == left && i2 == top)) {
            return mo2274(abstractC0419);
        }
        view.layout(left, top, view.getWidth() + left, view.getHeight() + top);
        return mo2261(abstractC0419, i, i2, left, top);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: ⱍ */
    public boolean mo2049(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        return !this.f1990 || abstractC0419.m1975();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo2051(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431) {
        int i;
        int i2;
        return (c0430 == null || ((i = c0430.f1746) == (i2 = c0431.f1746) && c0430.f1744 == c0431.f1744)) ? mo2264(abstractC0419) : mo2261(abstractC0419, i, c0430.f1744, i2, c0431.f1744);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m2434(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, boolean z) {
        m2430(abstractC0419, z);
        m2040(abstractC0419);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m2435(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, boolean z) {
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final void m2436(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2427(abstractC0419);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m2437(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2426(abstractC0419);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m2438(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2433(abstractC0419);
        m2040(abstractC0419);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo2057(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431) {
        int i = c0430.f1746;
        int i2 = c0431.f1746;
        if (i != i2 || c0430.f1744 != c0431.f1744) {
            return mo2261(abstractC0419, i, c0430.f1744, i2, c0431.f1744);
        }
        m2438(abstractC0419);
        return false;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m2439(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2432(abstractC0419);
        m2040(abstractC0419);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final void m2440(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, boolean z) {
        m2435(abstractC0419, z);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m2441(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
    }

    /* JADX INFO: renamed from: 䇄 */
    public abstract boolean mo2274(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419);
}
