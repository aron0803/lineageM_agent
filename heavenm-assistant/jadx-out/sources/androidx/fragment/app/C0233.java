package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0233 extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.ArrayList<android.view.View> f1063;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.ArrayList<android.view.View> f1064;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.View.OnApplyWindowInsetsListener f1065;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f1066;

    public C0233(android.content.Context context, android.util.AttributeSet attributeSet, androidx.fragment.app.AbstractC0254 abstractC0254) {
        java.lang.String str;
        super(context, attributeSet);
        this.f1066 = true;
        java.lang.String classAttribute = attributeSet.getClassAttribute();
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p014.C0880.f4240);
        classAttribute = classAttribute == null ? typedArrayObtainStyledAttributes.getString(p014.C0880.f4241) : classAttribute;
        java.lang.String string = typedArrayObtainStyledAttributes.getString(p014.C0880.f4250);
        typedArrayObtainStyledAttributes.recycle();
        int id = getId();
        androidx.fragment.app.Fragment fragmentM1282 = abstractC0254.m1282(id);
        if (classAttribute != null && fragmentM1282 == null) {
            if (id <= 0) {
                if (string != null) {
                    str = " with tag " + string;
                } else {
                    str = "";
                }
                throw new java.lang.IllegalStateException("FragmentContainerView must have an android:id to add Fragment " + classAttribute + str);
            }
            androidx.fragment.app.Fragment fragmentMo1313 = abstractC0254.m1248().mo1313(context.getClassLoader(), classAttribute);
            fragmentMo1313.m1045(context, attributeSet, null);
            abstractC0254.m1285().m1319(true).m1321(this, fragmentMo1313, string).mo1317();
        }
        abstractC0254.m1278(this);
    }

    @Override // android.view.ViewGroup
    public void addView(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams) {
        if (androidx.fragment.app.AbstractC0254.m1185(view) != null) {
            super.addView(view, i, layoutParams);
            return;
        }
        throw new java.lang.IllegalStateException("Views added to a FragmentContainerView must be associated with a Fragment. View " + view + " is not associated with a Fragment.");
    }

    @Override // android.view.ViewGroup
    public boolean addViewInLayout(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams, boolean z) {
        if (androidx.fragment.app.AbstractC0254.m1185(view) != null) {
            return super.addViewInLayout(view, i, layoutParams, z);
        }
        throw new java.lang.IllegalStateException("Views added to a FragmentContainerView must be associated with a Fragment. View " + view + " is not associated with a Fragment.");
    }

    @Override // android.view.ViewGroup, android.view.View
    public android.view.WindowInsets dispatchApplyWindowInsets(android.view.WindowInsets windowInsets) {
        p116.C2488 c2488M8970 = p116.C2488.m8970(windowInsets);
        android.view.View.OnApplyWindowInsetsListener onApplyWindowInsetsListener = this.f1065;
        p116.C2488 c2488M8971 = onApplyWindowInsetsListener != null ? p116.C2488.m8970(onApplyWindowInsetsListener.onApplyWindowInsets(this, windowInsets)) : p116.C2415.m8675(this, c2488M8970);
        if (!c2488M8971.m8975()) {
            int childCount = getChildCount();
            for (int i = 0; i < childCount; i++) {
                p116.C2415.m8688(getChildAt(i), c2488M8971);
            }
        }
        return windowInsets;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(android.graphics.Canvas canvas) {
        if (this.f1066 && this.f1063 != null) {
            for (int i = 0; i < this.f1063.size(); i++) {
                super.drawChild(canvas, this.f1063.get(i), getDrawingTime());
            }
        }
        super.dispatchDraw(canvas);
    }

    @Override // android.view.ViewGroup
    public boolean drawChild(android.graphics.Canvas canvas, android.view.View view, long j) {
        java.util.ArrayList<android.view.View> arrayList;
        if (!this.f1066 || (arrayList = this.f1063) == null || arrayList.size() <= 0 || !this.f1063.contains(view)) {
            return super.drawChild(canvas, view, j);
        }
        return false;
    }

    @Override // android.view.ViewGroup
    public void endViewTransition(android.view.View view) {
        java.util.ArrayList<android.view.View> arrayList = this.f1064;
        if (arrayList != null) {
            arrayList.remove(view);
            java.util.ArrayList<android.view.View> arrayList2 = this.f1063;
            if (arrayList2 != null && arrayList2.remove(view)) {
                this.f1066 = true;
            }
        }
        super.endViewTransition(view);
    }

    @Override // android.view.View
    public android.view.WindowInsets onApplyWindowInsets(android.view.WindowInsets windowInsets) {
        return windowInsets;
    }

    @Override // android.view.ViewGroup
    public void removeAllViewsInLayout() {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            m1122(getChildAt(childCount));
        }
        super.removeAllViewsInLayout();
    }

    @Override // android.view.ViewGroup
    public void removeDetachedView(android.view.View view, boolean z) {
        if (z) {
            m1122(view);
        }
        super.removeDetachedView(view, z);
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(android.view.View view) {
        m1122(view);
        super.removeView(view);
    }

    @Override // android.view.ViewGroup
    public void removeViewAt(int i) {
        m1122(getChildAt(i));
        super.removeViewAt(i);
    }

    @Override // android.view.ViewGroup
    public void removeViewInLayout(android.view.View view) {
        m1122(view);
        super.removeViewInLayout(view);
    }

    @Override // android.view.ViewGroup
    public void removeViews(int i, int i2) {
        for (int i3 = i; i3 < i + i2; i3++) {
            m1122(getChildAt(i3));
        }
        super.removeViews(i, i2);
    }

    @Override // android.view.ViewGroup
    public void removeViewsInLayout(int i, int i2) {
        for (int i3 = i; i3 < i + i2; i3++) {
            m1122(getChildAt(i3));
        }
        super.removeViewsInLayout(i, i2);
    }

    public void setDrawDisappearingViewsLast(boolean z) {
        this.f1066 = z;
    }

    @Override // android.view.ViewGroup
    public void setLayoutTransition(android.animation.LayoutTransition layoutTransition) {
        throw new java.lang.UnsupportedOperationException("FragmentContainerView does not support Layout Transitions or animateLayoutChanges=\"true\".");
    }

    @Override // android.view.View
    public void setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener onApplyWindowInsetsListener) {
        this.f1065 = onApplyWindowInsetsListener;
    }

    @Override // android.view.ViewGroup
    public void startViewTransition(android.view.View view) {
        if (view.getParent() == this) {
            if (this.f1064 == null) {
                this.f1064 = new java.util.ArrayList<>();
            }
            this.f1064.add(view);
        }
        super.startViewTransition(view);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m1122(android.view.View view) {
        java.util.ArrayList<android.view.View> arrayList = this.f1064;
        if (arrayList == null || !arrayList.contains(view)) {
            return;
        }
        if (this.f1063 == null) {
            this.f1063 = new java.util.ArrayList<>();
        }
        this.f1063.add(view);
    }
}
