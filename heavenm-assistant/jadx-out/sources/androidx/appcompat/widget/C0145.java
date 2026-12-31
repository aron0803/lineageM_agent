package androidx.appcompat.widget;

/* JADX INFO: renamed from: androidx.appcompat.widget.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0145 extends android.widget.HorizontalScrollView implements android.widget.AdapterView.OnItemSelectedListener {

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final android.view.animation.Interpolator f703 = new android.view.animation.DecelerateInterpolator();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f704;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f705;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.Runnable f706;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0145.ViewOnClickListenerC0147 f707;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f708;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f709;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.widget.C0143 f710;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f711;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.Spinner f712;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ⰼ$ᡋ, reason: contains not printable characters */
    public class C0146 extends android.widget.BaseAdapter {
        public C0146() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return androidx.appcompat.widget.C0145.this.f710.getChildCount();
        }

        @Override // android.widget.Adapter
        public java.lang.Object getItem(int i) {
            return ((androidx.appcompat.widget.C0145.C0149) androidx.appcompat.widget.C0145.this.f710.getChildAt(i)).m601();
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
            if (view == null) {
                return androidx.appcompat.widget.C0145.this.m596((p112.AbstractC2283.AbstractC2285) getItem(i), true);
            }
            ((androidx.appcompat.widget.C0145.C0149) view).m603((p112.AbstractC2283.AbstractC2285) getItem(i));
            return view;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ⰼ$ⰼ, reason: contains not printable characters */
    public class ViewOnClickListenerC0147 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0147() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            ((androidx.appcompat.widget.C0145.C0149) view).m601().m8336();
            int childCount = androidx.appcompat.widget.C0145.this.f710.getChildCount();
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = androidx.appcompat.widget.C0145.this.f710.getChildAt(i);
                childAt.setSelected(childAt == view);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ⰼ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0148 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f715;

        public RunnableC0148(android.view.View view) {
            this.f715 = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.appcompat.widget.C0145.this.smoothScrollTo(this.f715.getLeft() - ((androidx.appcompat.widget.C0145.this.getWidth() - this.f715.getWidth()) / 2), 0);
            androidx.appcompat.widget.C0145.this.f706 = null;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ⰼ$㷘, reason: contains not printable characters */
    public class C0149 extends android.widget.LinearLayout {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int[] f717;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p112.AbstractC2283.AbstractC2285 f718;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.view.View f719;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.widget.TextView f721;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.widget.ImageView f722;

        /* JADX WARN: Illegal instructions before constructor call */
        public C0149(android.content.Context context, p112.AbstractC2283.AbstractC2285 abstractC2285, boolean z) {
            int i = p078.C1688.f8541;
            super(context, null, i);
            int[] iArr = {android.R.attr.background};
            this.f717 = iArr;
            this.f718 = abstractC2285;
            p141.C2689 c2689M9561 = p141.C2689.m9561(context, null, iArr, i, 0);
            if (c2689M9561.m9575(0)) {
                setBackgroundDrawable(c2689M9561.m9576(0));
            }
            c2689M9561.m9573();
            if (z) {
                setGravity(8388627);
            }
            m602();
        }

        @Override // android.view.View
        public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            super.onInitializeAccessibilityEvent(accessibilityEvent);
            accessibilityEvent.setClassName("androidx.appcompat.app.ActionBar$Tab");
        }

        @Override // android.view.View
        public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            accessibilityNodeInfo.setClassName("androidx.appcompat.app.ActionBar$Tab");
        }

        @Override // android.widget.LinearLayout, android.view.View
        public void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            if (androidx.appcompat.widget.C0145.this.f709 > 0) {
                int measuredWidth = getMeasuredWidth();
                int i3 = androidx.appcompat.widget.C0145.this.f709;
                if (measuredWidth > i3) {
                    super.onMeasure(android.view.View.MeasureSpec.makeMeasureSpec(i3, 1073741824), i2);
                }
            }
        }

        @Override // android.view.View
        public void setSelected(boolean z) {
            boolean z2 = isSelected() != z;
            super.setSelected(z);
            if (z2 && z) {
                sendAccessibilityEvent(4);
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p112.AbstractC2283.AbstractC2285 m601() {
            return this.f718;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m602() {
            p112.AbstractC2283.AbstractC2285 abstractC2285 = this.f718;
            android.view.View viewM8332 = abstractC2285.m8332();
            if (viewM8332 != null) {
                android.view.ViewParent parent = viewM8332.getParent();
                if (parent != this) {
                    if (parent != null) {
                        ((android.view.ViewGroup) parent).removeView(viewM8332);
                    }
                    addView(viewM8332);
                }
                this.f719 = viewM8332;
                android.widget.TextView textView = this.f721;
                if (textView != null) {
                    textView.setVisibility(8);
                }
                android.widget.ImageView imageView = this.f722;
                if (imageView != null) {
                    imageView.setVisibility(8);
                    this.f722.setImageDrawable(null);
                    return;
                }
                return;
            }
            android.view.View view = this.f719;
            if (view != null) {
                removeView(view);
                this.f719 = null;
            }
            android.graphics.drawable.Drawable drawableM8333 = abstractC2285.m8333();
            java.lang.CharSequence charSequenceM8335 = abstractC2285.m8335();
            if (drawableM8333 != null) {
                if (this.f722 == null) {
                    p141.C2680 c2680 = new p141.C2680(getContext());
                    android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(-2, -2);
                    layoutParams.gravity = 16;
                    c2680.setLayoutParams(layoutParams);
                    addView(c2680, 0);
                    this.f722 = c2680;
                }
                this.f722.setImageDrawable(drawableM8333);
                this.f722.setVisibility(0);
            } else {
                android.widget.ImageView imageView2 = this.f722;
                if (imageView2 != null) {
                    imageView2.setVisibility(8);
                    this.f722.setImageDrawable(null);
                }
            }
            boolean zIsEmpty = android.text.TextUtils.isEmpty(charSequenceM8335);
            if (zIsEmpty) {
                android.widget.TextView textView2 = this.f721;
                if (textView2 != null) {
                    textView2.setVisibility(8);
                    this.f721.setText((java.lang.CharSequence) null);
                }
            } else {
                if (this.f721 == null) {
                    p141.C2688 c2688 = new p141.C2688(getContext(), null, p078.C1688.f8549);
                    c2688.setEllipsize(android.text.TextUtils.TruncateAt.END);
                    android.widget.LinearLayout.LayoutParams layoutParams2 = new android.widget.LinearLayout.LayoutParams(-2, -2);
                    layoutParams2.gravity = 16;
                    c2688.setLayoutParams(layoutParams2);
                    addView(c2688);
                    this.f721 = c2688;
                }
                this.f721.setText(charSequenceM8335);
                this.f721.setVisibility(0);
            }
            android.widget.ImageView imageView3 = this.f722;
            if (imageView3 != null) {
                imageView3.setContentDescription(abstractC2285.m8334());
            }
            p141.C2703.m9633(this, zIsEmpty ? abstractC2285.m8334() : null);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m603(p112.AbstractC2283.AbstractC2285 abstractC2285) {
            this.f718 = abstractC2285;
            m602();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        java.lang.Runnable runnable = this.f706;
        if (runnable != null) {
            post(runnable);
        }
    }

    @Override // android.view.View
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        super.onConfigurationChanged(configuration);
        p114.C2374 c2374M8572 = p114.C2374.m8572(getContext());
        setContentHeight(c2374M8572.m8575());
        this.f704 = c2374M8572.m8579();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        java.lang.Runnable runnable = this.f706;
        if (runnable != null) {
            removeCallbacks(runnable);
        }
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
        ((androidx.appcompat.widget.C0145.C0149) view).m601().m8336();
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        int mode = android.view.View.MeasureSpec.getMode(i);
        boolean z = mode == 1073741824;
        setFillViewport(z);
        int childCount = this.f710.getChildCount();
        if (childCount <= 1 || !(mode == 1073741824 || mode == Integer.MIN_VALUE)) {
            this.f709 = -1;
        } else {
            if (childCount > 2) {
                this.f709 = (int) (android.view.View.MeasureSpec.getSize(i) * 0.4f);
            } else {
                this.f709 = android.view.View.MeasureSpec.getSize(i) / 2;
            }
            this.f709 = java.lang.Math.min(this.f709, this.f704);
        }
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(this.f705, 1073741824);
        if (z || !this.f708) {
            m597();
        } else {
            this.f710.measure(0, iMakeMeasureSpec);
            if (this.f710.getMeasuredWidth() > android.view.View.MeasureSpec.getSize(i)) {
                m600();
            } else {
                m597();
            }
        }
        int measuredWidth = getMeasuredWidth();
        super.onMeasure(i, iMakeMeasureSpec);
        int measuredWidth2 = getMeasuredWidth();
        if (!z || measuredWidth == measuredWidth2) {
            return;
        }
        setTabSelected(this.f711);
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
    }

    public void setAllowCollapse(boolean z) {
        this.f708 = z;
    }

    public void setContentHeight(int i) {
        this.f705 = i;
        requestLayout();
    }

    public void setTabSelected(int i) {
        this.f711 = i;
        int childCount = this.f710.getChildCount();
        int i2 = 0;
        while (i2 < childCount) {
            android.view.View childAt = this.f710.getChildAt(i2);
            boolean z = i2 == i;
            childAt.setSelected(z);
            if (z) {
                m598(i);
            }
            i2++;
        }
        android.widget.Spinner spinner = this.f712;
        if (spinner == null || i < 0) {
            return;
        }
        spinner.setSelection(i);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.widget.Spinner m595() {
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = new androidx.appcompat.widget.AppCompatSpinner(getContext(), null, p078.C1688.f8511);
        appCompatSpinner.setLayoutParams(new androidx.appcompat.widget.C0143.C0144(-2, -1));
        appCompatSpinner.setOnItemSelectedListener(this);
        return appCompatSpinner;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0145.C0149 m596(p112.AbstractC2283.AbstractC2285 abstractC2285, boolean z) {
        androidx.appcompat.widget.C0145.C0149 c0149 = new androidx.appcompat.widget.C0145.C0149(getContext(), abstractC2285, z);
        if (z) {
            c0149.setBackgroundDrawable(null);
            c0149.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, this.f705));
            return c0149;
        }
        c0149.setFocusable(true);
        if (this.f707 == null) {
            this.f707 = new androidx.appcompat.widget.C0145.ViewOnClickListenerC0147();
        }
        c0149.setOnClickListener(this.f707);
        return c0149;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean m597() {
        if (!m599()) {
            return false;
        }
        removeView(this.f712);
        addView(this.f710, new android.view.ViewGroup.LayoutParams(-2, -1));
        setTabSelected(this.f712.getSelectedItemPosition());
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m598(int i) {
        android.view.View childAt = this.f710.getChildAt(i);
        java.lang.Runnable runnable = this.f706;
        if (runnable != null) {
            removeCallbacks(runnable);
        }
        androidx.appcompat.widget.C0145.RunnableC0148 runnableC0148 = new androidx.appcompat.widget.C0145.RunnableC0148(childAt);
        this.f706 = runnableC0148;
        post(runnableC0148);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean m599() {
        android.widget.Spinner spinner = this.f712;
        return spinner != null && spinner.getParent() == this;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m600() {
        if (m599()) {
            return;
        }
        if (this.f712 == null) {
            this.f712 = m595();
        }
        removeView(this.f710);
        addView(this.f712, new android.view.ViewGroup.LayoutParams(-2, -1));
        if (this.f712.getAdapter() == null) {
            this.f712.setAdapter((android.widget.SpinnerAdapter) new androidx.appcompat.widget.C0145.C0146());
        }
        java.lang.Runnable runnable = this.f706;
        if (runnable != null) {
            removeCallbacks(runnable);
            this.f706 = null;
        }
        this.f712.setSelection(this.f711);
    }
}
