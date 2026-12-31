package com.google.android.material.bottomsheet;

/* JADX INFO: loaded from: classes.dex */
public class BottomSheetBehavior<V extends android.view.View> extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<V> {

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public static final int f2561 = p012.C0876.f4211;

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int f2562;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f2563;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean f2564;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.animation.ValueAnimator f2565;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public java.util.Map<android.view.View, java.lang.Integer> f2566;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f2567;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public int f2568;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public android.view.VelocityTracker f2569;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f2570;

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public int f2571;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public com.google.android.material.bottomsheet.BottomSheetBehavior<V>.RunnableC0584 f2572;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<V> f2573;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f2574;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f2575;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f2576;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final java.util.ArrayList<com.google.android.material.bottomsheet.BottomSheetBehavior.AbstractC0587> f2577;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public float f2578;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean f2579;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f2580;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f2581;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f2582;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f2583;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f2584;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean f2585;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public int f2586;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public int f2587;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public float f2588;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.view.View> f2589;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f2590;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int f2591;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f2592;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public int f2593;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float f2594;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean f2595;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f2596;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public int f2597;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f2598;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p124.C2544 f2599;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p124.C2548 f2600;

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final p036.C1181.AbstractC1183 f2601;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public p036.C1181 f2602;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2603;

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$Խ, reason: contains not printable characters */
    public class RunnableC0584 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.view.View f2604;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f2605;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f2606;

