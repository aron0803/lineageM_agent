package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0502 extends androidx.recyclerview.widget.RecyclerView.AbstractC0403 implements androidx.recyclerview.widget.RecyclerView.InterfaceC0415 {

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public static final int[] f2001 = {android.R.attr.state_pressed};

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public static final int[] f2002 = new int[0];

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final android.animation.ValueAnimator f2003;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable f2004;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public float f2006;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView.AbstractC0417 f2008;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f2010;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int f2011;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f2012;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f2013;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.drawable.StateListDrawable f2015;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f2016;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int f2018;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView f2019;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.graphics.drawable.StateListDrawable f2021;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f2023;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable f2024;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final java.lang.Runnable f2025;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f2026;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final int f2028;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public float f2029;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public int f2030;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f2031;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f2027 = 0;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f2007 = 0;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f2020 = false;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f2022 = false;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int f2014 = 0;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int f2017 = 0;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final int[] f2009 = new int[2];

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final int[] f2005 = new int[2];

    /* JADX INFO: renamed from: androidx.recyclerview.widget.䊌$ᡋ, reason: contains not printable characters */
    public class C0503 extends androidx.recyclerview.widget.RecyclerView.AbstractC0417 {
        public C0503() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0417
        /* JADX INFO: renamed from: ᡋ */
        public void mo1956(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
            androidx.recyclerview.widget.C0502.this.m2461(recyclerView.computeHorizontalScrollOffset(), recyclerView.computeVerticalScrollOffset());
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.䊌$ⰼ, reason: contains not printable characters */
    public class C0504 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f2034 = false;

        public C0504() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f2034 = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            if (this.f2034) {
                this.f2034 = false;
                return;
            }
            if (((java.lang.Float) androidx.recyclerview.widget.C0502.this.f2003.getAnimatedValue()).floatValue() == 0.0f) {
                androidx.recyclerview.widget.C0502 c0502 = androidx.recyclerview.widget.C0502.this;
                c0502.f2030 = 0;
                c0502.m2469(0);
            } else {
                androidx.recyclerview.widget.C0502 c0503 = androidx.recyclerview.widget.C0502.this;
                c0503.f2030 = 2;
                c0503.m2455();
            }
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.䊌$Ⲩ, reason: contains not printable characters */
    public class RunnableC0505 implements java.lang.Runnable {
        public RunnableC0505() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.recyclerview.widget.C0502.this.m2460(500);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.䊌$㷘, reason: contains not printable characters */
    public class C0506 implements android.animation.ValueAnimator.AnimatorUpdateListener {
        public C0506() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            int iFloatValue = (int) (((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue() * 255.0f);
            androidx.recyclerview.widget.C0502.this.f2015.setAlpha(iFloatValue);
            androidx.recyclerview.widget.C0502.this.f2024.setAlpha(iFloatValue);
            androidx.recyclerview.widget.C0502.this.m2455();
        }
    }

    public C0502(androidx.recyclerview.widget.RecyclerView recyclerView, android.graphics.drawable.StateListDrawable stateListDrawable, android.graphics.drawable.Drawable drawable, android.graphics.drawable.StateListDrawable stateListDrawable2, android.graphics.drawable.Drawable drawable2, int i, int i2, int i3) {
        android.animation.ValueAnimator valueAnimatorOfFloat = android.animation.ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f2003 = valueAnimatorOfFloat;
        this.f2030 = 0;
        this.f2025 = new androidx.recyclerview.widget.C0502.RunnableC0505();
        this.f2008 = new androidx.recyclerview.widget.C0502.C0503();
        this.f2015 = stateListDrawable;
        this.f2024 = drawable;
        this.f2021 = stateListDrawable2;
        this.f2004 = drawable2;
        this.f2031 = java.lang.Math.max(i, stateListDrawable.getIntrinsicWidth());
        this.f2016 = java.lang.Math.max(i, drawable.getIntrinsicWidth());
        this.f2011 = java.lang.Math.max(i, stateListDrawable2.getIntrinsicWidth());
        this.f2028 = java.lang.Math.max(i, drawable2.getIntrinsicWidth());
        this.f2018 = i2;
        this.f2013 = i3;
        stateListDrawable.setAlpha(255);
        drawable.setAlpha(255);
        valueAnimatorOfFloat.addListener(new androidx.recyclerview.widget.C0502.C0504());
        valueAnimatorOfFloat.addUpdateListener(new androidx.recyclerview.widget.C0502.C0506());
        m2465(recyclerView);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final int m2450(float f, float f2, int[] iArr, int i, int i2, int i3) {
        int i4 = iArr[1] - iArr[0];
        if (i4 == 0) {
            return 0;
        }
        int i5 = i - i3;
        int i6 = (int) (((f2 - f) / i4) * i5);
        int i7 = i2 + i6;
        if (i7 >= i5 || i7 < 0) {
            return 0;
        }
        return i6;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m2451(int i) {
        m2468();
        this.f2019.postDelayed(this.f2025, i);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m2452(android.graphics.Canvas canvas) {
        int i = this.f2027;
        int i2 = this.f2031;
        int i3 = i - i2;
        int i4 = this.f2026;
        int i5 = this.f2023;
        int i6 = i4 - (i5 / 2);
        this.f2015.setBounds(0, 0, i2, i5);
        this.f2024.setBounds(0, 0, this.f2016, this.f2007);
        if (!m2463()) {
            canvas.translate(i3, 0.0f);
            this.f2024.draw(canvas);
            canvas.translate(0.0f, i6);
            this.f2015.draw(canvas);
            canvas.translate(-i3, -i6);
            return;
        }
        this.f2024.draw(canvas);
        canvas.translate(this.f2031, i6);
        canvas.scale(-1.0f, 1.0f);
        this.f2015.draw(canvas);
        canvas.scale(-1.0f, 1.0f);
        canvas.translate(-this.f2031, -i6);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final int[] m2453() {
        int[] iArr = this.f2009;
        int i = this.f2013;
        iArr[0] = i;
        iArr[1] = this.f2007 - i;
        return iArr;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m2454() {
        int i = this.f2030;
        if (i != 0) {
            if (i != 3) {
                return;
            } else {
                this.f2003.cancel();
            }
        }
        this.f2030 = 1;
        android.animation.ValueAnimator valueAnimator = this.f2003;
        valueAnimator.setFloatValues(((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue(), 1.0f);
        this.f2003.setDuration(500L);
        this.f2003.setStartDelay(0L);
        this.f2003.start();
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m2455() {
        this.f2019.invalidate();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final void m2456(android.graphics.Canvas canvas) {
        int i = this.f2007;
        int i2 = this.f2011;
        int i3 = i - i2;
        int i4 = this.f2010;
        int i5 = this.f2012;
        int i6 = i4 - (i5 / 2);
        this.f2021.setBounds(0, 0, i5, i2);
        this.f2004.setBounds(0, 0, this.f2027, this.f2028);
        canvas.translate(0.0f, i3);
        this.f2004.draw(canvas);
        canvas.translate(i6, 0.0f);
        this.f2021.draw(canvas);
        canvas.translate(-i6, -i3);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m2457() {
        this.f2019.m1727(this);
        this.f2019.m1749(this);
        this.f2019.m1761(this.f2008);
        m2468();
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean m2458(float f, float f2) {
        if (f2 < this.f2007 - this.f2011) {
            return false;
        }
        int i = this.f2010;
        int i2 = this.f2012;
        return f >= ((float) (i - (i2 / 2))) && f <= ((float) (i + (i2 / 2)));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.InterfaceC0415
    /* JADX INFO: renamed from: ⰼ */
    public void mo1953(androidx.recyclerview.widget.RecyclerView recyclerView, android.view.MotionEvent motionEvent) {
        if (this.f2014 == 0) {
            return;
        }
        if (motionEvent.getAction() == 0) {
            boolean zM2459 = m2459(motionEvent.getX(), motionEvent.getY());
            boolean zM2458 = m2458(motionEvent.getX(), motionEvent.getY());
            if (zM2459 || zM2458) {
                if (zM2458) {
                    this.f2017 = 1;
                    this.f2006 = (int) motionEvent.getX();
                } else if (zM2459) {
                    this.f2017 = 2;
                    this.f2029 = (int) motionEvent.getY();
                }
                m2469(2);
                return;
            }
            return;
        }
        if (motionEvent.getAction() == 1 && this.f2014 == 2) {
            this.f2029 = 0.0f;
            this.f2006 = 0.0f;
            m2469(1);
            this.f2017 = 0;
            return;
        }
        if (motionEvent.getAction() == 2 && this.f2014 == 2) {
            m2454();
            if (this.f2017 == 1) {
                m2462(motionEvent.getX());
            }
            if (this.f2017 == 2) {
                m2466(motionEvent.getY());
            }
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m2459(float f, float f2) {
        if (m2463()) {
            if (f > this.f2031) {
                return false;
            }
        } else if (f < this.f2027 - this.f2031) {
            return false;
        }
        int i = this.f2026;
        int i2 = this.f2023;
        return f2 >= ((float) (i - (i2 / 2))) && f2 <= ((float) (i + (i2 / 2)));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.InterfaceC0415
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo1954(androidx.recyclerview.widget.RecyclerView recyclerView, android.view.MotionEvent motionEvent) {
        int i = this.f2014;
        if (i != 1) {
            return i == 2;
        }
        boolean zM2459 = m2459(motionEvent.getX(), motionEvent.getY());
        boolean zM2458 = m2458(motionEvent.getX(), motionEvent.getY());
        if (motionEvent.getAction() != 0 || (!zM2459 && !zM2458)) {
            return false;
        }
        if (zM2458) {
            this.f2017 = 1;
            this.f2006 = (int) motionEvent.getX();
        } else if (zM2459) {
            this.f2017 = 2;
            this.f2029 = (int) motionEvent.getY();
        }
        m2469(2);
        return true;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m2460(int i) {
        int i2 = this.f2030;
        if (i2 == 1) {
            this.f2003.cancel();
        } else if (i2 != 2) {
            return;
        }
        this.f2030 = 3;
        android.animation.ValueAnimator valueAnimator = this.f2003;
        valueAnimator.setFloatValues(((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue(), 0.0f);
        this.f2003.setDuration(i);
        this.f2003.start();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m2461(int i, int i2) {
        int iComputeVerticalScrollRange = this.f2019.computeVerticalScrollRange();
        int i3 = this.f2007;
        this.f2020 = iComputeVerticalScrollRange - i3 > 0 && i3 >= this.f2018;
        int iComputeHorizontalScrollRange = this.f2019.computeHorizontalScrollRange();
        int i4 = this.f2027;
        boolean z = iComputeHorizontalScrollRange - i4 > 0 && i4 >= this.f2018;
        this.f2022 = z;
        boolean z2 = this.f2020;
        if (!z2 && !z) {
            if (this.f2014 != 0) {
                m2469(0);
                return;
            }
            return;
        }
        if (z2) {
            float f = i3;
            this.f2026 = (int) ((f * (i2 + (f / 2.0f))) / iComputeVerticalScrollRange);
            this.f2023 = java.lang.Math.min(i3, (i3 * i3) / iComputeVerticalScrollRange);
        }
        if (this.f2022) {
            float f2 = i4;
            this.f2010 = (int) ((f2 * (i + (f2 / 2.0f))) / iComputeHorizontalScrollRange);
            this.f2012 = java.lang.Math.min(i4, (i4 * i4) / iComputeHorizontalScrollRange);
        }
        int i5 = this.f2014;
        if (i5 == 0 || i5 == 1) {
            m2469(1);
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m2462(float f) {
        int[] iArrM2467 = m2467();
        float fMax = java.lang.Math.max(iArrM2467[0], java.lang.Math.min(iArrM2467[1], f));
        if (java.lang.Math.abs(this.f2010 - fMax) < 2.0f) {
            return;
        }
        int iM2450 = m2450(this.f2006, fMax, iArrM2467, this.f2019.computeHorizontalScrollRange(), this.f2019.computeHorizontalScrollOffset(), this.f2027);
        if (iM2450 != 0) {
            this.f2019.scrollBy(iM2450, 0);
        }
        this.f2006 = fMax;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final boolean m2463() {
        return p116.C2415.m8647(this.f2019) == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0403
    /* JADX INFO: renamed from: 㭈 */
    public void mo1882(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (this.f2027 != this.f2019.getWidth() || this.f2007 != this.f2019.getHeight()) {
            this.f2027 = this.f2019.getWidth();
            this.f2007 = this.f2019.getHeight();
            m2469(0);
        } else if (this.f2030 != 0) {
            if (this.f2020) {
                m2452(canvas);
            }
            if (this.f2022) {
                m2456(canvas);
            }
        }
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m2464() {
        this.f2019.m1743(this);
        this.f2019.m1815(this);
        this.f2019.m1824(this.f2008);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m2465(androidx.recyclerview.widget.RecyclerView recyclerView) {
        androidx.recyclerview.widget.RecyclerView recyclerView2 = this.f2019;
        if (recyclerView2 == recyclerView) {
            return;
        }
        if (recyclerView2 != null) {
            m2457();
        }
        this.f2019 = recyclerView;
        if (recyclerView != null) {
            m2464();
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final void m2466(float f) {
        int[] iArrM2453 = m2453();
        float fMax = java.lang.Math.max(iArrM2453[0], java.lang.Math.min(iArrM2453[1], f));
        if (java.lang.Math.abs(this.f2026 - fMax) < 2.0f) {
            return;
        }
        int iM2450 = m2450(this.f2029, fMax, iArrM2453, this.f2019.computeVerticalScrollRange(), this.f2019.computeVerticalScrollOffset(), this.f2007);
        if (iM2450 != 0) {
            this.f2019.scrollBy(0, iM2450);
        }
        this.f2029 = fMax;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final int[] m2467() {
        int[] iArr = this.f2005;
        int i = this.f2013;
        iArr[0] = i;
        iArr[1] = this.f2027 - i;
        return iArr;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m2468() {
        this.f2019.removeCallbacks(this.f2025);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m2469(int i) {
        if (i == 2 && this.f2014 != 2) {
            this.f2015.setState(f2001);
            m2468();
        }
        if (i == 0) {
            m2455();
        } else {
            m2454();
        }
        if (this.f2014 == 2 && i != 2) {
            this.f2015.setState(f2002);
            m2451(1200);
        } else if (i == 1) {
            m2451(1500);
        }
        this.f2014 = i;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.InterfaceC0415
    /* JADX INFO: renamed from: 䊌 */
    public void mo1955(boolean z) {
    }
}
