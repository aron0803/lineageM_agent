package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class ButtonBarLayout extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f547;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f548;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f549;

    public ButtonBarLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f549 = -1;
        int[] iArr = p078.C1691.f8697;
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr);
        p116.C2415.m8664(this, context, iArr, attributeSet, typedArrayObtainStyledAttributes, 0, 0);
        this.f547 = typedArrayObtainStyledAttributes.getBoolean(p078.C1691.f8720, true);
        typedArrayObtainStyledAttributes.recycle();
        if (getOrientation() == 1) {
            setStacked(this.f547);
        }
    }

    private void setStacked(boolean z) {
        if (this.f548 != z) {
            if (!z || this.f547) {
                this.f548 = z;
                setOrientation(z ? 1 : 0);
                setGravity(z ? 8388613 : 80);
                android.view.View viewFindViewById = findViewById(p078.C1687.f8493);
                if (viewFindViewById != null) {
                    viewFindViewById.setVisibility(z ? 8 : 4);
                }
                for (int childCount = getChildCount() - 2; childCount >= 0; childCount--) {
                    bringChildToFront(getChildAt(childCount));
                }
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public void onMeasure(int i, int i2) {
        int iMakeMeasureSpec;
        boolean z;
        int size = android.view.View.MeasureSpec.getSize(i);
        int paddingBottom = 0;
        if (this.f547) {
            if (size > this.f549 && m478()) {
                setStacked(false);
            }
            this.f549 = size;
        }
        if (m478() || android.view.View.MeasureSpec.getMode(i) != 1073741824) {
            iMakeMeasureSpec = i;
            z = false;
        } else {
            iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(size, Integer.MIN_VALUE);
            z = true;
        }
        super.onMeasure(iMakeMeasureSpec, i2);
        if (this.f547 && !m478() && (getMeasuredWidthAndState() & (-16777216)) == 16777216) {
            setStacked(true);
            z = true;
        }
        if (z) {
            super.onMeasure(i, i2);
        }
        int iM479 = m479(0);
        if (iM479 >= 0) {
            android.view.View childAt = getChildAt(iM479);
            android.widget.LinearLayout.LayoutParams layoutParams = (android.widget.LinearLayout.LayoutParams) childAt.getLayoutParams();
            int paddingTop = getPaddingTop() + childAt.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            if (m478()) {
                int iM4710 = m479(iM479 + 1);
                if (iM4710 >= 0) {
                    paddingTop += getChildAt(iM4710).getPaddingTop() + ((int) (getResources().getDisplayMetrics().density * 16.0f));
                }
                paddingBottom = paddingTop;
            } else {
                paddingBottom = paddingTop + getPaddingBottom();
            }
        }
        if (p116.C2415.m8645(this) != paddingBottom) {
            setMinimumHeight(paddingBottom);
            if (i2 == 0) {
                super.onMeasure(i, i2);
            }
        }
    }

    public void setAllowStacking(boolean z) {
        if (this.f547 != z) {
            this.f547 = z;
            if (!z && m478()) {
                setStacked(false);
            }
            requestLayout();
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean m478() {
        return this.f548;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int m479(int i) {
        int childCount = getChildCount();
        while (i < childCount) {
            if (getChildAt(i).getVisibility() == 0) {
                return i;
            }
            i++;
        }
        return -1;
    }
}
