package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class ContentFrameLayout extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.graphics.Rect f550;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.appcompat.widget.ContentFrameLayout.InterfaceC0115 f551;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.util.TypedValue f552;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.util.TypedValue f553;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.util.TypedValue f554;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.util.TypedValue f555;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.util.TypedValue f556;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.util.TypedValue f557;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ContentFrameLayout$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0115 {
        void onDetachedFromWindow();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo481();
    }

    public ContentFrameLayout(android.content.Context context) {
        this(context, null);
    }

    public android.util.TypedValue getFixedHeightMajor() {
        if (this.f554 == null) {
            this.f554 = new android.util.TypedValue();
        }
        return this.f554;
    }

    public android.util.TypedValue getFixedHeightMinor() {
        if (this.f555 == null) {
            this.f555 = new android.util.TypedValue();
        }
        return this.f555;
    }

    public android.util.TypedValue getFixedWidthMajor() {
        if (this.f556 == null) {
            this.f556 = new android.util.TypedValue();
        }
        return this.f556;
    }

    public android.util.TypedValue getFixedWidthMinor() {
        if (this.f557 == null) {
            this.f557 = new android.util.TypedValue();
        }
        return this.f557;
    }

    public android.util.TypedValue getMinWidthMajor() {
        if (this.f552 == null) {
            this.f552 = new android.util.TypedValue();
        }
        return this.f552;
    }

    public android.util.TypedValue getMinWidthMinor() {
        if (this.f553 == null) {
            this.f553 = new android.util.TypedValue();
        }
        return this.f553;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        androidx.appcompat.widget.ContentFrameLayout.InterfaceC0115 interfaceC0115 = this.f551;
        if (interfaceC0115 != null) {
            interfaceC0115.mo481();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        androidx.appcompat.widget.ContentFrameLayout.InterfaceC0115 interfaceC0115 = this.f551;
        if (interfaceC0115 != null) {
            interfaceC0115.onDetachedFromWindow();
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x004a  */
    /* JADX WARN: Code duplicated, block: B:22:0x0060  */
    /* JADX WARN: Code duplicated, block: B:37:0x0086  */
    /* JADX WARN: Code duplicated, block: B:54:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:56:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:57:0x00db  */
    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        boolean z;
        int i3;
        int i4;
        float fraction;
        int i5;
        int i6;
        float fraction2;
        int i7;
        int i8;
        float fraction3;
        android.util.DisplayMetrics displayMetrics = getContext().getResources().getDisplayMetrics();
        boolean z2 = true;
        boolean z3 = displayMetrics.widthPixels < displayMetrics.heightPixels;
        int mode = android.view.View.MeasureSpec.getMode(i);
        int mode2 = android.view.View.MeasureSpec.getMode(i2);
        if (mode != Integer.MIN_VALUE) {
            z = false;
        } else {
            android.util.TypedValue typedValue = z3 ? this.f557 : this.f556;
            if (typedValue == null || (i7 = typedValue.type) == 0) {
                z = false;
            } else {
                if (i7 == 5) {
                    fraction3 = typedValue.getDimension(displayMetrics);
                } else {
                    if (i7 == 6) {
                        int i9 = displayMetrics.widthPixels;
                        fraction3 = typedValue.getFraction(i9, i9);
                    } else {
                        i8 = 0;
                    }
                    if (i8 > 0) {
                        android.graphics.Rect rect = this.f550;
                        i = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.min(i8 - (rect.left + rect.right), android.view.View.MeasureSpec.getSize(i)), 1073741824);
                        z = true;
                    } else {
                        z = false;
                    }
                }
                i8 = (int) fraction3;
                if (i8 > 0) {
                    android.graphics.Rect rect2 = this.f550;
                    i = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.min(i8 - (rect2.left + rect2.right), android.view.View.MeasureSpec.getSize(i)), 1073741824);
                    z = true;
                } else {
                    z = false;
                }
            }
        }
        if (mode2 == Integer.MIN_VALUE) {
            android.util.TypedValue typedValue2 = z3 ? this.f554 : this.f555;
            if (typedValue2 != null && (i5 = typedValue2.type) != 0) {
                if (i5 == 5) {
                    fraction2 = typedValue2.getDimension(displayMetrics);
                } else {
                    if (i5 == 6) {
                        int i10 = displayMetrics.heightPixels;
                        fraction2 = typedValue2.getFraction(i10, i10);
                    } else {
                        i6 = 0;
                    }
                    if (i6 > 0) {
                        android.graphics.Rect rect3 = this.f550;
                        i2 = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.min(i6 - (rect3.top + rect3.bottom), android.view.View.MeasureSpec.getSize(i2)), 1073741824);
                    }
                }
                i6 = (int) fraction2;
                if (i6 > 0) {
                    android.graphics.Rect rect4 = this.f550;
                    i2 = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.min(i6 - (rect4.top + rect4.bottom), android.view.View.MeasureSpec.getSize(i2)), 1073741824);
                }
            }
        }
        super.onMeasure(i, i2);
        int measuredWidth = getMeasuredWidth();
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824);
        if (z || mode != Integer.MIN_VALUE) {
            z2 = false;
        } else {
            android.util.TypedValue typedValue3 = z3 ? this.f553 : this.f552;
            if (typedValue3 == null || (i3 = typedValue3.type) == 0) {
                z2 = false;
            } else {
                if (i3 == 5) {
                    fraction = typedValue3.getDimension(displayMetrics);
                } else {
                    if (i3 == 6) {
                        int i11 = displayMetrics.widthPixels;
                        fraction = typedValue3.getFraction(i11, i11);
                    } else {
                        i4 = 0;
                    }
                    if (i4 > 0) {
                        android.graphics.Rect rect5 = this.f550;
                        i4 -= rect5.left + rect5.right;
                    }
                    if (measuredWidth < i4) {
                        iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i4, 1073741824);
                    } else {
                        z2 = false;
                    }
                }
                i4 = (int) fraction;
                if (i4 > 0) {
                    android.graphics.Rect rect6 = this.f550;
                    i4 -= rect6.left + rect6.right;
                }
                if (measuredWidth < i4) {
                    iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i4, 1073741824);
                } else {
                    z2 = false;
                }
            }
        }
        if (z2) {
            super.onMeasure(iMakeMeasureSpec, i2);
        }
    }

    public void setAttachListener(androidx.appcompat.widget.ContentFrameLayout.InterfaceC0115 interfaceC0115) {
        this.f551 = interfaceC0115;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m480(int i, int i2, int i3, int i4) {
        this.f550.set(i, i2, i3, i4);
        if (p116.C2415.m8656(this)) {
            requestLayout();
        }
    }

    public ContentFrameLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ContentFrameLayout(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f550 = new android.graphics.Rect();
    }
}
