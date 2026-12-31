package p069;

/* JADX INFO: renamed from: ἷ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1505 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final float f8052;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.content.res.ColorStateList f8053;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f8054;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f8055;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f8056;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.CharSequence f8057;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout f8058;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public android.graphics.Typeface f8059;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.LinearLayout f8060;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f8061;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f8062;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public android.widget.TextView f8063;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int f8064;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.animation.Animator f8065;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.content.res.ColorStateList f8066;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.CharSequence f8067;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f8068;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f8069;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.CharSequence f8070;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f8071;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.widget.TextView f8072;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.FrameLayout f8073;

    /* JADX INFO: renamed from: ἷ.㷘$Ⲩ, reason: contains not printable characters */
    public class C1506 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.TextView f8074;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f8075;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ int f8076;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ android.widget.TextView f8077;

        public C1506(int i, android.widget.TextView textView, int i2, android.widget.TextView textView2) {
            this.f8076 = i;
            this.f8074 = textView;
            this.f8075 = i2;
            this.f8077 = textView2;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            p069.C1505.this.f8056 = this.f8076;
            p069.C1505.this.f8065 = null;
            android.widget.TextView textView = this.f8074;
            if (textView != null) {
                textView.setVisibility(4);
                if (this.f8075 == 1 && p069.C1505.this.f8072 != null) {
                    p069.C1505.this.f8072.setText((java.lang.CharSequence) null);
                }
            }
            android.widget.TextView textView2 = this.f8077;
            if (textView2 != null) {
                textView2.setTranslationY(0.0f);
                this.f8077.setAlpha(1.0f);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            android.widget.TextView textView = this.f8077;
            if (textView != null) {
                textView.setVisibility(0);
            }
        }
    }

    public C1505(com.google.android.material.textfield.TextInputLayout textInputLayout) {
        android.content.Context context = textInputLayout.getContext();
        this.f8062 = context;
        this.f8058 = textInputLayout;
        this.f8052 = context.getResources().getDimensionPixelSize(p012.C0875.f4171);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m6543(int i, int i2) {
        android.widget.TextView textViewM6573;
        android.widget.TextView textViewM6574;
        if (i == i2) {
            return;
        }
        if (i2 != 0 && (textViewM6574 = m6573(i2)) != null) {
            textViewM6574.setVisibility(0);
            textViewM6574.setAlpha(1.0f);
        }
        if (i != 0 && (textViewM6573 = m6573(i)) != null) {
            textViewM6573.setVisibility(4);
            if (i == 1) {
                textViewM6573.setText((java.lang.CharSequence) null);
            }
        }
        this.f8056 = i2;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m6544(java.util.List<android.animation.Animator> list, boolean z, android.widget.TextView textView, int i, int i2, int i3) {
        if (textView == null || !z) {
            return;
        }
        if (i == i3 || i == i2) {
            list.add(m6554(textView, i3 == i));
            if (i3 == i) {
                list.add(m6576(textView));
            }
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m6545(android.widget.TextView textView, int i) {
        android.widget.FrameLayout frameLayout;
        if (this.f8060 == null) {
            return;
        }
        if (!m6557(i) || (frameLayout = this.f8073) == null) {
            this.f8060.removeView(textView);
        } else {
            int i2 = this.f8061 - 1;
            this.f8061 = i2;
            m6556(frameLayout, i2);
            this.f8073.removeView(textView);
        }
        int i3 = this.f8068 - 1;
        this.f8068 = i3;
        m6556(this.f8060, i3);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.content.res.ColorStateList m6546() {
        android.widget.TextView textView = this.f8072;
        if (textView != null) {
            return textView.getTextColors();
        }
        return null;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int m6547() {
        android.widget.TextView textView = this.f8063;
        if (textView != null) {
            return textView.getCurrentTextColor();
        }
        return -1;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m6548(int i) {
        this.f8055 = i;
        android.widget.TextView textView = this.f8072;
        if (textView != null) {
            this.f8058.m3449(textView, i);
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final boolean m6549(android.widget.TextView textView, java.lang.CharSequence charSequence) {
        if (p116.C2415.m8656(this.f8058) && this.f8058.isEnabled()) {
            return (this.f8071 == this.f8056 && textView != null && android.text.TextUtils.equals(textView.getText(), charSequence)) ? false : true;
        }
        return false;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean m6550() {
        return this.f8054;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m6551(java.lang.CharSequence charSequence) {
        m6567();
        this.f8067 = charSequence;
        this.f8072.setText(charSequence);
        int i = this.f8056;
        if (i != 1) {
            this.f8071 = 1;
        }
        m6558(i, this.f8071, m6549(this.f8072, charSequence));
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int m6552() {
        android.widget.TextView textView = this.f8072;
        if (textView != null) {
            return textView.getCurrentTextColor();
        }
        return -1;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m6553(android.widget.TextView textView, android.graphics.Typeface typeface) {
        if (textView != null) {
            textView.setTypeface(typeface);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.animation.ObjectAnimator m6554(android.widget.TextView textView, boolean z) {
        android.animation.ObjectAnimator objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(textView, (android.util.Property<android.widget.TextView, java.lang.Float>) android.view.View.ALPHA, z ? 1.0f : 0.0f);
        objectAnimatorOfFloat.setDuration(167L);
        objectAnimatorOfFloat.setInterpolator(p018.C0991.f4549);
        return objectAnimatorOfFloat;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.CharSequence m6555() {
        return this.f8067;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final void m6556(android.view.ViewGroup viewGroup, int i) {
        if (i == 0) {
            viewGroup.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean m6557(int i) {
        return i == 0 || i == 1;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m6558(int i, int i2, boolean z) {
        p069.C1505 c1505;
        if (i == i2) {
            return;
        }
        if (z) {
            android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
            this.f8065 = animatorSet;
            java.util.ArrayList arrayList = new java.util.ArrayList();
            c1505 = this;
            c1505.m6544(arrayList, this.f8054, this.f8063, 2, i, i2);
            c1505.m6544(arrayList, c1505.f8069, c1505.f8072, 1, i, i2);
            p018.C0988.m4907(animatorSet, arrayList);
            animatorSet.addListener(c1505.new C1506(i2, m6573(i), i, m6573(i2)));
            animatorSet.start();
        } else {
            c1505 = this;
            m6543(i, i2);
        }
        c1505.f8058.m3478();
        c1505.f8058.m3461(z);
        c1505.f8058.m3451();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean m6559() {
        return (this.f8060 == null || this.f8058.getEditText() == null) ? false : true;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m6560() {
        return this.f8069;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m6561() {
        this.f8067 = null;
        m6567();
        if (this.f8056 == 1) {
            if (!this.f8054 || android.text.TextUtils.isEmpty(this.f8070)) {
                this.f8071 = 0;
            } else {
                this.f8071 = 2;
            }
        }
        m6558(this.f8056, this.f8071, m6549(this.f8072, null));
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m6562(android.content.res.ColorStateList colorStateList) {
        this.f8053 = colorStateList;
        android.widget.TextView textView = this.f8072;
        if (textView == null || colorStateList == null) {
            return;
        }
        textView.setTextColor(colorStateList);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m6563(java.lang.CharSequence charSequence) {
        m6567();
        this.f8070 = charSequence;
        this.f8063.setText(charSequence);
        int i = this.f8056;
        if (i != 2) {
            this.f8071 = 2;
        }
        m6558(i, this.f8071, m6549(this.f8063, charSequence));
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m6564(android.content.res.ColorStateList colorStateList) {
        this.f8066 = colorStateList;
        android.widget.TextView textView = this.f8063;
        if (textView == null || colorStateList == null) {
            return;
        }
        textView.setTextColor(colorStateList);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m6565() {
        m6567();
        int i = this.f8056;
        if (i == 2) {
            this.f8071 = 0;
        }
        m6558(i, this.f8071, m6549(this.f8063, null));
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m6566(android.graphics.Typeface typeface) {
        if (typeface != this.f8059) {
            this.f8059 = typeface;
            m6553(this.f8072, typeface);
            m6553(this.f8063, typeface);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m6567() {
        android.animation.Animator animator = this.f8065;
        if (animator != null) {
            animator.cancel();
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final boolean m6568(int i) {
        return (i != 1 || this.f8072 == null || android.text.TextUtils.isEmpty(this.f8067)) ? false : true;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m6569() {
        return m6568(this.f8071);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m6570(boolean z) {
        if (this.f8054 == z) {
            return;
        }
        m6567();
        if (z) {
            p141.C2688 c2688 = new p141.C2688(this.f8062);
            this.f8063 = c2688;
            c2688.setId(p012.C0871.f3828);
            this.f8063.setTextAlignment(5);
            android.graphics.Typeface typeface = this.f8059;
            if (typeface != null) {
                this.f8063.setTypeface(typeface);
            }
            this.f8063.setVisibility(4);
            p116.C2415.m8679(this.f8063, 1);
            m6574(this.f8064);
            m6564(this.f8066);
            m6571(this.f8063, 1);
        } else {
            m6565();
            m6545(this.f8063, 1);
            this.f8063 = null;
            this.f8058.m3478();
            this.f8058.m3451();
        }
        this.f8054 = z;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m6571(android.widget.TextView textView, int i) {
        if (this.f8060 == null && this.f8073 == null) {
            android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.f8062);
            this.f8060 = linearLayout;
            linearLayout.setOrientation(0);
            this.f8058.addView(this.f8060, -1, -2);
            this.f8073 = new android.widget.FrameLayout(this.f8062);
            this.f8060.addView(this.f8073, new android.widget.LinearLayout.LayoutParams(0, -2, 1.0f));
            if (this.f8058.getEditText() != null) {
                m6579();
            }
        }
        if (m6557(i)) {
            this.f8073.setVisibility(0);
            this.f8073.addView(textView);
            this.f8061++;
        } else {
            this.f8060.addView(textView, new android.widget.LinearLayout.LayoutParams(-2, -2));
        }
        this.f8060.setVisibility(0);
        this.f8068++;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m6572(boolean z) {
        if (this.f8069 == z) {
            return;
        }
        m6567();
        if (z) {
            p141.C2688 c2688 = new p141.C2688(this.f8062);
            this.f8072 = c2688;
            c2688.setId(p012.C0871.f3830);
            this.f8072.setTextAlignment(5);
            android.graphics.Typeface typeface = this.f8059;
            if (typeface != null) {
                this.f8072.setTypeface(typeface);
            }
            m6548(this.f8055);
            m6562(this.f8053);
            m6578(this.f8057);
            this.f8072.setVisibility(4);
            p116.C2415.m8679(this.f8072, 1);
            m6571(this.f8072, 0);
        } else {
            m6561();
            m6545(this.f8072, 0);
            this.f8072 = null;
            this.f8058.m3478();
            this.f8058.m3451();
        }
        this.f8069 = z;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.widget.TextView m6573(int i) {
        if (i == 1) {
            return this.f8072;
        }
        if (i != 2) {
            return null;
        }
        return this.f8063;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m6574(int i) {
        this.f8064 = i;
        android.widget.TextView textView = this.f8063;
        if (textView != null) {
            p110.C2243.m8037(textView, i);
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.CharSequence m6575() {
        return this.f8070;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.animation.ObjectAnimator m6576(android.widget.TextView textView) {
        android.animation.ObjectAnimator objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(textView, (android.util.Property<android.widget.TextView, java.lang.Float>) android.view.View.TRANSLATION_Y, -this.f8052, 0.0f);
        objectAnimatorOfFloat.setDuration(217L);
        objectAnimatorOfFloat.setInterpolator(p018.C0991.f4550);
        return objectAnimatorOfFloat;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.CharSequence m6577() {
        return this.f8057;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m6578(java.lang.CharSequence charSequence) {
        this.f8057 = charSequence;
        android.widget.TextView textView = this.f8072;
        if (textView != null) {
            textView.setContentDescription(charSequence);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m6579() {
        if (m6559()) {
            p116.C2415.m8697(this.f8060, p116.C2415.m8695(this.f8058.getEditText()), 0, p116.C2415.m8660(this.f8058.getEditText()), 0);
        }
    }
}