        public RunnableC0584(android.view.View view, int i) {
            this.f2604 = view;
            this.f2606 = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            p036.C1181 c1181 = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2602;
            if (c1181 == null || !c1181.m5606(true)) {
                com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2932(this.f2606);
            } else {
                p116.C2415.m8700(this.f2604, this);
            }
            this.f2605 = false;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$ᡋ, reason: contains not printable characters */
    public class C0585 implements android.animation.ValueAnimator.AnimatorUpdateListener {
        public C0585() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            float fFloatValue = ((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue();
            if (com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2599 != null) {
                com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2599.m9125(fFloatValue);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$ⰼ, reason: contains not printable characters */
    public class C0586 implements p101.C2093.InterfaceC2095 {
        public C0586() {
        }

        @Override // p101.C2093.InterfaceC2095
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p116.C2488 mo2942(android.view.View view, p116.C2488 c2488, p101.C2093.C2097 c2097) {
            com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2592 = c2488.m8983().f4821;
            com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2909(false);
            return c2488;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$ⱍ, reason: contains not printable characters */
    public static abstract class AbstractC0587 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public abstract void m2943(android.view.View view, int i);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract void m2944(android.view.View view, float f);
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$Ⲩ, reason: contains not printable characters */
    public class RunnableC0588 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f2610;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f2611;

        public RunnableC0588(android.view.View view, int i) {
            this.f2610 = view;
            this.f2611 = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2939(this.f2610, this.f2611);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$㷘, reason: contains not printable characters */
    public class C0591 extends p036.C1181.AbstractC1183 {
        public C0591() {
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final boolean m2948(android.view.View view) {
            int top = view.getTop();
            com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
            return top > (bottomSheetBehavior.f2587 + bottomSheetBehavior.m2906()) / 2;
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: ᡋ */
        public int mo2847(android.view.View view, int i, int i2) {
            int iM2906 = com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2906();
            com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
            return p143.C2758.m9805(i, iM2906, bottomSheetBehavior.f2582 ? bottomSheetBehavior.f2587 : bottomSheetBehavior.f2591);
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: Ⲩ */
        public int mo2848(android.view.View view, int i, int i2) {
            return view.getLeft();
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 㭈 */
        public void mo2849(android.view.View view, int i, int i2, int i3, int i4) {
            com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2918(i2);
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 㿊 */
        public void mo2851(android.view.View view, float f, float f2) {
            int i;
            int i2 = 6;
            if (f2 < 0.0f) {
                if (com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2576) {
                    i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2567;
                } else {
                    int top = view.getTop();
                    com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
                    int i3 = bottomSheetBehavior.f2584;
                    if (top > i3) {
                        i = i3;
                    } else {
                        i = bottomSheetBehavior.f2598;
                    }
                }
                i2 = 3;
            } else {
                com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior2 = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
                if (bottomSheetBehavior2.f2582 && bottomSheetBehavior2.m2924(view, f2)) {
                    if ((java.lang.Math.abs(f) >= java.lang.Math.abs(f2) || f2 <= 500.0f) && !m2948(view)) {
                        if (com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2576) {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2567;
                        } else if (java.lang.Math.abs(view.getTop() - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2598) < java.lang.Math.abs(view.getTop() - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2584)) {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2598;
                        } else {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2584;
                        }
                        i2 = 3;
                    } else {
                        i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2587;
                        i2 = 5;
                    }
                } else if (f2 == 0.0f || java.lang.Math.abs(f) > java.lang.Math.abs(f2)) {
                    int top2 = view.getTop();
                    if (!com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2576) {
                        com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior3 = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
                        int i4 = bottomSheetBehavior3.f2584;
                        if (top2 < i4) {
                            if (top2 < java.lang.Math.abs(top2 - bottomSheetBehavior3.f2591)) {
                                i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2598;
                                i2 = 3;
                            } else {
                                i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2584;
                            }
                        } else if (java.lang.Math.abs(top2 - i4) < java.lang.Math.abs(top2 - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591)) {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2584;
                        } else {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591;
                            i2 = 4;
                        }
                    } else if (java.lang.Math.abs(top2 - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2567) < java.lang.Math.abs(top2 - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591)) {
                        i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2567;
                        i2 = 3;
                    } else {
                        i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591;
                        i2 = 4;
                    }
                } else {
                    if (com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2576) {
                        i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591;
                    } else {
                        int top3 = view.getTop();
                        if (java.lang.Math.abs(top3 - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2584) < java.lang.Math.abs(top3 - com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591)) {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2584;
                        } else {
                            i = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2591;
                        }
                    }
                    i2 = 4;
                }
            }
            com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2926(view, i2, i, true);
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 䅮 */
        public void mo2852(int i) {
            if (i == 1 && com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2564) {
                com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2932(1);
            }
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 䆛 */
        public boolean mo2853(android.view.View view, int i) {
            com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
            int i2 = bottomSheetBehavior.f2562;
            if (i2 == 1 || bottomSheetBehavior.f2579) {
                return false;
            }
            if (i2 == 3 && bottomSheetBehavior.f2571 == i) {
                java.lang.ref.WeakReference<android.view.View> weakReference = bottomSheetBehavior.f2589;
                android.view.View view2 = weakReference != null ? weakReference.get() : null;
                if (view2 != null && view2.canScrollVertically(-1)) {
                    return false;
                }
            }
            java.lang.ref.WeakReference<V> weakReference2 = com.google.android.material.bottomsheet.BottomSheetBehavior.this.f2573;
            return weakReference2 != null && weakReference2.get() == view;
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int mo2949(android.view.View view) {
            com.google.android.material.bottomsheet.BottomSheetBehavior bottomSheetBehavior = com.google.android.material.bottomsheet.BottomSheetBehavior.this;
            return bottomSheetBehavior.f2582 ? bottomSheetBehavior.f2587 : bottomSheetBehavior.f2591;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$䊌, reason: contains not printable characters */
    public class C0592 implements p098.InterfaceC2032 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ int f2620;

        public C0592(int i) {
            this.f2620 = i;
        }

        @Override // p098.InterfaceC2032
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo2813(android.view.View view, p098.InterfaceC2032.AbstractC2037 abstractC2037) {
            com.google.android.material.bottomsheet.BottomSheetBehavior.this.m2907(this.f2620);
            return true;
        }
    }

    public BottomSheetBehavior() {
        this.f2583 = 0;
        this.f2576 = true;
        this.f2580 = false;
        this.f2572 = null;
        this.f2588 = 0.5f;
        this.f2578 = -1.0f;
        this.f2564 = true;
        this.f2562 = 4;
        this.f2577 = new java.util.ArrayList<>();
        this.f2601 = new com.google.android.material.bottomsheet.BottomSheetBehavior.C0591();
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: խ */
    public android.os.Parcelable mo711(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
        return new com.google.android.material.bottomsheet.BottomSheetBehavior.C0589(super.mo711(coordinatorLayout, v), (com.google.android.material.bottomsheet.BottomSheetBehavior<?>) this);
    }

    /* JADX INFO: renamed from: ؋, reason: contains not printable characters */
    public final void m2905(int i) {
        android.animation.ValueAnimator valueAnimator;
        if (i == 2) {
            return;
        }
        boolean z = i == 3;
        if (this.f2575 != z) {
            this.f2575 = z;
            if (this.f2599 == null || (valueAnimator = this.f2565) == null) {
                return;
            }
            if (valueAnimator.isRunning()) {
                this.f2565.reverse();
                return;
            }
            float f = z ? 0.0f : 1.0f;
            this.f2565.setFloatValues(1.0f - f, f);
            this.f2565.start();
        }
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public int m2906() {
        return this.f2576 ? this.f2567 : this.f2598;
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public void m2907(int i) {
        if (i == this.f2562) {
            return;
        }
        if (this.f2573 != null) {
            m2936(i);
            return;
        }
        if (i == 4 || i == 3 || i == 6 || (this.f2582 && i == 5)) {
            this.f2562 = i;
        }
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final void m2908(android.content.Context context, android.util.AttributeSet attributeSet, boolean z, android.content.res.ColorStateList colorStateList) {
        if (this.f2574) {
            this.f2600 = p124.C2548.m9154(context, attributeSet, p012.C0869.f3804, f2561).m9200();
            p124.C2544 c2544 = new p124.C2544(this.f2600);
            this.f2599 = c2544;
            c2544.m9126(context);
            if (z && colorStateList != null) {
                this.f2599.m9113(colorStateList);
                return;
            }
            android.util.TypedValue typedValue = new android.util.TypedValue();
            context.getTheme().resolveAttribute(android.R.attr.colorBackground, typedValue, true);
            this.f2599.setTint(typedValue.data);
        }
    }

    /* JADX INFO: renamed from: ވ, reason: contains not printable characters */
    public final void m2909(boolean z) {
        V v;
        if (this.f2573 != null) {
            m2928();
            if (this.f2562 != 4 || (v = this.f2573.get()) == null) {
                return;
            }
            if (z) {
                m2936(this.f2562);
            } else {
                v.requestLayout();
            }
        }
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public void m2910(boolean z) {
        if (this.f2582 != z) {
            this.f2582 = z;
            if (!z && this.f2562 == 5) {
                m2907(4);
            }
            m2930();
        }
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final int m2911() {
        int i;
        if (this.f2581) {
            return java.lang.Math.min(java.lang.Math.max(this.f2590, this.f2587 - ((this.f2593 * 9) / 16)), this.f2597);
        }
        return (this.f2596 || (i = this.f2592) <= 0) ? this.f2603 : java.lang.Math.max(this.f2603, i + this.f2563);
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public void m2912(float f) {
        if (f <= 0.0f || f >= 1.0f) {
            throw new java.lang.IllegalArgumentException("ratio must be a float value between 0 and 1");
        }
        this.f2588 = f;
        if (this.f2573 != null) {
            m2923();
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: ཝ */
    public void mo714(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i) {
        int i2;
        int i3 = 3;
        if (v.getTop() == m2906()) {
            m2932(3);
            return;
        }
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f2589;
        if (weakReference != null && view == weakReference.get() && this.f2585) {
            if (this.f2568 > 0) {
                if (this.f2576) {
                    i2 = this.f2567;
                } else {
                    int top = v.getTop();
                    int i4 = this.f2584;
                    if (top > i4) {
                        i3 = 6;
                        i2 = i4;
                    } else {
                        i2 = this.f2598;
                    }
                }
            } else if (this.f2582 && m2924(v, m2917())) {
                i2 = this.f2587;
                i3 = 5;
            } else if (this.f2568 == 0) {
                int top2 = v.getTop();
                if (!this.f2576) {
                    int i5 = this.f2584;
                    if (top2 < i5) {
                        if (top2 < java.lang.Math.abs(top2 - this.f2591)) {
                            i2 = this.f2598;
                        } else {
                            i2 = this.f2584;
                        }
                    } else if (java.lang.Math.abs(top2 - i5) < java.lang.Math.abs(top2 - this.f2591)) {
                        i2 = this.f2584;
                    } else {
                        i2 = this.f2591;
                        i3 = 4;
                    }
                    i3 = 6;
                } else if (java.lang.Math.abs(top2 - this.f2567) < java.lang.Math.abs(top2 - this.f2591)) {
                    i2 = this.f2567;
                } else {
                    i2 = this.f2591;
                    i3 = 4;
                }
            } else {
                if (this.f2576) {
                    i2 = this.f2591;
                } else {
                    int top3 = v.getTop();
                    if (java.lang.Math.abs(top3 - this.f2584) < java.lang.Math.abs(top3 - this.f2591)) {
                        i2 = this.f2584;
                        i3 = 6;
                    } else {
                        i2 = this.f2591;
                    }
                }
                i3 = 4;
            }
            m2926(v, i3, i2, false);
            this.f2585 = false;
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: ᐂ */
    public void mo715(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.os.Parcelable parcelable) {
        com.google.android.material.bottomsheet.BottomSheetBehavior.C0589 c0589 = (com.google.android.material.bottomsheet.BottomSheetBehavior.C0589) parcelable;
        super.mo715(coordinatorLayout, v, c0589.m5067());
        m2916(c0589);
        int i = c0589.f2616;
        if (i == 1 || i == 2) {
            this.f2562 = 4;
        } else {
            this.f2562 = i;
        }
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public void m2913(int i) {
        this.f2583 = i;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final void m2914(V v, p098.C2044.C2047 c2047, int i) {
        p116.C2415.m8712(v, c2047, null, new com.google.android.material.bottomsheet.BottomSheetBehavior.C0592(i));
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public void m2915(boolean z) {
        this.f2564 = z;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: ᔫ */
    public boolean mo716(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, float f, float f2) {
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f2589;
        return weakReference != null && view == weakReference.get() && (this.f2562 != 3 || super.mo716(coordinatorLayout, v, view, f, f2));
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final void m2916(com.google.android.material.bottomsheet.BottomSheetBehavior.C0589 c0589) {
        int i = this.f2583;
        if (i == 0) {
            return;
        }
        if (i == -1 || (i & 1) == 1) {
            this.f2603 = c0589.f2617;
        }
        if (i == -1 || (i & 2) == 2) {
            this.f2576 = c0589.f2614;
        }
        if (i == -1 || (i & 4) == 4) {
            this.f2582 = c0589.f2615;
        }
        if (i == -1 || (i & 8) == 8) {
            this.f2570 = c0589.f2613;
        }
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final float m2917() {
        android.view.VelocityTracker velocityTracker = this.f2569;
        if (velocityTracker == null) {
            return 0.0f;
        }
        velocityTracker.computeCurrentVelocity(1000, this.f2594);
        return this.f2569.getYVelocity(this.f2571);
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void m2918(int i) {
        float f;
        float fM2906;
        V v = this.f2573.get();
        if (v == null || this.f2577.isEmpty()) {
            return;
        }
        int i2 = this.f2591;
        if (i > i2 || i2 == m2906()) {
            int i3 = this.f2591;
            f = i3 - i;
            fM2906 = this.f2587 - i3;
        } else {
            int i4 = this.f2591;
            f = i4 - i;
            fM2906 = i4 - m2906();
        }
        float f2 = f / fM2906;
        for (int i5 = 0; i5 < this.f2577.size(); i5++) {
            this.f2577.get(i5).m2944(v, f2);
        }
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public final void m2919(android.view.View view) {
        if (android.os.Build.VERSION.SDK_INT < 29 || m2927() || this.f2581) {
            return;
        }
        p101.C2093.m7569(view, new com.google.android.material.bottomsheet.BottomSheetBehavior.C0586());
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public void m2920(int i) {
        if (i < 0) {
            throw new java.lang.IllegalArgumentException("offset must be greater than or equal to 0");
        }
        this.f2598 = i;
    }

    /* JADX INFO: renamed from: ỽ, reason: contains not printable characters */
    public final void m2921(boolean z) {
        java.util.Map<android.view.View, java.lang.Integer> map;
        java.lang.ref.WeakReference<V> weakReference = this.f2573;
        if (weakReference == null) {
            return;
        }
        android.view.ViewParent parent = weakReference.get().getParent();
        if (parent instanceof androidx.coordinatorlayout.widget.CoordinatorLayout) {
            androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout = (androidx.coordinatorlayout.widget.CoordinatorLayout) parent;
            int childCount = coordinatorLayout.getChildCount();
            if (z) {
                if (this.f2566 != null) {
                    return;
                } else {
                    this.f2566 = new java.util.HashMap(childCount);
                }
            }
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = coordinatorLayout.getChildAt(i);
                if (childAt != this.f2573.get()) {
                    if (z) {
                        this.f2566.put(childAt, java.lang.Integer.valueOf(childAt.getImportantForAccessibility()));
                        if (this.f2580) {
                            p116.C2415.m8654(childAt, 4);
                        }
                    } else if (this.f2580 && (map = this.f2566) != null && map.containsKey(childAt)) {
                        p116.C2415.m8654(childAt, this.f2566.get(childAt).intValue());
                    }
                }
            }
            if (z) {
                return;
            }
            this.f2566 = null;
        }
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final void m2922() {
        this.f2571 = -1;
        android.view.VelocityTracker velocityTracker = this.f2569;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f2569 = null;
        }
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m2923() {
        this.f2584 = (int) (this.f2587 * (1.0f - this.f2588));
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public boolean m2924(android.view.View view, float f) {
        if (this.f2570) {
            return true;
        }
        if (view.getTop() < this.f2591) {
            return false;
        }
        return java.lang.Math.abs((((float) view.getTop()) + (f * 0.1f)) - ((float) this.f2591)) / ((float) m2911()) > 0.5f;
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public void m2925(boolean z) {
        this.f2596 = z;
    }

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public void m2926(android.view.View view, int i, int i2, boolean z) {
        p036.C1181 c1181 = this.f2602;
        if (c1181 == null || (!z ? c1181.m5590(view, view.getLeft(), i2) : c1181.m5607(view.getLeft(), i2))) {
            m2932(i);
            return;
        }
        m2932(2);
        m2905(i);
        if (this.f2572 == null) {
            this.f2572 = new com.google.android.material.bottomsheet.BottomSheetBehavior.RunnableC0584(view, i);
        }
        if (this.f2572.f2605) {
            this.f2572.f2606 = i;
            return;
        }
        com.google.android.material.bottomsheet.BottomSheetBehavior<V>.RunnableC0584 runnableC0584 = this.f2572;
        runnableC0584.f2606 = i;
        p116.C2415.m8700(view, runnableC0584);
        this.f2572.f2605 = true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㔋 */
    public boolean mo726(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
        if (!v.isShown()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (this.f2562 == 1 && actionMasked == 0) {
            return true;
        }
        p036.C1181 c1181 = this.f2602;
        if (c1181 != null) {
            c1181.m5582(motionEvent);
        }
        if (actionMasked == 0) {
            m2922();
        }
        if (this.f2569 == null) {
            this.f2569 = android.view.VelocityTracker.obtain();
        }
        this.f2569.addMovement(motionEvent);
        if (this.f2602 != null && actionMasked == 2 && !this.f2595 && java.lang.Math.abs(this.f2586 - motionEvent.getY()) > this.f2602.m5605()) {
            this.f2602.m5593(v, motionEvent.getPointerId(motionEvent.getActionIndex()));
        }
        return !this.f2595;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public boolean m2927() {
        return this.f2596;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m2928() {
        int iM2911 = m2911();
        if (this.f2576) {
            this.f2591 = java.lang.Math.max(this.f2587 - iM2911, this.f2567);
        } else {
            this.f2591 = this.f2587 - iM2911;
        }
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public void m2929(boolean z) {
        if (this.f2576 == z) {
            return;
        }
        this.f2576 = z;
        if (this.f2573 != null) {
            m2928();
        }
        m2932((this.f2576 && this.f2562 == 6) ? 3 : this.f2562);
        m2930();
    }

    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public final void m2930() {
        V v;
        java.lang.ref.WeakReference<V> weakReference = this.f2573;
        if (weakReference == null || (v = weakReference.get()) == null) {
            return;
        }
        p116.C2415.m8659(v, 524288);
        p116.C2415.m8659(v, 262144);
        p116.C2415.m8659(v, 1048576);
        if (this.f2582 && this.f2562 != 5) {
            m2914(v, p098.C2044.C2047.f9759, 5);
        }
        int i = this.f2562;
        if (i == 3) {
            m2914(v, p098.C2044.C2047.f9766, this.f2576 ? 4 : 6);
            return;
        }
        if (i == 4) {
            m2914(v, p098.C2044.C2047.f9776, this.f2576 ? 3 : 6);
        } else {
            if (i != 6) {
                return;
            }
            m2914(v, p098.C2044.C2047.f9766, 4);
            m2914(v, p098.C2044.C2047.f9776, 3);
        }
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public void m2931(boolean z) {
        this.f2570 = z;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㧷 */
    public void mo727(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㫗 */
    public void mo728(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
        super.mo728(c0166);
        this.f2573 = null;
        this.f2602 = null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㭈 */
    public boolean mo730(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
        p036.C1181 c1181;
        if (!v.isShown() || !this.f2564) {
            this.f2595 = true;
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            m2922();
        }
        if (this.f2569 == null) {
            this.f2569 = android.view.VelocityTracker.obtain();
        }
        this.f2569.addMovement(motionEvent);
        if (actionMasked == 0) {
            int x = (int) motionEvent.getX();
            this.f2586 = (int) motionEvent.getY();
            if (this.f2562 != 2) {
                java.lang.ref.WeakReference<android.view.View> weakReference = this.f2589;
                android.view.View view = weakReference != null ? weakReference.get() : null;
                if (view != null && coordinatorLayout.m698(view, x, this.f2586)) {
                    this.f2571 = motionEvent.getPointerId(motionEvent.getActionIndex());
                    this.f2579 = true;
                }
            }
            this.f2595 = this.f2571 == -1 && !coordinatorLayout.m698(v, x, this.f2586);
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f2579 = false;
            this.f2571 = -1;
            if (this.f2595) {
                this.f2595 = false;
                return false;
            }
        }
        if (!this.f2595 && (c1181 = this.f2602) != null && c1181.m5601(motionEvent)) {
            return true;
        }
        java.lang.ref.WeakReference<android.view.View> weakReference2 = this.f2589;
        android.view.View view2 = weakReference2 != null ? weakReference2.get() : null;
        return (actionMasked != 2 || view2 == null || this.f2595 || this.f2562 == 1 || coordinatorLayout.m698(view2, (int) motionEvent.getX(), (int) motionEvent.getY()) || this.f2602 == null || java.lang.Math.abs(((float) this.f2586) - motionEvent.getY()) <= ((float) this.f2602.m5605())) ? false : true;
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public void m2932(int i) {
        V v;
        if (this.f2562 == i) {
            return;
        }
        this.f2562 = i;
        java.lang.ref.WeakReference<V> weakReference = this.f2573;
        if (weakReference == null || (v = weakReference.get()) == null) {
            return;
        }
        if (i == 3) {
            m2921(true);
        } else if (i == 6 || i == 5 || i == 4) {
            m2921(false);
        }
        m2905(i);
        for (int i2 = 0; i2 < this.f2577.size(); i2++) {
            this.f2577.get(i2).m2943(v, i);
        }
        m2930();
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public android.view.View m2933(android.view.View view) {
        if (p116.C2415.m8722(view)) {
            return view;
        }
        if (!(view instanceof android.view.ViewGroup)) {
            return null;
        }
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View viewM2933 = m2933(viewGroup.getChildAt(i));
            if (viewM2933 != null) {
                return viewM2933;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public void m2934(int i) {
        m2937(i, false);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
        p124.C2544 c2544;
        if (p116.C2415.m8682(coordinatorLayout) && !p116.C2415.m8682(v)) {
            v.setFitsSystemWindows(true);
        }
        if (this.f2573 == null) {
            this.f2590 = coordinatorLayout.getResources().getDimensionPixelSize(p012.C0875.f4180);
            m2919(v);
            this.f2573 = new java.lang.ref.WeakReference<>(v);
            if (this.f2574 && (c2544 = this.f2599) != null) {
                p116.C2415.m8717(v, c2544);
            }
            p124.C2544 c2545 = this.f2599;
            if (c2545 != null) {
                float fM8703 = this.f2578;
                if (fM8703 == -1.0f) {
                    fM8703 = p116.C2415.m8703(v);
                }
                c2545.m9096(fM8703);
                boolean z = this.f2562 == 3;
                this.f2575 = z;
                this.f2599.m9125(z ? 0.0f : 1.0f);
            }
            m2930();
            if (p116.C2415.m8689(v) == 0) {
                p116.C2415.m8654(v, 1);
            }
        }
        if (this.f2602 == null) {
            this.f2602 = p036.C1181.m5581(coordinatorLayout, this.f2601);
        }
        int top = v.getTop();
        coordinatorLayout.m692(v, i);
        this.f2593 = coordinatorLayout.getWidth();
        this.f2587 = coordinatorLayout.getHeight();
        int height = v.getHeight();
        this.f2597 = height;
        this.f2567 = java.lang.Math.max(0, this.f2587 - height);
        m2923();
        m2928();
        int i2 = this.f2562;
        if (i2 == 3) {
            p116.C2415.m8649(v, m2906());
        } else if (i2 == 6) {
            p116.C2415.m8649(v, this.f2584);
        } else if (this.f2582 && i2 == 5) {
            p116.C2415.m8649(v, this.f2587);
        } else if (i2 == 4) {
            p116.C2415.m8649(v, this.f2591);
        } else if (i2 == 1 || i2 == 2) {
            p116.C2415.m8649(v, top - v.getTop());
        }
        this.f2589 = new java.lang.ref.WeakReference<>(m2933(v));
        return true;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final void m2935() {
        android.animation.ValueAnimator valueAnimatorOfFloat = android.animation.ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f2565 = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(500L);
        this.f2565.addUpdateListener(new com.google.android.material.bottomsheet.BottomSheetBehavior.C0585());
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public final void m2936(int i) {
        V v = this.f2573.get();
        if (v == null) {
            return;
        }
        android.view.ViewParent parent = v.getParent();
        if (parent != null && parent.isLayoutRequested() && p116.C2415.m8685(v)) {
            v.post(new com.google.android.material.bottomsheet.BottomSheetBehavior.RunnableC0588(v, i));
        } else {
            m2939(v, i);
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䅗 */
    public void mo734(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int[] iArr, int i3) {
        if (i3 == 1) {
            return;
        }
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f2589;
        if (view != (weakReference != null ? weakReference.get() : null)) {
            return;
        }
        int top = v.getTop();
        int i4 = top - i2;
        if (i2 > 0) {
            if (i4 < m2906()) {
                int iM2906 = top - m2906();
                iArr[1] = iM2906;
                p116.C2415.m8649(v, -iM2906);
                m2932(3);
            } else {
                if (!this.f2564) {
                    return;
                }
                iArr[1] = i2;
                p116.C2415.m8649(v, -i2);
                m2932(1);
            }
        } else if (i2 < 0 && !view.canScrollVertically(-1)) {
            int i5 = this.f2591;
            if (i4 > i5 && !this.f2582) {
                int i6 = top - i5;
                iArr[1] = i6;
                p116.C2415.m8649(v, -i6);
                m2932(4);
            } else {
                if (!this.f2564) {
                    return;
                }
                iArr[1] = i2;
                p116.C2415.m8649(v, -i2);
                m2932(1);
            }
        }
        m2918(v.getTop());
        this.f2568 = i2;
        this.f2585 = true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䅮 */
    public void mo735() {
        super.mo735();
        this.f2573 = null;
        this.f2602 = null;
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public final void m2937(int i, boolean z) {
        if (i == -1) {
            if (this.f2581) {
                return;
            } else {
                this.f2581 = true;
            }
        } else {
            if (!this.f2581 && this.f2603 == i) {
                return;
            }
            this.f2581 = false;
            this.f2603 = java.lang.Math.max(0, i);
        }
        m2909(z);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final void m2938(android.content.Context context, android.util.AttributeSet attributeSet, boolean z) {
        m2908(context, attributeSet, z, null);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䇄 */
    public boolean mo737(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, android.view.View view2, int i, int i2) {
        this.f2568 = 0;
        this.f2585 = false;
        return (i & 2) != 0;
    }

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public void m2939(android.view.View view, int i) {
        int iM2906;
        int i2;
        if (i == 4) {
            iM2906 = this.f2591;
        } else if (i == 6) {
            iM2906 = this.f2584;
            if (this.f2576 && iM2906 <= (i2 = this.f2567)) {
                i = 3;
                iM2906 = i2;
            }
        } else if (i == 3) {
            iM2906 = m2906();
        } else {
            if (!this.f2582 || i != 5) {
                throw new java.lang.IllegalArgumentException("Illegal state argument: " + i);
            }
            iM2906 = this.f2587;
        }
        m2926(view, i, iM2906, false);
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$㫗, reason: contains not printable characters */
    public static class C0589 extends p025.AbstractC1050 {
        public static final android.os.Parcelable.Creator<com.google.android.material.bottomsheet.BottomSheetBehavior.C0589> CREATOR = new com.google.android.material.bottomsheet.BottomSheetBehavior.C0589.C0590();

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public boolean f2613;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f2614;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f2615;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f2616;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f2617;

        /* JADX INFO: renamed from: com.google.android.material.bottomsheet.BottomSheetBehavior$㫗$Ⲩ, reason: contains not printable characters */
        public static class C0590 implements android.os.Parcelable.ClassLoaderCreator<com.google.android.material.bottomsheet.BottomSheetBehavior.C0589> {
            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.bottomsheet.BottomSheetBehavior.C0589 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                return new com.google.android.material.bottomsheet.BottomSheetBehavior.C0589(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.bottomsheet.BottomSheetBehavior.C0589[] newArray(int i) {
                return new com.google.android.material.bottomsheet.BottomSheetBehavior.C0589[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.bottomsheet.BottomSheetBehavior.C0589 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.material.bottomsheet.BottomSheetBehavior.C0589(parcel, (java.lang.ClassLoader) null);
            }
        }

        public C0589(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f2616 = parcel.readInt();
            this.f2617 = parcel.readInt();
            this.f2614 = parcel.readInt() == 1;
            this.f2615 = parcel.readInt() == 1;
            this.f2613 = parcel.readInt() == 1;
        }

        @Override // p025.AbstractC1050, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.f2616);
            parcel.writeInt(this.f2617);
            parcel.writeInt(this.f2614 ? 1 : 0);
            parcel.writeInt(this.f2615 ? 1 : 0);
            parcel.writeInt(this.f2613 ? 1 : 0);
        }

        public C0589(android.os.Parcelable parcelable, com.google.android.material.bottomsheet.BottomSheetBehavior<?> bottomSheetBehavior) {
            super(parcelable);
            this.f2616 = bottomSheetBehavior.f2562;
            this.f2617 = bottomSheetBehavior.f2603;
            this.f2614 = bottomSheetBehavior.f2576;
            this.f2615 = bottomSheetBehavior.f2582;
            this.f2613 = bottomSheetBehavior.f2570;
        }
    }

    public BottomSheetBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        int i;
        super(context, attributeSet);
        this.f2583 = 0;
        this.f2576 = true;
        this.f2580 = false;
        this.f2572 = null;
        this.f2588 = 0.5f;
        this.f2578 = -1.0f;
        this.f2564 = true;
        this.f2562 = 4;
        this.f2577 = new java.util.ArrayList<>();
        this.f2601 = new com.google.android.material.bottomsheet.BottomSheetBehavior.C0591();
        this.f2563 = context.getResources().getDimensionPixelSize(p012.C0875.f4176);
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f3929);
        this.f2574 = typedArrayObtainStyledAttributes.hasValue(p012.C0874.f3975);
        int i2 = p012.C0874.f3863;
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(i2);
        if (zHasValue) {
            m2908(context, attributeSet, zHasValue, p058.C1345.m6177(context, typedArrayObtainStyledAttributes, i2));
        } else {
            m2938(context, attributeSet, zHasValue);
        }
        m2935();
        this.f2578 = typedArrayObtainStyledAttributes.getDimension(p012.C0874.f3875, -1.0f);
        int i3 = p012.C0874.f4108;
        android.util.TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(i3);
        if (typedValuePeekValue != null && (i = typedValuePeekValue.data) == -1) {
            m2934(i);
        } else {
            m2934(typedArrayObtainStyledAttributes.getDimensionPixelSize(i3, -1));
        }
        m2910(typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f4142, false));
        m2925(typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f4091, false));
        m2929(typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f3911, true));
        m2931(typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f3950, false));
        m2915(typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f4161, true));
        m2913(typedArrayObtainStyledAttributes.getInt(p012.C0874.f4058, 0));
        m2912(typedArrayObtainStyledAttributes.getFloat(p012.C0874.f4047, 0.5f));
        int i4 = p012.C0874.f4137;
        android.util.TypedValue typedValuePeekValue2 = typedArrayObtainStyledAttributes.peekValue(i4);
        if (typedValuePeekValue2 != null && typedValuePeekValue2.type == 16) {
            m2920(typedValuePeekValue2.data);
        } else {
            m2920(typedArrayObtainStyledAttributes.getDimensionPixelOffset(i4, 0));
        }
        typedArrayObtainStyledAttributes.recycle();
        this.f2594 = android.view.ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
    }
}
