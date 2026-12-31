package com.google.android.material.floatingactionbutton;

/* JADX INFO: loaded from: classes.dex */
public class ExtendedFloatingActionButton extends com.google.android.material.button.MaterialButton implements androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164 {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton> f2863;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f2864;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static final int f2862 = p012.C0876.f4202;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, java.lang.Float> f2860 = new com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.C0655(java.lang.Float.class, "width");

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, java.lang.Float> f2861 = new com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.C0656(java.lang.Float.class, "height");

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton$ᡋ, reason: contains not printable characters */
    public static class C0655 extends android.util.Property<android.view.View, java.lang.Float> {
        public C0655(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, java.lang.Float f) {
            view.getLayoutParams().width = f.intValue();
            view.requestLayout();
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Float get(android.view.View view) {
            return java.lang.Float.valueOf(view.getLayoutParams().width);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton$ⰼ, reason: contains not printable characters */
    public static class C0656 extends android.util.Property<android.view.View, java.lang.Float> {
        public C0656(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, java.lang.Float f) {
            view.getLayoutParams().height = f.intValue();
            view.requestLayout();
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Float get(android.view.View view) {
            return java.lang.Float.valueOf(view.getLayoutParams().height);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton$Ⲩ, reason: contains not printable characters */
    public class C0657 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f2869;

        public C0657(com.google.android.material.floatingactionbutton.InterfaceC0663 interfaceC0663, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.AbstractC0658 abstractC0658) {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f2869 = true;
            throw null;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            throw null;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton$㷘, reason: contains not printable characters */
    public static abstract class AbstractC0658 {
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static /* synthetic */ com.google.android.material.floatingactionbutton.InterfaceC0663 m3288(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
        extendedFloatingActionButton.getClass();
        return null;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static /* synthetic */ com.google.android.material.floatingactionbutton.InterfaceC0663 m3290(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
        extendedFloatingActionButton.getClass();
        return null;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static /* synthetic */ com.google.android.material.floatingactionbutton.InterfaceC0663 m3291(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
        extendedFloatingActionButton.getClass();
        return null;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static /* synthetic */ com.google.android.material.floatingactionbutton.InterfaceC0663 m3292(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
        extendedFloatingActionButton.getClass();
        return null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164
    public androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton> getBehavior() {
        return this.f2863;
    }

    public int getCollapsedSize() {
        return (java.lang.Math.min(p116.C2415.m8695(this), p116.C2415.m8660(this)) * 2) + getIconSize();
    }

    public p018.C0986 getExtendMotionSpec() {
        throw null;
    }

    public p018.C0986 getHideMotionSpec() {
        throw null;
    }

    public p018.C0986 getShowMotionSpec() {
        throw null;
    }

    public p018.C0986 getShrinkMotionSpec() {
        throw null;
    }

    @Override // com.google.android.material.button.MaterialButton, android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f2864 && android.text.TextUtils.isEmpty(getText()) && getIcon() != null) {
            this.f2864 = false;
            throw null;
        }
    }

    public void setExtendMotionSpec(p018.C0986 c0986) {
        throw null;
    }

    public void setExtendMotionSpecResource(int i) {
        setExtendMotionSpec(p018.C0986.m4891(getContext(), i));
    }

    public void setExtended(boolean z) {
        if (this.f2864 != z) {
            throw null;
        }
    }

    public void setHideMotionSpec(p018.C0986 c0986) {
        throw null;
    }

    public void setHideMotionSpecResource(int i) {
        setHideMotionSpec(p018.C0986.m4891(getContext(), i));
    }

    public void setShowMotionSpec(p018.C0986 c0986) {
        throw null;
    }

    public void setShowMotionSpecResource(int i) {
        setShowMotionSpec(p018.C0986.m4891(getContext(), i));
    }

    public void setShrinkMotionSpec(p018.C0986 c0986) {
        throw null;
    }

    public void setShrinkMotionSpecResource(int i) {
        setShrinkMotionSpec(p018.C0986.m4891(getContext(), i));
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m3293(com.google.android.material.floatingactionbutton.InterfaceC0663 interfaceC0663, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.AbstractC0658 abstractC0658) {
        if (interfaceC0663.m3347()) {
            return;
        }
        if (!m3294()) {
            interfaceC0663.m3345();
            interfaceC0663.m3346(abstractC0658);
            return;
        }
        measure(0, 0);
        android.animation.AnimatorSet animatorSetM3343 = interfaceC0663.m3343();
        animatorSetM3343.addListener(new com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.C0657(interfaceC0663, abstractC0658));
        java.util.Iterator<android.animation.Animator.AnimatorListener> it = interfaceC0663.m3344().iterator();
        while (it.hasNext()) {
            animatorSetM3343.addListener(it.next());
        }
        animatorSetM3343.start();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final boolean m3294() {
        return p116.C2415.m8656(this) && !isInEditMode();
    }

    public static class ExtendedFloatingActionButtonBehavior<T extends com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton> extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f2865;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f2866;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.graphics.Rect f2867;

        public ExtendedFloatingActionButtonBehavior() {
            this.f2865 = false;
            this.f2866 = true;
        }

        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public static boolean m3295(android.view.View view) {
            android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) {
                return ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) layoutParams).m747() instanceof com.google.android.material.bottomsheet.BottomSheetBehavior;
            }
            return false;
        }

        /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
        public void m3296(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
            if (this.f2866) {
                com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.m3290(extendedFloatingActionButton);
            } else {
                com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.m3288(extendedFloatingActionButton);
            }
            extendedFloatingActionButton.m3293(null, null);
        }

        /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
        public final boolean m3297(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
            if (!m3299(appBarLayout, extendedFloatingActionButton)) {
                return false;
            }
            if (this.f2867 == null) {
                this.f2867 = new android.graphics.Rect();
            }
            android.graphics.Rect rect = this.f2867;
            p101.C2082.m7498(coordinatorLayout, appBarLayout, rect);
            if (rect.bottom <= appBarLayout.getMinimumHeightForVisibleOverlappingContent()) {
                m3296(extendedFloatingActionButton);
                return true;
            }
            m3303(extendedFloatingActionButton);
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo710(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton, android.view.View view) {
            if (view instanceof com.google.android.material.appbar.AppBarLayout) {
                m3297(coordinatorLayout, (com.google.android.material.appbar.AppBarLayout) view, extendedFloatingActionButton);
                return false;
            }
            if (!m3295(view)) {
                return false;
            }
            m3300(view, extendedFloatingActionButton);
            return false;
        }

        /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
        public final boolean m3299(android.view.View view, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
            return (this.f2865 || this.f2866) && ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) extendedFloatingActionButton.getLayoutParams()).m758() == view.getId();
        }

        /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
        public final boolean m3300(android.view.View view, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
            if (!m3299(view, extendedFloatingActionButton)) {
                return false;
            }
            if (view.getTop() < (extendedFloatingActionButton.getHeight() / 2) + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) extendedFloatingActionButton.getLayoutParams())).topMargin) {
                m3296(extendedFloatingActionButton);
                return true;
            }
            m3303(extendedFloatingActionButton);
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㨒, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton, int i) {
            java.util.List<android.view.View> listM673 = coordinatorLayout.m673(extendedFloatingActionButton);
            int size = listM673.size();
            for (int i2 = 0; i2 < size; i2++) {
                android.view.View view = listM673.get(i2);
                if (!(view instanceof com.google.android.material.appbar.AppBarLayout)) {
                    if (m3295(view) && m3300(view, extendedFloatingActionButton)) {
                        break;
                    }
                } else {
                    if (m3297(coordinatorLayout, (com.google.android.material.appbar.AppBarLayout) view, extendedFloatingActionButton)) {
                        break;
                    }
                }
            }
            coordinatorLayout.m692(extendedFloatingActionButton, i);
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㫗 */
        public void mo728(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
            if (c0166.f800 == 0) {
                c0166.f800 = 80;
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo719(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton, android.graphics.Rect rect) {
            return super.mo719(coordinatorLayout, extendedFloatingActionButton, rect);
        }

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public void m3303(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton extendedFloatingActionButton) {
            if (this.f2866) {
                com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.m3292(extendedFloatingActionButton);
            } else {
                com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton.m3291(extendedFloatingActionButton);
            }
            extendedFloatingActionButton.m3293(null, null);
        }

        public ExtendedFloatingActionButtonBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f3927);
            this.f2865 = typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f4105, false);
            this.f2866 = typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f3999, true);
            typedArrayObtainStyledAttributes.recycle();
        }
    }
}
