package p101;

/* JADX INFO: renamed from: 㛩.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2092 extends androidx.appcompat.widget.C0143 {

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final android.graphics.Rect f9902;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f9903;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final android.graphics.Rect f9904;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int f9905;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f9906;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f9907;

    public C2092(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    @Override // android.view.View
    public void draw(android.graphics.Canvas canvas) {
        super.draw(canvas);
        android.graphics.drawable.Drawable drawable = this.f9907;
        if (drawable != null) {
            if (this.f9903) {
                this.f9903 = false;
                android.graphics.Rect rect = this.f9902;
                android.graphics.Rect rect2 = this.f9904;
                int right = getRight() - getLeft();
                int bottom = getBottom() - getTop();
                if (this.f9906) {
                    rect.set(0, 0, right, bottom);
                } else {
                    rect.set(getPaddingLeft(), getPaddingTop(), right - getPaddingRight(), bottom - getPaddingBottom());
                }
                android.view.Gravity.apply(this.f9905, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), rect, rect2);
                drawable.setBounds(rect2);
            }
            drawable.draw(canvas);
        }
    }

    @Override // android.view.View
    @android.annotation.TargetApi(21)
    public void drawableHotspotChanged(float f, float f2) {
        super.drawableHotspotChanged(f, f2);
        android.graphics.drawable.Drawable drawable = this.f9907;
        if (drawable != null) {
            drawable.setHotspot(f, f2);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        android.graphics.drawable.Drawable drawable = this.f9907;
        if (drawable == null || !drawable.isStateful()) {
            return;
        }
        this.f9907.setState(getDrawableState());
    }

    @Override // android.view.View
    public android.graphics.drawable.Drawable getForeground() {
        return this.f9907;
    }

    @Override // android.view.View
    public int getForegroundGravity() {
        return this.f9905;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        android.graphics.drawable.Drawable drawable = this.f9907;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
    }

    @Override // androidx.appcompat.widget.C0143, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        this.f9903 = z | this.f9903;
    }

    @Override // android.view.View
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.f9903 = true;
    }

    @Override // android.view.View
    public void setForeground(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2 = this.f9907;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
                unscheduleDrawable(this.f9907);
            }
            this.f9907 = drawable;
            if (drawable != null) {
                setWillNotDraw(false);
                drawable.setCallback(this);
                if (drawable.isStateful()) {
                    drawable.setState(getDrawableState());
                }
                if (this.f9905 == 119) {
                    drawable.getPadding(new android.graphics.Rect());
                }
            } else {
                setWillNotDraw(true);
            }
            requestLayout();
            invalidate();
        }
    }

    @Override // android.view.View
    public void setForegroundGravity(int i) {
        if (this.f9905 != i) {
            if ((8388615 & i) == 0) {
                i |= 8388611;
            }
            if ((i & 112) == 0) {
                i |= 48;
            }
            this.f9905 = i;
            if (i == 119 && this.f9907 != null) {
                this.f9907.getPadding(new android.graphics.Rect());
            }
            requestLayout();
        }
    }

    @Override // android.view.View
    public boolean verifyDrawable(android.graphics.drawable.Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f9907;
    }

    public C2092(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f9902 = new android.graphics.Rect();
        this.f9904 = new android.graphics.Rect();
        this.f9905 = 119;
        this.f9906 = true;
        this.f9903 = false;
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context, attributeSet, p012.C0874.f3912, i, 0, new int[0]);
        this.f9905 = typedArrayM7487.getInt(p012.C0874.f3967, this.f9905);
        android.graphics.drawable.Drawable drawable = typedArrayM7487.getDrawable(p012.C0874.f4025);
        if (drawable != null) {
            setForeground(drawable);
        }
        this.f9906 = typedArrayM7487.getBoolean(p012.C0874.f3996, true);
        typedArrayM7487.recycle();
    }
}
