package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0291 {

    /* JADX INFO: renamed from: androidx.fragment.app.ⱍ$ᡋ, reason: contains not printable characters */
    public class AnimationAnimationListenerC0292 implements android.view.animation.Animation.AnimationListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1269;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0298.InterfaceC0304 f1270;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f1271;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p129.C2571 f1272;

        /* JADX INFO: renamed from: androidx.fragment.app.ⱍ$ᡋ$Ⲩ, reason: contains not printable characters */
        public class RunnableC0293 implements java.lang.Runnable {
            public RunnableC0293() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (androidx.fragment.app.C0291.AnimationAnimationListenerC0292.this.f1269.m1082() != null) {
                    androidx.fragment.app.C0291.AnimationAnimationListenerC0292.this.f1269.m998(null);
                    androidx.fragment.app.C0291.AnimationAnimationListenerC0292 animationAnimationListenerC0292 = androidx.fragment.app.C0291.AnimationAnimationListenerC0292.this;
                    animationAnimationListenerC0292.f1270.mo1308(animationAnimationListenerC0292.f1269, animationAnimationListenerC0292.f1272);
                }
            }
        }

        public AnimationAnimationListenerC0292(android.view.ViewGroup viewGroup, androidx.fragment.app.Fragment fragment, androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304, p129.C2571 c2571) {
            this.f1271 = viewGroup;
            this.f1269 = fragment;
            this.f1270 = interfaceC0304;
            this.f1272 = c2571;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(android.view.animation.Animation animation) {
            this.f1271.post(new androidx.fragment.app.C0291.AnimationAnimationListenerC0292.RunnableC0293());
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(android.view.animation.Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(android.view.animation.Animation animation) {
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⱍ$ⰼ, reason: contains not printable characters */
    public class C0294 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1274;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1275;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f1276;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0298.InterfaceC0304 f1277;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ p129.C2571 f1278;

        public C0294(android.view.ViewGroup viewGroup, android.view.View view, androidx.fragment.app.Fragment fragment, androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304, p129.C2571 c2571) {
            this.f1276 = viewGroup;
            this.f1274 = view;
            this.f1275 = fragment;
            this.f1277 = interfaceC0304;
            this.f1278 = c2571;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1276.endViewTransition(this.f1274);
            android.animation.Animator animatorM1003 = this.f1275.m1003();
            this.f1275.m1080(null);
            if (animatorM1003 == null || this.f1276.indexOfChild(this.f1274) >= 0) {
                return;
            }
            this.f1277.mo1308(this.f1275, this.f1278);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⱍ$Ⲩ, reason: contains not printable characters */
    public class C0295 implements p129.C2571.InterfaceC2572 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1279;

        public C0295(androidx.fragment.app.Fragment fragment) {
            this.f1279 = fragment;
        }

        @Override // p129.C2571.InterfaceC2572
        public void onCancel() {
            if (this.f1279.m1082() != null) {
                android.view.View viewM1082 = this.f1279.m1082();
                this.f1279.m998(null);
                viewM1082.clearAnimation();
            }
            this.f1279.m1080(null);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m1347(androidx.fragment.app.Fragment fragment, boolean z, boolean z2) {
        if (z2) {
            return z ? fragment.m1063() : fragment.m1047();
        }
        return z ? fragment.m981() : fragment.m1060();
    }

    /* JADX WARN: Code duplicated, block: B:34:0x006f A[Catch: RuntimeException -> 0x0075, TRY_LEAVE, TryCatch #0 {RuntimeException -> 0x0075, blocks: (B:32:0x0069, B:34:0x006f), top: B:45:0x0069 }] */
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static androidx.fragment.app.C0291.C0296 m1348(android.content.Context context, androidx.fragment.app.Fragment fragment, boolean z, boolean z2) {
        android.animation.Animator animatorLoadAnimator;
        int iM1072 = fragment.m1072();
        int iM1347 = m1347(fragment, z, z2);
        fragment.m1040(0, 0, 0, 0);
        android.view.ViewGroup viewGroup = fragment.f981;
        if (viewGroup != null) {
            int i = p014.C0879.f4238;
            if (viewGroup.getTag(i) != null) {
                fragment.f981.setTag(i, null);
            }
        }
        android.view.ViewGroup viewGroup2 = fragment.f981;
        if (viewGroup2 != null && viewGroup2.getLayoutTransition() != null) {
            return null;
        }
        android.view.animation.Animation animationM1013 = fragment.m1013(iM1072, z, iM1347);
        if (animationM1013 != null) {
            return new androidx.fragment.app.C0291.C0296(animationM1013);
        }
        android.animation.Animator animatorM1085 = fragment.m1085(iM1072, z, iM1347);
        if (animatorM1085 != null) {
            return new androidx.fragment.app.C0291.C0296(animatorM1085);
        }
        if (iM1347 == 0 && iM1072 != 0) {
            iM1347 = m1350(iM1072, z);
        }
        if (iM1347 != 0) {
            boolean zEquals = "anim".equals(context.getResources().getResourceTypeName(iM1347));
            if (zEquals) {
                try {
                    android.view.animation.Animation animationLoadAnimation = android.view.animation.AnimationUtils.loadAnimation(context, iM1347);
                    if (animationLoadAnimation != null) {
                        return new androidx.fragment.app.C0291.C0296(animationLoadAnimation);
                    }
                } catch (android.content.res.Resources.NotFoundException e) {
                    throw e;
                } catch (java.lang.RuntimeException unused) {
                    try {
                        animatorLoadAnimator = android.animation.AnimatorInflater.loadAnimator(context, iM1347);
                        if (animatorLoadAnimator != null) {
                            return new androidx.fragment.app.C0291.C0296(animatorLoadAnimator);
                        }
                    } catch (java.lang.RuntimeException e2) {
                        if (zEquals) {
                            throw e2;
                        }
                        android.view.animation.Animation animationLoadAnimation2 = android.view.animation.AnimationUtils.loadAnimation(context, iM1347);
                        if (animationLoadAnimation2 != null) {
                            return new androidx.fragment.app.C0291.C0296(animationLoadAnimation2);
                        }
                    }
                }
            } else {
                animatorLoadAnimator = android.animation.AnimatorInflater.loadAnimator(context, iM1347);
                if (animatorLoadAnimator != null) {
                    return new androidx.fragment.app.C0291.C0296(animatorLoadAnimator);
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m1349(androidx.fragment.app.Fragment fragment, androidx.fragment.app.C0291.C0296 c0296, androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304) {
        android.view.View view = fragment.f1002;
        android.view.ViewGroup viewGroup = fragment.f981;
        viewGroup.startViewTransition(view);
        p129.C2571 c2571 = new p129.C2571();
        c2571.m9279(new androidx.fragment.app.C0291.C0295(fragment));
        interfaceC0304.mo1309(fragment, c2571);
        if (c0296.f1281 != null) {
            androidx.fragment.app.C0291.RunnableC0297 runnableC0297 = new androidx.fragment.app.C0291.RunnableC0297(c0296.f1281, viewGroup, view);
            fragment.m998(fragment.f1002);
            runnableC0297.setAnimationListener(new androidx.fragment.app.C0291.AnimationAnimationListenerC0292(viewGroup, fragment, interfaceC0304, c2571));
            fragment.f1002.startAnimation(runnableC0297);
            return;
        }
        android.animation.Animator animator = c0296.f1280;
        fragment.m1080(animator);
        animator.addListener(new androidx.fragment.app.C0291.C0294(viewGroup, view, fragment, interfaceC0304, c2571));
        animator.setTarget(fragment.f1002);
        animator.start();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m1350(int i, boolean z) {
        if (i == 4097) {
            return z ? p014.C0881.f4257 : p014.C0881.f4254;
        }
        if (i == 4099) {
            return z ? p014.C0881.f4253 : p014.C0881.f4256;
        }
        if (i != 8194) {
            return -1;
        }
        return z ? p014.C0881.f4255 : p014.C0881.f4252;
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⱍ$㷘, reason: contains not printable characters */
    public static class C0296 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.animation.Animator f1280;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.animation.Animation f1281;

        public C0296(android.view.animation.Animation animation) {
            this.f1281 = animation;
            this.f1280 = null;
            if (animation == null) {
                throw new java.lang.IllegalStateException("Animation cannot be null");
            }
        }

        public C0296(android.animation.Animator animator) {
            this.f1281 = null;
            this.f1280 = animator;
            if (animator == null) {
                throw new java.lang.IllegalStateException("Animator cannot be null");
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⱍ$䊌, reason: contains not printable characters */
    public static class RunnableC0297 extends android.view.animation.AnimationSet implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.view.ViewGroup f1282;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.view.View f1283;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f1284;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1285;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f1286;

        public RunnableC0297(android.view.animation.Animation animation, android.view.ViewGroup viewGroup, android.view.View view) {
            super(false);
            this.f1284 = true;
            this.f1282 = viewGroup;
            this.f1283 = view;
            addAnimation(animation);
            viewGroup.post(this);
        }

        @Override // android.view.animation.AnimationSet, android.view.animation.Animation
        public boolean getTransformation(long j, android.view.animation.Transformation transformation) {
            this.f1284 = true;
            if (this.f1285) {
                return !this.f1286;
            }
            if (!super.getTransformation(j, transformation)) {
                this.f1285 = true;
                p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(this.f1282, this);
            }
            return true;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f1285 || !this.f1284) {
                this.f1282.endViewTransition(this.f1283);
                this.f1286 = true;
            } else {
                this.f1284 = false;
                this.f1282.post(this);
            }
        }

        @Override // android.view.animation.Animation
        public boolean getTransformation(long j, android.view.animation.Transformation transformation, float f) {
            this.f1284 = true;
            if (this.f1285) {
                return !this.f1286;
            }
            if (!super.getTransformation(j, transformation, f)) {
                this.f1285 = true;
                p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(this.f1282, this);
            }
            return true;
        }
    }
}
