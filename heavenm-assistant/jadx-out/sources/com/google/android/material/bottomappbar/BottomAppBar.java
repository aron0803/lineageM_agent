package com.google.android.material.bottomappbar;

/* JADX INFO: loaded from: classes.dex */
public class BottomAppBar extends androidx.appcompat.widget.Toolbar implements androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164 {

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public static final int f2527 = p012.C0876.f4200;

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public android.animation.Animator f2528;

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public int f2529;

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public int f2530;

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public java.util.ArrayList<com.google.android.material.bottomappbar.BottomAppBar.InterfaceC0578> f2531;

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public int f2532;

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public int f2533;

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final p124.C2544 f2534;

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public boolean f2535;

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public boolean f2536;

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public int f2537;

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public int f2538;

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public com.google.android.material.bottomappbar.BottomAppBar.Behavior f2539;

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public android.animation.Animator f2540;

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public android.animation.AnimatorListenerAdapter f2541;

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final int f2542;

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$ᡋ, reason: contains not printable characters */
    public class C0575 extends com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ int f2549;

        /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$ᡋ$Ⲩ, reason: contains not printable characters */
        public class C0576 extends com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 {
            public C0576() {
            }

            @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public void mo2892(com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
                com.google.android.material.bottomappbar.BottomAppBar.this.m2869();
            }
        }

        public C0575(int i) {
            this.f2549 = i;
        }

