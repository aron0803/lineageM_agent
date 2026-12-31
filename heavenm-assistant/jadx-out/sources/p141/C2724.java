package p141;

/* JADX INFO: renamed from: 䆛.㨒, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2724 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p141.C2661 f11705;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p141.C2671 f11706;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p141.C2661 f11707;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p141.C2661 f11708;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p141.C2661 f11709;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.TextView f11710;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p141.C2661 f11711;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.C2661 f11713;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.graphics.Typeface f11714;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f11716;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p141.C2661 f11717;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f11715 = 0;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f11712 = -1;

    /* JADX INFO: renamed from: 䆛.㨒$ᡋ, reason: contains not printable characters */
    public class RunnableC2725 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.TextView f11718;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Typeface f11719;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ int f11720;

        public RunnableC2725(android.widget.TextView textView, android.graphics.Typeface typeface, int i) {
            this.f11718 = textView;
            this.f11719 = typeface;
            this.f11720 = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f11718.setTypeface(this.f11719, this.f11720);
        }
    }

    public C2724(android.widget.TextView textView) {
        this.f11710 = textView;
        this.f11706 = new p141.C2671(textView);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p141.C2661 m9692(android.content.Context context, p141.C2657 c2657, int i) {
        android.content.res.ColorStateList colorStateListM9469 = c2657.m9469(context, i);
        if (colorStateListM9469 == null) {
            return null;
        }
        p141.C2661 c2661 = new p141.C2661();
        c2661.f11528 = true;
        c2661.f11527 = colorStateListM9469;
        return c2661;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m9693() {
        p141.C2661 c2661 = this.f11705;
        this.f11707 = c2661;
        this.f11708 = c2661;
        this.f11713 = c2661;
        this.f11717 = c2661;
        this.f11709 = c2661;
        this.f11711 = c2661;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int[] m9694() {
        return this.f11706.m9528();
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m9695(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4, android.graphics.drawable.Drawable drawable5, android.graphics.drawable.Drawable drawable6) {
        if (drawable5 != null || drawable6 != null) {
            android.graphics.drawable.Drawable[] compoundDrawablesRelative = this.f11710.getCompoundDrawablesRelative();
            android.widget.TextView textView = this.f11710;
            if (drawable5 == null) {
                drawable5 = compoundDrawablesRelative[0];
            }
            if (drawable2 == null) {
                drawable2 = compoundDrawablesRelative[1];
            }
            if (drawable6 == null) {
                drawable6 = compoundDrawablesRelative[2];
            }
            if (drawable4 == null) {
                drawable4 = compoundDrawablesRelative[3];
            }
            textView.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable5, drawable2, drawable6, drawable4);
            return;
        }
        if (drawable == null && drawable2 == null && drawable3 == null && drawable4 == null) {
            return;
        }
        android.graphics.drawable.Drawable[] compoundDrawablesRelative2 = this.f11710.getCompoundDrawablesRelative();
        android.graphics.drawable.Drawable drawable7 = compoundDrawablesRelative2[0];
        if (drawable7 != null || compoundDrawablesRelative2[2] != null) {
            android.widget.TextView textView2 = this.f11710;
            if (drawable2 == null) {
                drawable2 = compoundDrawablesRelative2[1];
            }
            android.graphics.drawable.Drawable drawable8 = compoundDrawablesRelative2[2];
            if (drawable4 == null) {
                drawable4 = compoundDrawablesRelative2[3];
            }
            textView2.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable7, drawable2, drawable8, drawable4);
            return;
        }
        android.graphics.drawable.Drawable[] compoundDrawables = this.f11710.getCompoundDrawables();
        android.widget.TextView textView3 = this.f11710;
        if (drawable == null) {
            drawable = compoundDrawables[0];
        }
        if (drawable2 == null) {
            drawable2 = compoundDrawables[1];
        }
        if (drawable3 == null) {
            drawable3 = compoundDrawables[2];
        }
        if (drawable4 == null) {
            drawable4 = compoundDrawables[3];
        }
        textView3.setCompoundDrawablesWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m9696() {
        m9703();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m9697(android.widget.TextView textView, android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
        if (android.os.Build.VERSION.SDK_INT >= 30 || inputConnection == null) {
            return;
        }
        p045.C1248.m5820(editorInfo, textView.getText());
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m9698(android.content.Context context, p141.C2689 c2689) {
        java.lang.String strM9567;
        this.f11715 = c2689.m9577(p078.C1691.f8656, this.f11715);
        int i = android.os.Build.VERSION.SDK_INT;
        if (i >= 28) {
            int iM9577 = c2689.m9577(p078.C1691.f8649, -1);
            this.f11712 = iM9577;
            if (iM9577 != -1) {
                this.f11715 &= 2;
            }
        }
        int i2 = p078.C1691.f8629;
        if (!c2689.m9575(i2) && !c2689.m9575(p078.C1691.f8792)) {
            int i3 = p078.C1691.f8766;
            if (c2689.m9575(i3)) {
                this.f11716 = false;
                int iM9578 = c2689.m9577(i3, 1);
                if (iM9578 == 1) {
                    this.f11714 = android.graphics.Typeface.SANS_SERIF;
                    return;
                } else if (iM9578 == 2) {
                    this.f11714 = android.graphics.Typeface.SERIF;
                    return;
                } else {
                    if (iM9578 != 3) {
                        return;
                    }
                    this.f11714 = android.graphics.Typeface.MONOSPACE;
                    return;
                }
            }
            return;
        }
        this.f11714 = null;
        int i4 = p078.C1691.f8792;
        if (c2689.m9575(i4)) {
            i2 = i4;
        }
        int i5 = this.f11712;
        int i6 = this.f11715;
        if (!context.isRestricted()) {
            try {
                android.graphics.Typeface typefaceM9581 = c2689.m9581(i2, this.f11715, new p141.C2724.C2726(i5, i6, new java.lang.ref.WeakReference(this.f11710)));
                if (typefaceM9581 != null) {
                    if (i < 28 || this.f11712 == -1) {
                        this.f11714 = typefaceM9581;
                    } else {
                        this.f11714 = android.graphics.Typeface.create(android.graphics.Typeface.create(typefaceM9581, 0), this.f11712, (this.f11715 & 2) != 0);
                    }
                }
                this.f11716 = this.f11714 == null;
            } catch (android.content.res.Resources.NotFoundException | java.lang.UnsupportedOperationException unused) {
            }
        }
        if (this.f11714 != null || (strM9567 = c2689.m9567(i2)) == null) {
            return;
        }
        if (android.os.Build.VERSION.SDK_INT < 28 || this.f11712 == -1) {
            this.f11714 = android.graphics.Typeface.create(strM9567, this.f11715);
        } else {
            this.f11714 = android.graphics.Typeface.create(android.graphics.Typeface.create(strM9567, 0), this.f11712, (this.f11715 & 2) != 0);
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m9699(android.graphics.PorterDuff.Mode mode) {
        if (this.f11705 == null) {
            this.f11705 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11705;
        c2661.f11525 = mode;
        c2661.f11526 = mode != null;
        m9693();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m9700(boolean z, int i, int i2, int i3, int i4) {
        if (p110.InterfaceC2230.f10447) {
            return;
        }
        m9705();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m9701() {
        return this.f11706.m9525();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m9702(java.lang.ref.WeakReference<android.widget.TextView> weakReference, android.graphics.Typeface typeface) {
        if (this.f11716) {
            this.f11714 = typeface;
            android.widget.TextView textView = weakReference.get();
            if (textView != null) {
                if (p116.C2415.m8685(textView)) {
                    textView.post(new p141.C2724.RunnableC2725(textView, typeface, this.f11715));
                } else {
                    textView.setTypeface(typeface, this.f11715);
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9703() {
        if (this.f11707 != null || this.f11708 != null || this.f11713 != null || this.f11717 != null) {
            android.graphics.drawable.Drawable[] compoundDrawables = this.f11710.getCompoundDrawables();
            m9708(compoundDrawables[0], this.f11707);
            m9708(compoundDrawables[1], this.f11708);
            m9708(compoundDrawables[2], this.f11713);
            m9708(compoundDrawables[3], this.f11717);
        }
        if (this.f11709 == null && this.f11711 == null) {
            return;
        }
        android.graphics.drawable.Drawable[] compoundDrawablesRelative = this.f11710.getCompoundDrawablesRelative();
        m9708(compoundDrawablesRelative[0], this.f11709);
        m9708(compoundDrawablesRelative[2], this.f11711);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m9704(int i) {
        this.f11706.m9521(i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9705() {
        this.f11706.m9520();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m9706() {
        return this.f11706.m9508();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m9707(android.content.res.ColorStateList colorStateList) {
        if (this.f11705 == null) {
            this.f11705 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11705;
        c2661.f11527 = colorStateList;
        c2661.f11528 = colorStateList != null;
        m9693();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9708(android.graphics.drawable.Drawable drawable, p141.C2661 c2661) {
        if (drawable == null || c2661 == null) {
            return;
        }
        p141.C2657.m9464(drawable, c2661, this.f11710.getDrawableState());
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m9709(boolean z) {
        this.f11710.setAllCaps(z);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m9710(int i, int i2, int i3, int i4) {
        this.f11706.m9527(i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m9711() {
        return this.f11706.m9514();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m9712(int[] iArr, int i) {
        this.f11706.m9511(iArr, i);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m9713() {
        p141.C2661 c2661 = this.f11705;
        if (c2661 != null) {
            return c2661.f11525;
        }
        return null;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m9714(int i, float f) {
        this.f11706.m9524(i, f);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m9715() {
        return this.f11706.m9513();
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m9716(android.content.Context context, int i) {
        java.lang.String strM9567;
        p141.C2689 c2689M9562 = p141.C2689.m9562(context, i, p078.C1691.f8755);
        int i2 = p078.C1691.f8782;
        if (c2689M9562.m9575(i2)) {
            m9709(c2689M9562.m9574(i2, false));
        }
        int i3 = android.os.Build.VERSION.SDK_INT;
        int i4 = p078.C1691.f8769;
        if (c2689M9562.m9575(i4) && c2689M9562.m9572(i4, -1) == 0) {
            this.f11710.setTextSize(0, 0.0f);
        }
        m9698(context, c2689M9562);
        if (i3 >= 26) {
            int i5 = p078.C1691.f8751;
            if (c2689M9562.m9575(i5) && (strM9567 = c2689M9562.m9567(i5)) != null) {
                this.f11710.setFontVariationSettings(strM9567);
            }
        }
        c2689M9562.m9573();
        android.graphics.Typeface typeface = this.f11714;
        if (typeface != null) {
            this.f11710.setTypeface(typeface, this.f11715);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.content.res.ColorStateList m9717() {
        p141.C2661 c2661 = this.f11705;
        if (c2661 != null) {
            return c2661.f11527;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:36:0x00e1  */
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m9718(android.util.AttributeSet attributeSet, int i) {
        boolean zM9574;
        boolean z;
        java.lang.String strM9567;
        java.lang.String strM9568;
        android.content.Context context = this.f11710.getContext();
        p141.C2657 c2657M9465 = p141.C2657.m9465();
        int[] iArr = p078.C1691.f8660;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        android.widget.TextView textView = this.f11710;
        p116.C2415.m8664(textView, textView.getContext(), iArr, attributeSet, c2689M9561.m9566(), i, 0);
        int iM9569 = c2689M9561.m9569(p078.C1691.f8644, -1);
        int i2 = p078.C1691.f8709;
        if (c2689M9561.m9575(i2)) {
            this.f11707 = m9692(context, c2657M9465, c2689M9561.m9569(i2, 0));
        }
        int i3 = p078.C1691.f8682;
        if (c2689M9561.m9575(i3)) {
            this.f11708 = m9692(context, c2657M9465, c2689M9561.m9569(i3, 0));
        }
        int i4 = p078.C1691.f8620;
        if (c2689M9561.m9575(i4)) {
            this.f11713 = m9692(context, c2657M9465, c2689M9561.m9569(i4, 0));
        }
        int i5 = p078.C1691.f8741;
        if (c2689M9561.m9575(i5)) {
            this.f11717 = m9692(context, c2657M9465, c2689M9561.m9569(i5, 0));
        }
        int i6 = android.os.Build.VERSION.SDK_INT;
        int i7 = p078.C1691.f8605;
        if (c2689M9561.m9575(i7)) {
            this.f11709 = m9692(context, c2657M9465, c2689M9561.m9569(i7, 0));
        }
        int i8 = p078.C1691.f8794;
        if (c2689M9561.m9575(i8)) {
            this.f11711 = m9692(context, c2657M9465, c2689M9561.m9569(i8, 0));
        }
        c2689M9561.m9573();
        boolean z2 = this.f11710.getTransformationMethod() instanceof android.text.method.PasswordTransformationMethod;
        if (iM9569 != -1) {
            p141.C2689 c2689M9562 = p141.C2689.m9562(context, iM9569, p078.C1691.f8755);
            if (z2) {
                zM9574 = false;
                z = false;
            } else {
                int i9 = p078.C1691.f8782;
                if (c2689M9562.m9575(i9)) {
                    zM9574 = c2689M9562.m9574(i9, false);
                    z = true;
                } else {
                    zM9574 = false;
                    z = false;
                }
            }
            m9698(context, c2689M9562);
            int i10 = p078.C1691.f8614;
            strM9568 = c2689M9562.m9575(i10) ? c2689M9562.m9567(i10) : null;
            if (i6 >= 26) {
                int i11 = p078.C1691.f8751;
                if (c2689M9562.m9575(i11)) {
                    strM9567 = c2689M9562.m9567(i11);
                } else {
                    strM9567 = null;
                }
            } else {
                strM9567 = null;
            }
            c2689M9562.m9573();
        } else {
            zM9574 = false;
            z = false;
            strM9567 = null;
            strM9568 = null;
        }
        p141.C2689 c2689M9563 = p141.C2689.m9561(context, attributeSet, p078.C1691.f8755, i, 0);
        if (!z2) {
            int i12 = p078.C1691.f8782;
            if (c2689M9563.m9575(i12)) {
                zM9574 = c2689M9563.m9574(i12, false);
                z = true;
            }
        }
        int i13 = p078.C1691.f8614;
        if (c2689M9563.m9575(i13)) {
            strM9568 = c2689M9563.m9567(i13);
        }
        if (i6 >= 26) {
            int i14 = p078.C1691.f8751;
            if (c2689M9563.m9575(i14)) {
                strM9567 = c2689M9563.m9567(i14);
            }
        }
        if (i6 >= 28) {
            int i15 = p078.C1691.f8769;
            if (c2689M9563.m9575(i15) && c2689M9563.m9572(i15, -1) == 0) {
                this.f11710.setTextSize(0, 0.0f);
            }
        }
        m9698(context, c2689M9563);
        c2689M9563.m9573();
        if (!z2 && z) {
            m9709(zM9574);
        }
        android.graphics.Typeface typeface = this.f11714;
        if (typeface != null) {
            if (this.f11712 == -1) {
                this.f11710.setTypeface(typeface, this.f11715);
            } else {
                this.f11710.setTypeface(typeface);
            }
        }
        if (strM9567 != null) {
            this.f11710.setFontVariationSettings(strM9567);
        }
        if (strM9568 != null) {
            this.f11710.setTextLocales(android.os.LocaleList.forLanguageTags(strM9568));
        }
        this.f11706.m9510(attributeSet, i);
        if (p110.InterfaceC2230.f10447 && this.f11706.m9525() != 0) {
            int[] iArrM9528 = this.f11706.m9528();
            if (iArrM9528.length > 0) {
                if (this.f11710.getAutoSizeStepGranularity() != -1.0f) {
                    this.f11710.setAutoSizeTextTypeUniformWithConfiguration(this.f11706.m9508(), this.f11706.m9523(), this.f11706.m9514(), 0);
                } else {
                    this.f11710.setAutoSizeTextTypeUniformWithPresetSizes(iArrM9528, 0);
                }
            }
        }
        p141.C2689 c2689M9564 = p141.C2689.m9563(context, attributeSet, p078.C1691.f8812);
        int iM95610 = c2689M9564.m9569(p078.C1691.f8708, -1);
        android.graphics.drawable.Drawable drawableM9468 = iM95610 != -1 ? c2657M9465.m9468(context, iM95610) : null;
        int iM95611 = c2689M9564.m9569(p078.C1691.f8604, -1);
        android.graphics.drawable.Drawable drawableM9469 = iM95611 != -1 ? c2657M9465.m9468(context, iM95611) : null;
        int iM95612 = c2689M9564.m9569(p078.C1691.f8715, -1);
        android.graphics.drawable.Drawable drawableM94610 = iM95612 != -1 ? c2657M9465.m9468(context, iM95612) : null;
        int iM95613 = c2689M9564.m9569(p078.C1691.f8817, -1);
        android.graphics.drawable.Drawable drawableM94611 = iM95613 != -1 ? c2657M9465.m9468(context, iM95613) : null;
        int iM95614 = c2689M9564.m9569(p078.C1691.f8744, -1);
        android.graphics.drawable.Drawable drawableM94612 = iM95614 != -1 ? c2657M9465.m9468(context, iM95614) : null;
        int iM95615 = c2689M9564.m9569(p078.C1691.f8807, -1);
        m9695(drawableM9468, drawableM9469, drawableM94610, drawableM94611, drawableM94612, iM95615 != -1 ? c2657M9465.m9468(context, iM95615) : null);
        int i16 = p078.C1691.f8596;
        if (c2689M9564.m9575(i16)) {
            p110.C2243.m8042(this.f11710, c2689M9564.m9571(i16));
        }
        int i17 = p078.C1691.f8689;
        if (c2689M9564.m9575(i17)) {
            p110.C2243.m8033(this.f11710, p141.C2663.m9493(c2689M9564.m9577(i17, -1), null));
        }
        int iM9572 = c2689M9564.m9572(p078.C1691.f8668, -1);
        int iM9573 = c2689M9564.m9572(p078.C1691.f8734, -1);
        int iM9574 = c2689M9564.m9572(p078.C1691.f8638, -1);
        c2689M9564.m9573();
        if (iM9572 != -1) {
            p110.C2243.m8047(this.f11710, iM9572);
        }
        if (iM9573 != -1) {
            p110.C2243.m8043(this.f11710, iM9573);
        }
        if (iM9574 != -1) {
            p110.C2243.m8045(this.f11710, iM9574);
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m9719(int i, float f) {
        if (p110.InterfaceC2230.f10447 || m9715()) {
            return;
        }
        m9714(i, f);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m9720() {
        return this.f11706.m9523();
    }

    /* JADX INFO: renamed from: 䆛.㨒$Ⲩ, reason: contains not printable characters */
    public class C2726 extends p079.C1696.AbstractC1700 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f11722;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.ref.WeakReference f11723;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ int f11724;

        public C2726(int i, int i2, java.lang.ref.WeakReference weakReference) {
            this.f11724 = i;
            this.f11722 = i2;
            this.f11723 = weakReference;
        }

        @Override // p079.C1696.AbstractC1700
        /* JADX INFO: renamed from: 䊌 */
        public void mo6195(android.graphics.Typeface typeface) {
            int i;
            if (android.os.Build.VERSION.SDK_INT >= 28 && (i = this.f11724) != -1) {
                typeface = android.graphics.Typeface.create(typeface, i, (this.f11722 & 2) != 0);
            }
            p141.C2724.this.m9702(this.f11723, typeface);
        }

        @Override // p079.C1696.AbstractC1700
        /* JADX INFO: renamed from: 㷘 */
        public void mo6194(int i) {
        }
    }
}
