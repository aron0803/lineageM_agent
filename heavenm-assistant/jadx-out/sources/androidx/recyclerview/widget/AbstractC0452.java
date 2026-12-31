package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0452 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1817;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Rect f1818;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView.AbstractC0395 f1819;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ᠰ$ᡋ, reason: contains not printable characters */
    public class C0453 extends androidx.recyclerview.widget.AbstractC0452 {
        public C0453(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
            super(abstractC0395, null);
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: Խ */
        public int mo2217() {
            return this.f1819.getHeight();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ܓ */
        public int mo2218(android.view.View view) {
            this.f1819.getTransformedBoundingBox(view, true, this.f1818);
            return this.f1818.bottom;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ฝ */
        public void mo2219(int i) {
            this.f1819.offsetChildrenVertical(i);
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ᜩ */
        public int mo2221() {
            return this.f1819.getHeight() - this.f1819.getPaddingBottom();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ᠰ */
        public int mo2222() {
            return (this.f1819.getHeight() - this.f1819.getPaddingTop()) - this.f1819.getPaddingBottom();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ⱍ */
        public int mo2223(android.view.View view) {
            androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
            return this.f1819.getDecoratedMeasuredWidth(view) + ((android.view.ViewGroup.MarginLayoutParams) c0426).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0426).rightMargin;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㫗 */
        public int mo2225(android.view.View view) {
            return this.f1819.getDecoratedTop(view) - ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).topMargin;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㭈 */
        public int mo2226() {
            return this.f1819.getHeightMode();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㷘 */
        public int mo2227(android.view.View view) {
            return this.f1819.getDecoratedBottom(view) + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).bottomMargin;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㿊 */
        public int mo2228() {
            return this.f1819.getWidthMode();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䅗 */
        public int mo2229(android.view.View view) {
            this.f1819.getTransformedBoundingBox(view, true, this.f1818);
            return this.f1818.top;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䅮 */
        public int mo2230() {
            return this.f1819.getPaddingBottom();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䆛 */
        public int mo2231() {
            return this.f1819.getPaddingTop();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䊌 */
        public int mo2232(android.view.View view) {
            androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
            return this.f1819.getDecoratedMeasuredHeight(view) + ((android.view.ViewGroup.MarginLayoutParams) c0426).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0426).bottomMargin;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ᠰ$Ⲩ, reason: contains not printable characters */
    public class C0454 extends androidx.recyclerview.widget.AbstractC0452 {
        public C0454(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
            super(abstractC0395, null);
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: Խ */
        public int mo2217() {
            return this.f1819.getWidth();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ܓ */
        public int mo2218(android.view.View view) {
            this.f1819.getTransformedBoundingBox(view, true, this.f1818);
            return this.f1818.right;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ฝ */
        public void mo2219(int i) {
            this.f1819.offsetChildrenHorizontal(i);
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ᜩ */
        public int mo2221() {
            return this.f1819.getWidth() - this.f1819.getPaddingRight();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ᠰ */
        public int mo2222() {
            return (this.f1819.getWidth() - this.f1819.getPaddingLeft()) - this.f1819.getPaddingRight();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: ⱍ */
        public int mo2223(android.view.View view) {
            androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
            return this.f1819.getDecoratedMeasuredHeight(view) + ((android.view.ViewGroup.MarginLayoutParams) c0426).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0426).bottomMargin;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㫗 */
        public int mo2225(android.view.View view) {
            return this.f1819.getDecoratedLeft(view) - ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).leftMargin;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㭈 */
        public int mo2226() {
            return this.f1819.getWidthMode();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㷘 */
        public int mo2227(android.view.View view) {
            return this.f1819.getDecoratedRight(view) + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).rightMargin;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 㿊 */
        public int mo2228() {
            return this.f1819.getHeightMode();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䅗 */
        public int mo2229(android.view.View view) {
            this.f1819.getTransformedBoundingBox(view, true, this.f1818);
            return this.f1818.left;
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䅮 */
        public int mo2230() {
            return this.f1819.getPaddingRight();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䆛 */
        public int mo2231() {
            return this.f1819.getPaddingLeft();
        }

        @Override // androidx.recyclerview.widget.AbstractC0452
        /* JADX INFO: renamed from: 䊌 */
        public int mo2232(android.view.View view) {
            androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
            return this.f1819.getDecoratedMeasuredWidth(view) + ((android.view.ViewGroup.MarginLayoutParams) c0426).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0426).rightMargin;
        }
    }

    public /* synthetic */ AbstractC0452(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, androidx.recyclerview.widget.AbstractC0452.C0454 c0454) {
        this(abstractC0395);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static androidx.recyclerview.widget.AbstractC0452 m2214(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, int i) {
        if (i == 0) {
            return m2216(abstractC0395);
        }
        if (i == 1) {
            return m2215(abstractC0395);
        }
        throw new java.lang.IllegalArgumentException("invalid orientation");
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static androidx.recyclerview.widget.AbstractC0452 m2215(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        return new androidx.recyclerview.widget.AbstractC0452.C0453(abstractC0395);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static androidx.recyclerview.widget.AbstractC0452 m2216(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        return new androidx.recyclerview.widget.AbstractC0452.C0454(abstractC0395);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public abstract int mo2217();

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public abstract int mo2218(android.view.View view);

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public abstract void mo2219(int i);

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int m2220() {
        if (Integer.MIN_VALUE == this.f1817) {
            return 0;
        }
        return mo2222() - this.f1817;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public abstract int mo2221();

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public abstract int mo2222();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public abstract int mo2223(android.view.View view);

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m2224() {
        this.f1817 = mo2222();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public abstract int mo2225(android.view.View view);

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public abstract int mo2226();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public abstract int mo2227(android.view.View view);

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public abstract int mo2228();

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public abstract int mo2229(android.view.View view);

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public abstract int mo2230();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public abstract int mo2231();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public abstract int mo2232(android.view.View view);

    public AbstractC0452(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        this.f1817 = Integer.MIN_VALUE;
        this.f1818 = new android.graphics.Rect();
        this.f1819 = abstractC0395;
    }
}