        @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo2891(com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
            floatingActionButton.setTranslationX(com.google.android.material.bottomappbar.BottomAppBar.this.m2877(this.f2549));
            floatingActionButton.m3318(new com.google.android.material.bottomappbar.BottomAppBar.C0575.C0576());
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$ⰼ, reason: contains not printable characters */
    public class C0577 extends android.animation.AnimatorListenerAdapter {
        public C0577() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            com.google.android.material.bottomappbar.BottomAppBar.this.m2869();
            com.google.android.material.bottomappbar.BottomAppBar.this.f2528 = null;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            com.google.android.material.bottomappbar.BottomAppBar.this.m2881();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$ⱍ, reason: contains not printable characters */
    public interface InterfaceC0578 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        void m2893(com.google.android.material.bottomappbar.BottomAppBar bottomAppBar);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void m2894(com.google.android.material.bottomappbar.BottomAppBar bottomAppBar);
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$Ⲩ, reason: contains not printable characters */
    public class C0579 extends android.animation.AnimatorListenerAdapter {
        public C0579() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            com.google.android.material.bottomappbar.BottomAppBar.this.m2869();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            com.google.android.material.bottomappbar.BottomAppBar.this.m2881();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$㫗, reason: contains not printable characters */
    public static class C0580 extends p025.AbstractC1050 {
        public static final android.os.Parcelable.Creator<com.google.android.material.bottomappbar.BottomAppBar.C0580> CREATOR = new com.google.android.material.bottomappbar.BottomAppBar.C0580.C0581();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f2553;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f2554;

        /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$㫗$Ⲩ, reason: contains not printable characters */
        public static class C0581 implements android.os.Parcelable.ClassLoaderCreator<com.google.android.material.bottomappbar.BottomAppBar.C0580> {
            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.bottomappbar.BottomAppBar.C0580 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                return new com.google.android.material.bottomappbar.BottomAppBar.C0580(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.bottomappbar.BottomAppBar.C0580[] newArray(int i) {
                return new com.google.android.material.bottomappbar.BottomAppBar.C0580[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.bottomappbar.BottomAppBar.C0580 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.material.bottomappbar.BottomAppBar.C0580(parcel, null);
            }
        }

        public C0580(android.os.Parcelable parcelable) {
            super(parcelable);
        }

        @Override // p025.AbstractC1050, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.f2553);
            parcel.writeInt(this.f2554 ? 1 : 0);
        }

        public C0580(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f2553 = parcel.readInt();
            this.f2554 = parcel.readInt() != 0;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$㷘, reason: contains not printable characters */
    public class C0582 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.ActionMenuView f2555;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f2556;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f2557;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ boolean f2558;

        public C0582(androidx.appcompat.widget.ActionMenuView actionMenuView, int i, boolean z) {
            this.f2555 = actionMenuView;
            this.f2556 = i;
            this.f2558 = z;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f2557 = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            if (this.f2557) {
                return;
            }
            com.google.android.material.bottomappbar.BottomAppBar.this.m2874(this.f2555, this.f2556, this.f2558);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$䊌, reason: contains not printable characters */
    public class C0583 extends android.animation.AnimatorListenerAdapter {
        public C0583() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            com.google.android.material.bottomappbar.BottomAppBar.this.f2541.onAnimationStart(animator);
            com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButtonM2875 = com.google.android.material.bottomappbar.BottomAppBar.this.m2875();
            if (floatingActionButtonM2875 != null) {
                floatingActionButtonM2875.setTranslationX(com.google.android.material.bottomappbar.BottomAppBar.this.getFabTranslationX());
            }
        }
    }

    private androidx.appcompat.widget.ActionMenuView getActionMenuView() {
        for (int i = 0; i < getChildCount(); i++) {
            android.view.View childAt = getChildAt(i);
            if (childAt instanceof androidx.appcompat.widget.ActionMenuView) {
                return (androidx.appcompat.widget.ActionMenuView) childAt;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getBottomInset() {
        return this.f2537;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getFabTranslationX() {
        return m2877(this.f2533);
    }

    private float getFabTranslationY() {
        return -getTopEdgeTreatment().m7305();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getLeftInset() {
        return this.f2529;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getRightInset() {
        return this.f2530;
    }

    private p096.C2019 getTopEdgeTreatment() {
        return (p096.C2019) this.f2534.m9103().m9156();
    }

    public android.content.res.ColorStateList getBackgroundTint() {
        return this.f2534.m9139();
    }

    public float getCradleVerticalOffset() {
        return getTopEdgeTreatment().m7305();
    }

    public int getFabAlignmentMode() {
        return this.f2533;
    }

    public int getFabAnimationMode() {
        return this.f2538;
    }

    public float getFabCradleMargin() {
        return getTopEdgeTreatment().m7309();
    }

    public float getFabCradleRoundedCornerRadius() {
        return getTopEdgeTreatment().m7312();
    }

    public boolean getHideOnScroll() {
        return this.f2536;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        p124.C2537.m9081(this, this.f2534);
        if (getParent() instanceof android.view.ViewGroup) {
            ((android.view.ViewGroup) getParent()).setClipChildren(false);
        }
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (z) {
            m2882();
            m2870();
        }
        m2876();
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (!(parcelable instanceof com.google.android.material.bottomappbar.BottomAppBar.C0580)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        com.google.android.material.bottomappbar.BottomAppBar.C0580 c0580 = (com.google.android.material.bottomappbar.BottomAppBar.C0580) parcelable;
        super.onRestoreInstanceState(c0580.m5067());
        this.f2533 = c0580.f2553;
        this.f2535 = c0580.f2554;
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        com.google.android.material.bottomappbar.BottomAppBar.C0580 c0580 = new com.google.android.material.bottomappbar.BottomAppBar.C0580(super.onSaveInstanceState());
        c0580.f2553 = this.f2533;
        c0580.f2554 = this.f2535;
        return c0580;
    }

    public void setBackgroundTint(android.content.res.ColorStateList colorStateList) {
        p003.C0826.m4343(this.f2534, colorStateList);
    }

    public void setCradleVerticalOffset(float f) {
        if (f != getCradleVerticalOffset()) {
            getTopEdgeTreatment().m7307(f);
            this.f2534.invalidateSelf();
            m2870();
        }
    }

    @Override // android.view.View
    public void setElevation(float f) {
        this.f2534.m9096(f);
        getBehavior().m2833(this, this.f2534.m9137() - this.f2534.m9143());
    }

    public void setFabAlignmentMode(int i) {
        m2868(i);
        m2879(i, this.f2535);
        this.f2533 = i;
    }

    public void setFabAnimationMode(int i) {
        this.f2538 = i;
    }

    public void setFabCradleMargin(float f) {
        if (f != getFabCradleMargin()) {
            getTopEdgeTreatment().m7303(f);
            this.f2534.invalidateSelf();
        }
    }

    public void setFabCradleRoundedCornerRadius(float f) {
        if (f != getFabCradleRoundedCornerRadius()) {
            getTopEdgeTreatment().m7311(f);
            this.f2534.invalidateSelf();
        }
    }

    public void setHideOnScroll(boolean z) {
        this.f2536 = z;
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setSubtitle(java.lang.CharSequence charSequence) {
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setTitle(java.lang.CharSequence charSequence) {
    }

    /* JADX INFO: renamed from: ؋, reason: contains not printable characters */
    public final void m2868(int i) {
        if (this.f2533 == i || !p116.C2415.m8656(this)) {
            return;
        }
        android.animation.Animator animator = this.f2540;
        if (animator != null) {
            animator.cancel();
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (this.f2538 == 1) {
            m2873(i, arrayList);
        } else {
            m2884(i, arrayList);
        }
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        animatorSet.playTogether(arrayList);
        this.f2540 = animatorSet;
        animatorSet.addListener(new com.google.android.material.bottomappbar.BottomAppBar.C0579());
        this.f2540.start();
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public final void m2869() {
        java.util.ArrayList<com.google.android.material.bottomappbar.BottomAppBar.InterfaceC0578> arrayList;
        int i = this.f2532 - 1;
        this.f2532 = i;
        if (i != 0 || (arrayList = this.f2531) == null) {
            return;
        }
        int size = arrayList.size();
        int i2 = 0;
        while (i2 < size) {
            com.google.android.material.bottomappbar.BottomAppBar.InterfaceC0578 interfaceC0578 = arrayList.get(i2);
            i2++;
            interfaceC0578.m2894(this);
        }
    }

    /* JADX INFO: renamed from: ވ, reason: contains not printable characters */
    public final void m2870() {
        getTopEdgeTreatment().m7310(getFabTranslationX());
        android.view.View viewM2885 = m2885();
        this.f2534.m9125((this.f2535 && m2878()) ? 1.0f : 0.0f);
        if (viewM2885 != null) {
            viewM2885.setTranslationY(getFabTranslationY());
            viewM2885.setTranslationX(getFabTranslationX());
        }
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final void m2871(com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
        floatingActionButton.m3327(this.f2541);
        floatingActionButton.m3316(new com.google.android.material.bottomappbar.BottomAppBar.C0583());
        floatingActionButton.m3320(null);
    }

    /* JADX INFO: renamed from: ఓ, reason: contains not printable characters */
    public boolean m2872(int i) {
        float f = i;
        if (f == getTopEdgeTreatment().m7306()) {
            return false;
        }
        getTopEdgeTreatment().m7308(f);
        this.f2534.invalidateSelf();
        return true;
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public final void m2873(int i, java.util.List<android.animation.Animator> list) {
        android.animation.ObjectAnimator objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(m2875(), "translationX", m2877(i));
        objectAnimatorOfFloat.setDuration(300L);
        list.add(objectAnimatorOfFloat);
    }

    /* JADX INFO: renamed from: ᨈ, reason: contains not printable characters */
    public final void m2874(androidx.appcompat.widget.ActionMenuView actionMenuView, int i, boolean z) {
        actionMenuView.setTranslationX(m2883(actionMenuView, i, z));
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public final com.google.android.material.floatingactionbutton.FloatingActionButton m2875() {
        android.view.View viewM2885 = m2885();
        if (viewM2885 instanceof com.google.android.material.floatingactionbutton.FloatingActionButton) {
            return (com.google.android.material.floatingactionbutton.FloatingActionButton) viewM2885;
        }
        return null;
    }

    /* JADX INFO: renamed from: ỽ, reason: contains not printable characters */
    public final void m2876() {
        androidx.appcompat.widget.ActionMenuView actionMenuView = getActionMenuView();
        if (actionMenuView != null) {
            actionMenuView.setAlpha(1.0f);
            if (m2878()) {
                m2874(actionMenuView, this.f2533, this.f2535);
            } else {
                m2874(actionMenuView, 0, false);
            }
        }
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public final float m2877(int i) {
        boolean zM7570 = p101.C2093.m7570(this);
        if (i == 1) {
            return ((getMeasuredWidth() / 2) - (this.f2542 + (zM7570 ? this.f2529 : this.f2530))) * (zM7570 ? -1 : 1);
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public final boolean m2878() {
        com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButtonM2875 = m2875();
        return floatingActionButtonM2875 != null && floatingActionButtonM2875.m3313();
    }

    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public final void m2879(int i, boolean z) {
        if (p116.C2415.m8656(this)) {
            android.animation.Animator animator = this.f2528;
            if (animator != null) {
                animator.cancel();
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            if (!m2878()) {
                i = 0;
                z = false;
            }
            m2880(i, z, arrayList);
            android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
            animatorSet.playTogether(arrayList);
            this.f2528 = animatorSet;
            animatorSet.addListener(new com.google.android.material.bottomappbar.BottomAppBar.C0577());
            this.f2528.start();
        }
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public final void m2880(int i, boolean z, java.util.List<android.animation.Animator> list) {
        androidx.appcompat.widget.ActionMenuView actionMenuView = getActionMenuView();
        if (actionMenuView == null) {
            return;
        }
        android.animation.Animator animatorOfFloat = android.animation.ObjectAnimator.ofFloat(actionMenuView, "alpha", 1.0f);
        if (java.lang.Math.abs(actionMenuView.getTranslationX() - m2883(actionMenuView, i, z)) <= 1.0f) {
            if (actionMenuView.getAlpha() < 1.0f) {
                list.add(animatorOfFloat);
            }
        } else {
            android.animation.ObjectAnimator objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(actionMenuView, "alpha", 0.0f);
            objectAnimatorOfFloat.addListener(new com.google.android.material.bottomappbar.BottomAppBar.C0582(actionMenuView, i, z));
            android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
            animatorSet.setDuration(150L);
            animatorSet.playSequentially(objectAnimatorOfFloat, animatorOfFloat);
            list.add(animatorSet);
        }
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public final void m2881() {
        java.util.ArrayList<com.google.android.material.bottomappbar.BottomAppBar.InterfaceC0578> arrayList;
        int i = this.f2532;
        this.f2532 = i + 1;
        if (i != 0 || (arrayList = this.f2531) == null) {
            return;
        }
        int size = arrayList.size();
        int i2 = 0;
        while (i2 < size) {
            com.google.android.material.bottomappbar.BottomAppBar.InterfaceC0578 interfaceC0578 = arrayList.get(i2);
            i2++;
            interfaceC0578.m2893(this);
        }
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public final void m2882() {
        android.animation.Animator animator = this.f2528;
        if (animator != null) {
            animator.cancel();
        }
        android.animation.Animator animator2 = this.f2540;
        if (animator2 != null) {
            animator2.cancel();
        }
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public int m2883(androidx.appcompat.widget.ActionMenuView actionMenuView, int i, boolean z) {
        if (i != 1 || !z) {
            return 0;
        }
        boolean zM7570 = p101.C2093.m7570(this);
        int measuredWidth = zM7570 ? getMeasuredWidth() : 0;
        for (int i2 = 0; i2 < getChildCount(); i2++) {
            android.view.View childAt = getChildAt(i2);
            if ((childAt.getLayoutParams() instanceof androidx.appcompat.widget.Toolbar.C0141) && (((androidx.appcompat.widget.Toolbar.C0141) childAt.getLayoutParams()).f10632 & 8388615) == 8388611) {
                measuredWidth = zM7570 ? java.lang.Math.min(measuredWidth, childAt.getLeft()) : java.lang.Math.max(measuredWidth, childAt.getRight());
            }
        }
        return measuredWidth - ((zM7570 ? actionMenuView.getRight() : actionMenuView.getLeft()) + (zM7570 ? this.f2530 : -this.f2529));
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public void m2884(int i, java.util.List<android.animation.Animator> list) {
        com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButtonM2875 = m2875();
        if (floatingActionButtonM2875 == null || floatingActionButtonM2875.m3315()) {
            return;
        }
        m2881();
        floatingActionButtonM2875.m3323(new com.google.android.material.bottomappbar.BottomAppBar.C0575(i));
    }

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public final android.view.View m2885() {
        if (!(getParent() instanceof androidx.coordinatorlayout.widget.CoordinatorLayout)) {
            return null;
        }
        for (android.view.View view : ((androidx.coordinatorlayout.widget.CoordinatorLayout) getParent()).m686(this)) {
            if ((view instanceof com.google.android.material.floatingactionbutton.FloatingActionButton) || (view instanceof com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)) {
                return view;
            }
        }
        return null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164
    public com.google.android.material.bottomappbar.BottomAppBar.Behavior getBehavior() {
        if (this.f2539 == null) {
            this.f2539 = new com.google.android.material.bottomappbar.BottomAppBar.Behavior();
        }
        return this.f2539;
    }

    public static class Behavior extends com.google.android.material.behavior.HideBottomViewOnScrollBehavior<com.google.android.material.bottomappbar.BottomAppBar> {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final android.view.View.OnLayoutChangeListener f2543;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public java.lang.ref.WeakReference<com.google.android.material.bottomappbar.BottomAppBar> f2544;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f2545;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.graphics.Rect f2546;

        /* JADX INFO: renamed from: com.google.android.material.bottomappbar.BottomAppBar$Behavior$Ⲩ, reason: contains not printable characters */
        public class ViewOnLayoutChangeListenerC0574 implements android.view.View.OnLayoutChangeListener {
            public ViewOnLayoutChangeListenerC0574() {
            }

            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(android.view.View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                com.google.android.material.bottomappbar.BottomAppBar bottomAppBar = (com.google.android.material.bottomappbar.BottomAppBar) com.google.android.material.bottomappbar.BottomAppBar.Behavior.this.f2544.get();
                if (bottomAppBar == null || !(view instanceof com.google.android.material.floatingactionbutton.FloatingActionButton)) {
                    view.removeOnLayoutChangeListener(this);
                    return;
                }
                com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton = (com.google.android.material.floatingactionbutton.FloatingActionButton) view;
                floatingActionButton.m3325(com.google.android.material.bottomappbar.BottomAppBar.Behavior.this.f2546);
                int iHeight = com.google.android.material.bottomappbar.BottomAppBar.Behavior.this.f2546.height();
                bottomAppBar.m2872(iHeight);
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
                if (com.google.android.material.bottomappbar.BottomAppBar.Behavior.this.f2545 == 0) {
                    ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin = bottomAppBar.getBottomInset() + (bottomAppBar.getResources().getDimensionPixelOffset(p012.C0875.f4178) - ((floatingActionButton.getMeasuredHeight() - iHeight) / 2));
                    ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin = bottomAppBar.getLeftInset();
                    ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin = bottomAppBar.getRightInset();
                    if (p101.C2093.m7570(floatingActionButton)) {
                        ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin += bottomAppBar.f2542;
                    } else {
                        ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin += bottomAppBar.f2542;
                    }
                }
            }
        }

        public Behavior() {
            this.f2543 = new com.google.android.material.bottomappbar.BottomAppBar.Behavior.ViewOnLayoutChangeListenerC0574();
            this.f2546 = new android.graphics.Rect();
        }

        @Override // com.google.android.material.behavior.HideBottomViewOnScrollBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ₪, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo737(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.bottomappbar.BottomAppBar bottomAppBar, android.view.View view, android.view.View view2, int i, int i2) {
            return bottomAppBar.getHideOnScroll() && super.mo737(coordinatorLayout, bottomAppBar, view, view2, i, i2);
        }

        @Override // com.google.android.material.behavior.HideBottomViewOnScrollBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㘣, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.bottomappbar.BottomAppBar bottomAppBar, int i) {
            this.f2544 = new java.lang.ref.WeakReference<>(bottomAppBar);
            android.view.View viewM2885 = bottomAppBar.m2885();
            if (viewM2885 != null && !p116.C2415.m8656(viewM2885)) {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) viewM2885.getLayoutParams();
                c0166.f812 = 49;
                this.f2545 = ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin;
                if (viewM2885 instanceof com.google.android.material.floatingactionbutton.FloatingActionButton) {
                    com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton = (com.google.android.material.floatingactionbutton.FloatingActionButton) viewM2885;
                    floatingActionButton.addOnLayoutChangeListener(this.f2543);
                    bottomAppBar.m2871(floatingActionButton);
                }
                bottomAppBar.m2870();
            }
            coordinatorLayout.m692(bottomAppBar, i);
            return super.mo733(coordinatorLayout, bottomAppBar, i);
        }

        public Behavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2543 = new com.google.android.material.bottomappbar.BottomAppBar.Behavior.ViewOnLayoutChangeListenerC0574();
            this.f2546 = new android.graphics.Rect();
        }
    }
}
