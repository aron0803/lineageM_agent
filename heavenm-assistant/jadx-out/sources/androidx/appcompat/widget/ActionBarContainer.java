package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContainer extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f432;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f433;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f434;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.View f435;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f436;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f437;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f438;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.View f439;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f440;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.view.View f441;

    public ActionBarContainer(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        p116.C2415.m8717(this, new p141.C2685(this));
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8707);
        this.f436 = typedArrayObtainStyledAttributes.getDrawable(p078.C1691.f8663);
        this.f437 = typedArrayObtainStyledAttributes.getDrawable(p078.C1691.f8783);
        this.f438 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p078.C1691.f8811, -1);
        boolean z = true;
        if (getId() == p078.C1687.f8479) {
            this.f433 = true;
            this.f432 = typedArrayObtainStyledAttributes.getDrawable(p078.C1691.f8701);
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!this.f433 ? this.f436 != null || this.f437 != null : this.f432 != null) {
            z = false;
        }
        setWillNotDraw(z);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        android.graphics.drawable.Drawable drawable = this.f436;
        if (drawable != null && drawable.isStateful()) {
            this.f436.setState(getDrawableState());
        }
        android.graphics.drawable.Drawable drawable2 = this.f437;
        if (drawable2 != null && drawable2.isStateful()) {
            this.f437.setState(getDrawableState());
        }
        android.graphics.drawable.Drawable drawable3 = this.f432;
        if (drawable3 == null || !drawable3.isStateful()) {
            return;
        }
        this.f432.setState(getDrawableState());
    }

    public android.view.View getTabContainer() {
        return this.f435;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        android.graphics.drawable.Drawable drawable = this.f436;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        android.graphics.drawable.Drawable drawable2 = this.f437;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        android.graphics.drawable.Drawable drawable3 = this.f432;
        if (drawable3 != null) {
            drawable3.jumpToCurrentState();
        }
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        this.f439 = findViewById(p078.C1687.f8489);
        this.f441 = findViewById(p078.C1687.f8487);
    }

    @Override // android.view.View
    public boolean onHoverEvent(android.view.MotionEvent motionEvent) {
        super.onHoverEvent(motionEvent);
        return true;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        return this.f434 || super.onInterceptTouchEvent(motionEvent);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0049 A[PHI: r1
  0x0049: PHI (r1v8 boolean) = (r1v1 boolean), (r1v1 boolean), (r1v0 boolean) binds: [B:31:0x00a6, B:33:0x00aa, B:15:0x003a] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        android.graphics.drawable.Drawable drawable;
        super.onLayout(z, i, i2, i3, i4);
        android.view.View view = this.f435;
        boolean z2 = true;
        boolean z3 = false;
        boolean z4 = (view == null || view.getVisibility() == 8) ? false : true;
        if (view != null && view.getVisibility() != 8) {
            int measuredHeight = getMeasuredHeight();
            android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) view.getLayoutParams();
            int measuredHeight2 = measuredHeight - view.getMeasuredHeight();
            int i5 = layoutParams.bottomMargin;
            view.layout(i, measuredHeight2 - i5, i3, measuredHeight - i5);
        }
        if (this.f433) {
            android.graphics.drawable.Drawable drawable2 = this.f432;
            if (drawable2 != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            } else {
                z2 = z3;
            }
        } else {
            if (this.f436 != null) {
                if (this.f439.getVisibility() == 0) {
                    this.f436.setBounds(this.f439.getLeft(), this.f439.getTop(), this.f439.getRight(), this.f439.getBottom());
                } else {
                    android.view.View view2 = this.f441;
                    if (view2 == null || view2.getVisibility() != 0) {
                        this.f436.setBounds(0, 0, 0, 0);
                    } else {
                        this.f436.setBounds(this.f441.getLeft(), this.f441.getTop(), this.f441.getRight(), this.f441.getBottom());
                    }
                }
                z3 = true;
            }
            this.f440 = z4;
            if (!z4 || (drawable = this.f437) == null) {
                z2 = z3;
            } else {
                drawable.setBounds(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
            }
        }
        if (z2) {
            invalidate();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        int iM394;
        int i3;
        if (this.f439 == null && android.view.View.MeasureSpec.getMode(i2) == Integer.MIN_VALUE && (i3 = this.f438) >= 0) {
            i2 = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.min(i3, android.view.View.MeasureSpec.getSize(i2)), Integer.MIN_VALUE);
        }
        super.onMeasure(i, i2);
        if (this.f439 == null) {
            return;
        }
        int mode = android.view.View.MeasureSpec.getMode(i2);
        android.view.View view = this.f435;
        if (view == null || view.getVisibility() == 8 || mode == 1073741824) {
            return;
        }
        if (m393(this.f439)) {
            iM394 = !m393(this.f441) ? m394(this.f441) : 0;
        } else {
            iM394 = m394(this.f439);
        }
        setMeasuredDimension(getMeasuredWidth(), java.lang.Math.min(iM394 + m394(this.f435), mode == Integer.MIN_VALUE ? android.view.View.MeasureSpec.getSize(i2) : Integer.MAX_VALUE));
    }

    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        return true;
    }

    public void setPrimaryBackground(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2 = this.f436;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.f436);
        }
        this.f436 = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            android.view.View view = this.f439;
            if (view != null) {
                this.f436.setBounds(view.getLeft(), this.f439.getTop(), this.f439.getRight(), this.f439.getBottom());
            }
        }
        boolean z = false;
        if (!this.f433 ? !(this.f436 != null || this.f437 != null) : this.f432 == null) {
            z = true;
        }
        setWillNotDraw(z);
        invalidate();
        invalidateOutline();
    }

    public void setSplitBackground(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2;
        android.graphics.drawable.Drawable drawable3 = this.f432;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f432);
        }
        this.f432 = drawable;
        boolean z = false;
        if (drawable != null) {
            drawable.setCallback(this);
            if (this.f433 && (drawable2 = this.f432) != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            }
        }
        if (!this.f433 ? !(this.f436 != null || this.f437 != null) : this.f432 == null) {
            z = true;
        }
        setWillNotDraw(z);
        invalidate();
        invalidateOutline();
    }

    public void setStackedBackground(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2;
        android.graphics.drawable.Drawable drawable3 = this.f437;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f437);
        }
        this.f437 = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            if (this.f440 && (drawable2 = this.f437) != null) {
                drawable2.setBounds(this.f435.getLeft(), this.f435.getTop(), this.f435.getRight(), this.f435.getBottom());
            }
        }
        boolean z = false;
        if (!this.f433 ? !(this.f436 != null || this.f437 != null) : this.f432 == null) {
            z = true;
        }
        setWillNotDraw(z);
        invalidate();
        invalidateOutline();
    }

    public void setTabContainer(androidx.appcompat.widget.C0145 c0145) {
        android.view.View view = this.f435;
        if (view != null) {
            removeView(view);
        }
        this.f435 = c0145;
        if (c0145 != null) {
            addView(c0145);
            android.view.ViewGroup.LayoutParams layoutParams = c0145.getLayoutParams();
            layoutParams.width = -1;
            layoutParams.height = -2;
            c0145.setAllowCollapse(false);
        }
    }

    public void setTransitioning(boolean z) {
        this.f434 = z;
        setDescendantFocusability(z ? 393216 : 262144);
    }

    @Override // android.view.View
    public void setVisibility(int i) {
        super.setVisibility(i);
        boolean z = i == 0;
        android.graphics.drawable.Drawable drawable = this.f436;
        if (drawable != null) {
            drawable.setVisible(z, false);
        }
        android.graphics.drawable.Drawable drawable2 = this.f437;
        if (drawable2 != null) {
            drawable2.setVisible(z, false);
        }
        android.graphics.drawable.Drawable drawable3 = this.f432;
        if (drawable3 != null) {
            drawable3.setVisible(z, false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public android.view.ActionMode startActionModeForChild(android.view.View view, android.view.ActionMode.Callback callback) {
        return null;
    }

    @Override // android.view.View
    public boolean verifyDrawable(android.graphics.drawable.Drawable drawable) {
        if (drawable == this.f436 && !this.f433) {
            return true;
        }
        if (drawable == this.f437 && this.f440) {
            return true;
        }
        return (drawable == this.f432 && this.f433) || super.verifyDrawable(drawable);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean m393(android.view.View view) {
        return view == null || view.getVisibility() == 8 || view.getMeasuredHeight() == 0;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int m394(android.view.View view) {
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) view.getLayoutParams();
        return view.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public android.view.ActionMode startActionModeForChild(android.view.View view, android.view.ActionMode.Callback callback, int i) {
        if (i != 0) {
            return super.startActionModeForChild(view, callback, i);
        }
        return null;
    }
}
