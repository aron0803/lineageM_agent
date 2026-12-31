package com.google.android.material.transformation;

/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public abstract class FabTransformationBehavior extends com.google.android.material.transformation.ExpandableTransformationBehavior {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public float f3121;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Rect f3122;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int[] f3123;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float f3124;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.RectF f3125;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.RectF f3126;

    /* JADX INFO: renamed from: com.google.android.material.transformation.FabTransformationBehavior$ᡋ, reason: contains not printable characters */
    public class C0719 implements android.animation.ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f3128;

        public C0719(android.view.View view) {
            this.f3128 = view;
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            this.f3128.invalidate();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.transformation.FabTransformationBehavior$ⰼ, reason: contains not printable characters */
    public class C0720 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.drawable.Drawable f3129;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p064.InterfaceC1480 f3131;

        public C0720(p064.InterfaceC1480 interfaceC1480, android.graphics.drawable.Drawable drawable) {
            this.f3131 = interfaceC1480;
            this.f3129 = drawable;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f3131.setCircularRevealOverlayDrawable(null);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            this.f3131.setCircularRevealOverlayDrawable(this.f3129);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.transformation.FabTransformationBehavior$Ⲩ, reason: contains not printable characters */
    public class C0721 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f3132;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f3133;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ boolean f3134;

        public C0721(boolean z, android.view.View view, android.view.View view2) {
            this.f3134 = z;
            this.f3132 = view;
            this.f3133 = view2;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            if (this.f3134) {
                return;
            }
            this.f3132.setVisibility(4);
            this.f3133.setAlpha(1.0f);
            this.f3133.setVisibility(0);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            if (this.f3134) {
                this.f3132.setVisibility(0);
                this.f3133.setAlpha(0.0f);
                this.f3133.setVisibility(4);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.transformation.FabTransformationBehavior$㷘, reason: contains not printable characters */
    public class C0722 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p064.InterfaceC1480 f3137;

        public C0722(p064.InterfaceC1480 interfaceC1480) {
            this.f3137 = interfaceC1480;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            p064.InterfaceC1480.C1485 revealInfo = this.f3137.getRevealInfo();
            revealInfo.f7908 = Float.MAX_VALUE;
            this.f3137.setRevealInfo(revealInfo);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.transformation.FabTransformationBehavior$䊌, reason: contains not printable characters */
    public static class C0723 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p018.C0995 f3138;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p018.C0986 f3139;
    }

    public FabTransformationBehavior() {
        this.f3122 = new android.graphics.Rect();
        this.f3125 = new android.graphics.RectF();
        this.f3126 = new android.graphics.RectF();
        this.f3123 = new int[2];
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final void m3560(android.view.View view, android.view.View view2, boolean z, boolean z2, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2) {
        android.view.ViewGroup viewGroupM3565;
        android.animation.ObjectAnimator objectAnimatorOfFloat;
        if (view2 instanceof android.view.ViewGroup) {
            if (((view2 instanceof p064.InterfaceC1480) && p064.C1477.f7901 == 0) || (viewGroupM3565 = m3565(view2)) == null) {
                return;
            }
            if (z) {
                if (!z2) {
                    p018.C0994.f4555.set(viewGroupM3565, java.lang.Float.valueOf(0.0f));
                }
                objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(viewGroupM3565, p018.C0994.f4555, 1.0f);
            } else {
                objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(viewGroupM3565, p018.C0994.f4555, 0.0f);
            }
            c0723.f3139.m4898("contentFade").m4903(objectAnimatorOfFloat);
            list.add(objectAnimatorOfFloat);
        }
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final float m3561(android.view.View view, android.view.View view2, p018.C0995 c0995) {
        float fCenterX;
        float fCenterX2;
        float f;
        android.graphics.RectF rectF = this.f3125;
        android.graphics.RectF rectF2 = this.f3126;
        m3576(view, rectF);
        m3578(view2, rectF2);
        int i = c0995.f4558 & 7;
        if (i == 1) {
            fCenterX = rectF2.centerX();
            fCenterX2 = rectF.centerX();
        } else {
            if (i != 3) {
                if (i != 5) {
                    f = 0.0f;
                } else {
                    fCenterX = rectF2.right;
                    fCenterX2 = rectF.right;
                }
                return f + c0995.f4556;
            }
            fCenterX = rectF2.left;
            fCenterX2 = rectF.left;
        }
        f = fCenterX - fCenterX2;
        return f + c0995.f4556;
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public abstract com.google.android.material.transformation.FabTransformationBehavior.C0723 mo3562(android.content.Context context, boolean z);

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final float m3563(android.view.View view, android.view.View view2, p018.C0995 c0995) {
        android.graphics.RectF rectF = this.f3125;
        android.graphics.RectF rectF2 = this.f3126;
        m3576(view, rectF);
        m3578(view2, rectF2);
        rectF2.offset(-m3561(view, view2, c0995), 0.0f);
        return rectF.centerX() - rectF2.left;
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public final int m3564(android.view.View view) {
        android.content.res.ColorStateList colorStateListM8651 = p116.C2415.m8651(view);
        if (colorStateListM8651 != null) {
            return colorStateListM8651.getColorForState(view.getDrawableState(), colorStateListM8651.getDefaultColor());
        }
        return 0;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final android.view.ViewGroup m3565(android.view.View view) {
        android.view.View viewFindViewById = view.findViewById(p012.C0871.f3831);
        if (viewFindViewById != null) {
            return m3579(viewFindViewById);
        }
        return ((view instanceof p023.C1032) || (view instanceof p023.C1033)) ? m3579(((android.view.ViewGroup) view).getChildAt(0)) : m3579(view);
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final void m3566(android.view.View view, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, p018.C0987 c0987, p018.C0987 c0988, float f, float f2, float f3, float f4, android.graphics.RectF rectF) {
        float fM3570 = m3570(c0723, c0987, f, f3);
        float fM3571 = m3570(c0723, c0988, f2, f4);
        android.graphics.Rect rect = this.f3122;
        view.getWindowVisibleDisplayFrame(rect);
        android.graphics.RectF rectF2 = this.f3125;
        rectF2.set(rect);
        android.graphics.RectF rectF3 = this.f3126;
        m3578(view, rectF3);
        rectF3.offset(fM3570, fM3571);
        rectF3.intersect(rectF2);
        rectF.set(rectF3);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final void m3567(android.view.View view, android.view.View view2, boolean z, boolean z2, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2) {
        android.animation.ObjectAnimator objectAnimatorOfInt;
        if ((view2 instanceof p064.InterfaceC1480) && (view instanceof android.widget.ImageView)) {
            p064.InterfaceC1480 interfaceC1480 = (p064.InterfaceC1480) view2;
            android.graphics.drawable.Drawable drawable = ((android.widget.ImageView) view).getDrawable();
            if (drawable == null) {
                return;
            }
            drawable.mutate();
            if (z) {
                if (!z2) {
                    drawable.setAlpha(255);
                }
                objectAnimatorOfInt = android.animation.ObjectAnimator.ofInt(drawable, p018.C0996.f4559, 0);
            } else {
                objectAnimatorOfInt = android.animation.ObjectAnimator.ofInt(drawable, p018.C0996.f4559, 255);
            }
            objectAnimatorOfInt.addUpdateListener(new com.google.android.material.transformation.FabTransformationBehavior.C0719(view2));
            c0723.f3139.m4898("iconFade").m4903(objectAnimatorOfInt);
            list.add(objectAnimatorOfInt);
            list2.add(new com.google.android.material.transformation.FabTransformationBehavior.C0720(interfaceC1480, drawable));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final void m3568(android.view.View view, android.view.View view2, boolean z, boolean z2, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, float f, float f2, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2) {
        android.animation.Animator animatorM6485;
        if (view2 instanceof p064.InterfaceC1480) {
            p064.InterfaceC1480 interfaceC1480 = (p064.InterfaceC1480) view2;
            float fM3563 = m3563(view, view2, c0723.f3138);
            float fM3581 = m3581(view, view2, c0723.f3138);
            ((com.google.android.material.floatingactionbutton.FloatingActionButton) view).m3314(this.f3122);
            float fWidth = this.f3122.width() / 2.0f;
            p018.C0987 c0987M4898 = c0723.f3139.m4898("expansion");
            if (z) {
                if (!z2) {
                    interfaceC1480.setRevealInfo(new p064.InterfaceC1480.C1485(fM3563, fM3581, fWidth));
                }
                if (z2) {
                    fWidth = interfaceC1480.getRevealInfo().f7908;
                }
                animatorM6485 = p064.C1478.m6485(interfaceC1480, fM3563, fM3581, p117.C2516.m9042(fM3563, fM3581, 0.0f, 0.0f, f, f2));
                animatorM6485.addListener(new com.google.android.material.transformation.FabTransformationBehavior.C0722(interfaceC1480));
                m3577(view2, c0987M4898.m4902(), (int) fM3563, (int) fM3581, fWidth, list);
            } else {
                float f3 = interfaceC1480.getRevealInfo().f7908;
                android.animation.Animator animatorM6486 = p064.C1478.m6485(interfaceC1480, fM3563, fM3581, fWidth);
                int i = (int) fM3563;
                int i2 = (int) fM3581;
                m3577(view2, c0987M4898.m4902(), i, i2, f3, list);
                m3571(view2, c0987M4898.m4902(), c0987M4898.m4905(), c0723.f3139.m4896(), i, i2, fWidth, list);
                animatorM6485 = animatorM6486;
            }
            c0987M4898.m4903(animatorM6485);
            list.add(animatorM6485);
            list2.add(p064.C1478.m6484(interfaceC1480));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final void m3569(android.view.View view, android.view.View view2, boolean z, boolean z2, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2) {
        android.animation.ObjectAnimator objectAnimatorOfInt;
        if (view2 instanceof p064.InterfaceC1480) {
            p064.InterfaceC1480 interfaceC1480 = (p064.InterfaceC1480) view2;
            int iM3564 = m3564(view);
            int i = 16777215 & iM3564;
            if (z) {
                if (!z2) {
                    interfaceC1480.setCircularRevealScrimColor(iM3564);
                }
                objectAnimatorOfInt = android.animation.ObjectAnimator.ofInt(interfaceC1480, p064.InterfaceC1480.C1484.f7906, i);
            } else {
                objectAnimatorOfInt = android.animation.ObjectAnimator.ofInt(interfaceC1480, p064.InterfaceC1480.C1484.f7906, iM3564);
            }
            objectAnimatorOfInt.setEvaluator(p018.C0989.m4908());
            c0723.f3139.m4898("color").m4903(objectAnimatorOfInt);
            list.add(objectAnimatorOfInt);
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final float m3570(com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, p018.C0987 c0987, float f, float f2) {
        long jM4902 = c0987.m4902();
        long jM4905 = c0987.m4905();
        p018.C0987 c0987M4898 = c0723.f3139.m4898("expansion");
        return p018.C0991.m4912(f, f2, c0987.m4906().getInterpolation((((c0987M4898.m4902() + c0987M4898.m4905()) + 17) - jM4902) / jM4905));
    }

    @Override // com.google.android.material.transformation.ExpandableTransformationBehavior
    /* JADX INFO: renamed from: ᯤ */
    public android.animation.AnimatorSet mo3559(android.view.View view, android.view.View view2, boolean z, boolean z2) {
        com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723Mo3562 = mo3562(view2.getContext(), z);
        if (z) {
            this.f3124 = view.getTranslationX();
            this.f3121 = view.getTranslationY();
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        m3572(view, view2, z, z2, c0723Mo3562, arrayList, arrayList2);
        android.graphics.RectF rectF = this.f3125;
        m3574(view, view2, z, z2, c0723Mo3562, arrayList, arrayList2, rectF);
        float fWidth = rectF.width();
        float fHeight = rectF.height();
        m3575(view, view2, z, c0723Mo3562, arrayList);
        m3567(view, view2, z, z2, c0723Mo3562, arrayList, arrayList2);
        m3568(view, view2, z, z2, c0723Mo3562, fWidth, fHeight, arrayList, arrayList2);
        m3569(view, view2, z, z2, c0723Mo3562, arrayList, arrayList2);
        m3560(view, view2, z, z2, c0723Mo3562, arrayList, arrayList2);
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        p018.C0988.m4907(animatorSet, arrayList);
        animatorSet.addListener(new com.google.android.material.transformation.FabTransformationBehavior.C0721(z, view2, view));
        int size = arrayList2.size();
        for (int i = 0; i < size; i++) {
            animatorSet.addListener(arrayList2.get(i));
        }
        return animatorSet;
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final void m3571(android.view.View view, long j, long j2, long j3, int i, int i2, float f, java.util.List<android.animation.Animator> list) {
        long j4 = j + j2;
        if (j4 < j3) {
            android.animation.Animator animatorCreateCircularReveal = android.view.ViewAnimationUtils.createCircularReveal(view, i, i2, f, f);
            animatorCreateCircularReveal.setStartDelay(j4);
            animatorCreateCircularReveal.setDuration(j3 - j4);
            list.add(animatorCreateCircularReveal);
        }
    }

    @android.annotation.TargetApi(21)
    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final void m3572(android.view.View view, android.view.View view2, boolean z, boolean z2, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2) {
        android.animation.ObjectAnimator objectAnimatorOfFloat;
        float fM8703 = p116.C2415.m8703(view2) - p116.C2415.m8703(view);
        if (z) {
            if (!z2) {
                view2.setTranslationZ(-fM8703);
            }
            objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view2, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.TRANSLATION_Z, 0.0f);
        } else {
            objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view2, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.TRANSLATION_Z, -fM8703);
        }
        c0723.f3139.m4898("elevation").m4903(objectAnimatorOfFloat);
        list.add(objectAnimatorOfFloat);
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final android.util.Pair<p018.C0987, p018.C0987> m3573(float f, float f2, boolean z, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723) {
        p018.C0987 c0987M4898;
        p018.C0987 c0987M4899;
        if (f == 0.0f || f2 == 0.0f) {
            c0987M4898 = c0723.f3139.m4898("translationXLinear");
            c0987M4899 = c0723.f3139.m4898("translationYLinear");
        } else if ((!z || f2 >= 0.0f) && (z || f2 <= 0.0f)) {
            c0987M4898 = c0723.f3139.m4898("translationXCurveDownwards");
            c0987M4899 = c0723.f3139.m4898("translationYCurveDownwards");
        } else {
            c0987M4898 = c0723.f3139.m4898("translationXCurveUpwards");
            c0987M4899 = c0723.f3139.m4898("translationYCurveUpwards");
        }
        return new android.util.Pair<>(c0987M4898, c0987M4899);
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public final void m3574(android.view.View view, android.view.View view2, boolean z, boolean z2, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2, android.graphics.RectF rectF) {
        p018.C0987 c0987;
        p018.C0987 c0988;
        android.animation.ObjectAnimator objectAnimatorOfFloat;
        android.animation.ObjectAnimator objectAnimatorOfFloat2;
        float fM3561 = m3561(view, view2, c0723.f3138);
        float fM3580 = m3580(view, view2, c0723.f3138);
        android.util.Pair<p018.C0987, p018.C0987> pairM3573 = m3573(fM3561, fM3580, z, c0723);
        p018.C0987 c0989 = (p018.C0987) pairM3573.first;
        p018.C0987 c09810 = (p018.C0987) pairM3573.second;
        if (z) {
            if (!z2) {
                view2.setTranslationX(-fM3561);
                view2.setTranslationY(-fM3580);
            }
            objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view2, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.TRANSLATION_X, 0.0f);
            objectAnimatorOfFloat2 = android.animation.ObjectAnimator.ofFloat(view2, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.TRANSLATION_Y, 0.0f);
            c0987 = c09810;
            c0988 = c0989;
            m3566(view2, c0723, c0988, c0987, -fM3561, -fM3580, 0.0f, 0.0f, rectF);
        } else {
            c0987 = c09810;
            c0988 = c0989;
            objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view2, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.TRANSLATION_X, -fM3561);
            objectAnimatorOfFloat2 = android.animation.ObjectAnimator.ofFloat(view2, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.TRANSLATION_Y, -fM3580);
        }
        c0988.m4903(objectAnimatorOfFloat);
        c0987.m4903(objectAnimatorOfFloat2);
        list.add(objectAnimatorOfFloat);
        list.add(objectAnimatorOfFloat2);
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final void m3575(android.view.View view, android.view.View view2, boolean z, com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723, java.util.List<android.animation.Animator> list) {
        float fM3561 = m3561(view, view2, c0723.f3138);
        float fM3580 = m3580(view, view2, c0723.f3138);
        android.util.Pair<p018.C0987, p018.C0987> pairM3573 = m3573(fM3561, fM3580, z, c0723);
        p018.C0987 c0987 = (p018.C0987) pairM3573.first;
        p018.C0987 c0988 = (p018.C0987) pairM3573.second;
        android.util.Property property = android.view.View.TRANSLATION_X;
        if (!z) {
            fM3561 = this.f3124;
        }
        android.animation.ObjectAnimator objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view, (android.util.Property<android.view.View, java.lang.Float>) property, fM3561);
        android.util.Property property2 = android.view.View.TRANSLATION_Y;
        if (!z) {
            fM3580 = this.f3121;
        }
        android.animation.ObjectAnimator objectAnimatorOfFloat2 = android.animation.ObjectAnimator.ofFloat(view, (android.util.Property<android.view.View, java.lang.Float>) property2, fM3580);
        c0987.m4903(objectAnimatorOfFloat);
        c0988.m4903(objectAnimatorOfFloat2);
        list.add(objectAnimatorOfFloat);
        list.add(objectAnimatorOfFloat2);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m3576(android.view.View view, android.graphics.RectF rectF) {
        m3578(view, rectF);
        rectF.offset(this.f3124, this.f3121);
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final void m3577(android.view.View view, long j, int i, int i2, float f, java.util.List<android.animation.Animator> list) {
        if (j > 0) {
            android.animation.Animator animatorCreateCircularReveal = android.view.ViewAnimationUtils.createCircularReveal(view, i, i2, f, f);
            animatorCreateCircularReveal.setStartDelay(0L);
            animatorCreateCircularReveal.setDuration(j);
            list.add(animatorCreateCircularReveal);
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㫗 */
    public void mo728(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
        if (c0166.f800 == 0) {
            c0166.f800 = 80;
        }
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final void m3578(android.view.View view, android.graphics.RectF rectF) {
        rectF.set(0.0f, 0.0f, view.getWidth(), view.getHeight());
        int[] iArr = this.f3123;
        view.getLocationInWindow(iArr);
        rectF.offsetTo(iArr[0], iArr[1]);
        rectF.offset((int) (-view.getTranslationX()), (int) (-view.getTranslationY()));
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public final android.view.ViewGroup m3579(android.view.View view) {
        if (view instanceof android.view.ViewGroup) {
            return (android.view.ViewGroup) view;
        }
        return null;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final float m3580(android.view.View view, android.view.View view2, p018.C0995 c0995) {
        float fCenterY;
        float fCenterY2;
        float f;
        android.graphics.RectF rectF = this.f3125;
        android.graphics.RectF rectF2 = this.f3126;
        m3576(view, rectF);
        m3578(view2, rectF2);
        int i = c0995.f4558 & 112;
        if (i == 16) {
            fCenterY = rectF2.centerY();
            fCenterY2 = rectF.centerY();
        } else {
            if (i != 48) {
                if (i != 80) {
                    f = 0.0f;
                } else {
                    fCenterY = rectF2.bottom;
                    fCenterY2 = rectF.bottom;
                }
                return f + c0995.f4557;
            }
            fCenterY = rectF2.top;
            fCenterY2 = rectF.top;
        }
        f = fCenterY - fCenterY2;
        return f + c0995.f4557;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final float m3581(android.view.View view, android.view.View view2, p018.C0995 c0995) {
        android.graphics.RectF rectF = this.f3125;
        android.graphics.RectF rectF2 = this.f3126;
        m3576(view, rectF);
        m3578(view2, rectF2);
        rectF2.offset(0.0f, -m3580(view, view2, c0995));
        return rectF.centerY() - rectF2.top;
    }

    @Override // com.google.android.material.transformation.ExpandableBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䊌 */
    public boolean mo738(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
        if (view.getVisibility() == 8) {
            throw new java.lang.IllegalStateException("This behavior cannot be attached to a GONE view. Set the view to INVISIBLE instead.");
        }
        if (!(view2 instanceof com.google.android.material.floatingactionbutton.FloatingActionButton)) {
            return false;
        }
        int expandedComponentIdHint = ((com.google.android.material.floatingactionbutton.FloatingActionButton) view2).getExpandedComponentIdHint();
        return expandedComponentIdHint == 0 || expandedComponentIdHint == view.getId();
    }

    public FabTransformationBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3122 = new android.graphics.Rect();
        this.f3125 = new android.graphics.RectF();
        this.f3126 = new android.graphics.RectF();
        this.f3123 = new int[2];
    }
}
