package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0496 extends androidx.recyclerview.widget.RecyclerView.AbstractC0403 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final int[] f1984 = {android.R.attr.listDivider};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1985;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Rect f1986 = new android.graphics.Rect();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f1987;

    public C0496(android.content.Context context, int i) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(f1984);
        this.f1987 = typedArrayObtainStyledAttributes.getDrawable(0);
        typedArrayObtainStyledAttributes.recycle();
        m2417(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0403
    /* JADX INFO: renamed from: ᜩ */
    public void mo1879(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (recyclerView.getLayoutManager() == null || this.f1987 == null) {
            return;
        }
        if (this.f1985 == 1) {
            m2419(canvas, recyclerView);
        } else {
            m2418(canvas, recyclerView);
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m2417(int i) {
        if (i != 0 && i != 1) {
            throw new java.lang.IllegalArgumentException("Invalid orientation. It should be either HORIZONTAL or VERTICAL");
        }
        this.f1985 = i;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0403
    /* JADX INFO: renamed from: 㫗 */
    public void mo1881(android.graphics.Rect rect, android.view.View view, androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        android.graphics.drawable.Drawable drawable = this.f1987;
        if (drawable == null) {
            rect.set(0, 0, 0, 0);
        } else if (this.f1985 == 1) {
            rect.set(0, 0, 0, drawable.getIntrinsicHeight());
        } else {
            rect.set(0, 0, drawable.getIntrinsicWidth(), 0);
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m2418(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView) {
        int height;
        int paddingTop;
        canvas.save();
        if (recyclerView.getClipToPadding()) {
            paddingTop = recyclerView.getPaddingTop();
            height = recyclerView.getHeight() - recyclerView.getPaddingBottom();
            canvas.clipRect(recyclerView.getPaddingLeft(), paddingTop, recyclerView.getWidth() - recyclerView.getPaddingRight(), height);
        } else {
            height = recyclerView.getHeight();
            paddingTop = 0;
        }
        int childCount = recyclerView.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = recyclerView.getChildAt(i);
            recyclerView.getLayoutManager().getDecoratedBoundsWithMargins(childAt, this.f1986);
            int iRound = this.f1986.right + java.lang.Math.round(childAt.getTranslationX());
            this.f1987.setBounds(iRound - this.f1987.getIntrinsicWidth(), paddingTop, iRound, height);
            this.f1987.draw(canvas);
        }
        canvas.restore();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m2419(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView) {
        int width;
        int paddingLeft;
        canvas.save();
        if (recyclerView.getClipToPadding()) {
            paddingLeft = recyclerView.getPaddingLeft();
            width = recyclerView.getWidth() - recyclerView.getPaddingRight();
            canvas.clipRect(paddingLeft, recyclerView.getPaddingTop(), width, recyclerView.getHeight() - recyclerView.getPaddingBottom());
        } else {
            width = recyclerView.getWidth();
            paddingLeft = 0;
        }
        int childCount = recyclerView.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = recyclerView.getChildAt(i);
            recyclerView.m1806(childAt, this.f1986);
            int iRound = this.f1986.bottom + java.lang.Math.round(childAt.getTranslationY());
            this.f1987.setBounds(paddingLeft, iRound - this.f1987.getIntrinsicHeight(), width, iRound);
            this.f1987.draw(canvas);
        }
        canvas.restore();
    }
}
