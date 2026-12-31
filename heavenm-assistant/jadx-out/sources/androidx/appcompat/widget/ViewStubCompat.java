package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class ViewStubCompat extends android.view.View {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f684;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f685;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.view.View> f686;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.view.LayoutInflater f687;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ViewStubCompat$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0142 {
    }

    public ViewStubCompat(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    @Override // android.view.View
    public void dispatchDraw(android.graphics.Canvas canvas) {
    }

    @Override // android.view.View
    @android.annotation.SuppressLint({"MissingSuperCall"})
    public void draw(android.graphics.Canvas canvas) {
    }

    public int getInflatedId() {
        return this.f685;
    }

    public android.view.LayoutInflater getLayoutInflater() {
        return this.f687;
    }

    public int getLayoutResource() {
        return this.f684;
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        setMeasuredDimension(0, 0);
    }

    public void setInflatedId(int i) {
        this.f685 = i;
    }

    public void setLayoutInflater(android.view.LayoutInflater layoutInflater) {
        this.f687 = layoutInflater;
    }

    public void setLayoutResource(int i) {
        this.f684 = i;
    }

    public void setOnInflateListener(androidx.appcompat.widget.ViewStubCompat.InterfaceC0142 interfaceC0142) {
    }

    @Override // android.view.View
    public void setVisibility(int i) {
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f686;
        if (weakReference != null) {
            android.view.View view = weakReference.get();
            if (view == null) {
                throw new java.lang.IllegalStateException("setVisibility called on un-referenced view");
            }
            view.setVisibility(i);
            return;
        }
        super.setVisibility(i);
        if (i == 0 || i == 4) {
            m576();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.View m576() {
        android.view.ViewParent parent = getParent();
        if (!(parent instanceof android.view.ViewGroup)) {
            throw new java.lang.IllegalStateException("ViewStub must have a non-null ViewGroup viewParent");
        }
        if (this.f684 == 0) {
            throw new java.lang.IllegalArgumentException("ViewStub must have a valid layoutResource");
        }
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) parent;
        android.view.LayoutInflater layoutInflaterFrom = this.f687;
        if (layoutInflaterFrom == null) {
            layoutInflaterFrom = android.view.LayoutInflater.from(getContext());
        }
        android.view.View viewInflate = layoutInflaterFrom.inflate(this.f684, viewGroup, false);
        int i = this.f685;
        if (i != -1) {
            viewInflate.setId(i);
        }
        int iIndexOfChild = viewGroup.indexOfChild(this);
        viewGroup.removeViewInLayout(this);
        android.view.ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null) {
            viewGroup.addView(viewInflate, iIndexOfChild, layoutParams);
        } else {
            viewGroup.addView(viewInflate, iIndexOfChild);
        }
        this.f686 = new java.lang.ref.WeakReference<>(viewInflate);
        return viewInflate;
    }

    public ViewStubCompat(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f684 = 0;
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8725, i, 0);
        this.f685 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8652, -1);
        this.f684 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8617, 0);
        setId(typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8796, -1));
        typedArrayObtainStyledAttributes.recycle();
        setVisibility(8);
        setWillNotDraw(true);
    }
}
