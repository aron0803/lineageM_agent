package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0624<S> extends androidx.fragment.app.DialogInterfaceOnCancelListenerC0317 {

    /* JADX INFO: renamed from: 㛩, reason: contains not printable characters */
    public static final java.lang.Object f2776 = "CONFIRM_BUTTON_TAG";

    /* JADX INFO: renamed from: 㳿, reason: contains not printable characters */
    public static final java.lang.Object f2777 = "CANCEL_BUTTON_TAG";

    /* JADX INFO: renamed from: 䊮, reason: contains not printable characters */
    public static final java.lang.Object f2778 = "TOGGLE_BUTTON_TAG";

    /* JADX INFO: renamed from: ܠ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0636 f2779;

    /* JADX INFO: renamed from: ᑭ, reason: contains not printable characters */
    public com.google.android.material.datepicker.InterfaceC0647<S> f2782;

    /* JADX INFO: renamed from: ᓵ, reason: contains not printable characters */
    public java.lang.CharSequence f2783;

    /* JADX INFO: renamed from: ᣮ, reason: contains not printable characters */
    public com.google.android.material.datepicker.AbstractC0621<S> f2784;

    /* JADX INFO: renamed from: Ჯ, reason: contains not printable characters */
    public android.widget.Button f2786;

    /* JADX INFO: renamed from: ᶳ, reason: contains not printable characters */
    public int f2787;

    /* JADX INFO: renamed from: ℭ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0608<S> f2789;

    /* JADX INFO: renamed from: 㗪, reason: contains not printable characters */
    public int f2790;

    /* JADX INFO: renamed from: 㚽, reason: contains not printable characters */
    public boolean f2791;

    /* JADX INFO: renamed from: 㽙, reason: contains not printable characters */
    public p124.C2544 f2792;

    /* JADX INFO: renamed from: 㾙, reason: contains not printable characters */
    public com.google.android.material.internal.CheckableImageButton f2793;

    /* JADX INFO: renamed from: 㿆, reason: contains not printable characters */
    public int f2794;

    /* JADX INFO: renamed from: 䌁, reason: contains not printable characters */
    public android.widget.TextView f2795;

    /* JADX INFO: renamed from: ỽ, reason: contains not printable characters */
    public final java.util.LinkedHashSet<com.google.android.material.datepicker.InterfaceC0652<? super S>> f2788 = new java.util.LinkedHashSet<>();

    /* JADX INFO: renamed from: ވ, reason: contains not printable characters */
    public final java.util.LinkedHashSet<android.view.View.OnClickListener> f2780 = new java.util.LinkedHashSet<>();

    /* JADX INFO: renamed from: ఓ, reason: contains not printable characters */
    public final java.util.LinkedHashSet<android.content.DialogInterface.OnCancelListener> f2781 = new java.util.LinkedHashSet<>();

    /* JADX INFO: renamed from: ᨈ, reason: contains not printable characters */
    public final java.util.LinkedHashSet<android.content.DialogInterface.OnDismissListener> f2785 = new java.util.LinkedHashSet<>();

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ᜩ$ᡋ, reason: contains not printable characters */
    public class ViewOnClickListenerC0625 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0625() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            java.util.Iterator it = com.google.android.material.datepicker.C0624.this.f2780.iterator();
            while (it.hasNext()) {
                ((android.view.View.OnClickListener) it.next()).onClick(view);
            }
            com.google.android.material.datepicker.C0624.this.m1457();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ᜩ$ⰼ, reason: contains not printable characters */
    public class C0626 extends com.google.android.material.datepicker.AbstractC0623<S> {
        public C0626() {
        }

        @Override // com.google.android.material.datepicker.AbstractC0623
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3180(S s) {
            com.google.android.material.datepicker.C0624.this.m3200();
            com.google.android.material.datepicker.C0624.this.f2786.setEnabled(com.google.android.material.datepicker.C0624.this.f2782.m3260());
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ᜩ$Ⲩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0627 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0627() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            java.util.Iterator it = com.google.android.material.datepicker.C0624.this.f2788.iterator();
            while (it.hasNext()) {
                ((com.google.android.material.datepicker.InterfaceC0652) it.next()).m3273(com.google.android.material.datepicker.C0624.this.m3194());
            }
            com.google.android.material.datepicker.C0624.this.m1457();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ᜩ$㷘, reason: contains not printable characters */
    public class ViewOnClickListenerC0628 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0628() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            com.google.android.material.datepicker.C0624.this.f2786.setEnabled(com.google.android.material.datepicker.C0624.this.f2782.m3260());
            com.google.android.material.datepicker.C0624.this.f2793.toggle();
            com.google.android.material.datepicker.C0624 c0624 = com.google.android.material.datepicker.C0624.this;
            c0624.m3195(c0624.f2793);
            com.google.android.material.datepicker.C0624.this.m3199();
        }
    }

    /* JADX INFO: renamed from: ᆜ, reason: contains not printable characters */
    public static long m3181() {
        return com.google.android.material.datepicker.C0648.m3263().f2847;
    }

    /* JADX INFO: renamed from: ᴼ, reason: contains not printable characters */
    public static int m3187(android.content.Context context) {
        android.content.res.Resources resources = context.getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(p012.C0875.f4191);
        int i = com.google.android.material.datepicker.C0648.m3263().f2850;
        return (dimensionPixelOffset * 2) + (resources.getDimensionPixelSize(p012.C0875.f4197) * i) + ((i - 1) * resources.getDimensionPixelOffset(p012.C0875.f4173));
    }

    /* JADX INFO: renamed from: Ⲑ, reason: contains not printable characters */
    public static boolean m3188(android.content.Context context) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(p058.C1344.m6171(context, p012.C0869.f3818, com.google.android.material.datepicker.C0608.class.getCanonicalName()), new int[]{android.R.attr.windowFullscreen});
        boolean z = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return z;
    }

    /* JADX INFO: renamed from: 㧣, reason: contains not printable characters */
    public static android.graphics.drawable.Drawable m3191(android.content.Context context) {
        android.graphics.drawable.StateListDrawable stateListDrawable = new android.graphics.drawable.StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_checked}, p002.C0824.m4338(context, p012.C0877.f4217));
        stateListDrawable.addState(new int[0], p002.C0824.m4338(context, p012.C0877.f4218));
        return stateListDrawable;
    }

    /* JADX INFO: renamed from: 㭓, reason: contains not printable characters */
    public static int m3193(android.content.Context context) {
        android.content.res.Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(p012.C0875.f4186) + resources.getDimensionPixelOffset(p012.C0875.f4188) + resources.getDimensionPixelOffset(p012.C0875.f4174);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(p012.C0875.f4179);
        int i = com.google.android.material.datepicker.C0653.f2855;
        return dimensionPixelSize + dimensionPixelSize2 + (resources.getDimensionPixelSize(p012.C0875.f4194) * i) + ((i - 1) * resources.getDimensionPixelOffset(p012.C0875.f4195)) + resources.getDimensionPixelOffset(p012.C0875.f4196);
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317, android.content.DialogInterface.OnCancelListener
    public final void onCancel(android.content.DialogInterface dialogInterface) {
        java.util.Iterator<android.content.DialogInterface.OnCancelListener> it = this.f2781.iterator();
        while (it.hasNext()) {
            it.next().onCancel(dialogInterface);
        }
        super.onCancel(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(android.content.DialogInterface dialogInterface) {
        java.util.Iterator<android.content.DialogInterface.OnDismissListener> it = this.f2785.iterator();
        while (it.hasNext()) {
            it.next().onDismiss(dialogInterface);
        }
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) m1076();
        if (viewGroup != null) {
            viewGroup.removeAllViews();
        }
        super.onDismiss(dialogInterface);
    }

    /* JADX INFO: renamed from: Ճ, reason: contains not printable characters */
    public final S m3194() {
        return this.f2782.m3254();
    }

    /* JADX INFO: renamed from: ຨ, reason: contains not printable characters */
    public final void m3195(com.google.android.material.internal.CheckableImageButton checkableImageButton) {
        this.f2793.setContentDescription(this.f2793.isChecked() ? checkableImageButton.getContext().getString(p012.C0868.f3789) : checkableImageButton.getContext().getString(p012.C0868.f3793));
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317
    /* JADX INFO: renamed from: ኵ */
    public final android.app.Dialog mo1453(android.os.Bundle bundle) {
        android.app.Dialog dialog = new android.app.Dialog(m1044(), m3197(m1044()));
        android.content.Context context = dialog.getContext();
        this.f2791 = m3188(context);
        int iM6171 = p058.C1344.m6171(context, p012.C0869.f3814, com.google.android.material.datepicker.C0624.class.getCanonicalName());
        p124.C2544 c2544 = new p124.C2544(context, null, p012.C0869.f3818, p012.C0876.f4201);
        this.f2792 = c2544;
        c2544.m9126(context);
        this.f2792.m9113(android.content.res.ColorStateList.valueOf(iM6171));
        this.f2792.m9096(p116.C2415.m8703(dialog.getWindow().getDecorView()));
        return dialog;
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317, androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: Ჯ */
    public void mo1015() {
        this.f2784.m3176();
        super.mo1015();
    }

    /* JADX INFO: renamed from: Ⲍ, reason: contains not printable characters */
    public final void m3196(android.content.Context context) {
        this.f2793.setTag(f2778);
        this.f2793.setImageDrawable(m3191(context));
        this.f2793.setChecked(this.f2794 != 0);
        p116.C2415.m8650(this.f2793, null);
        m3195(this.f2793);
        this.f2793.setOnClickListener(new com.google.android.material.datepicker.C0624.ViewOnClickListenerC0628());
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: Ⲵ */
    public final android.view.View mo1031(android.view.LayoutInflater layoutInflater, android.view.ViewGroup viewGroup, android.os.Bundle bundle) {
        android.view.View viewInflate = layoutInflater.inflate(this.f2791 ? p012.C0867.f3776 : p012.C0867.f3778, viewGroup);
        android.content.Context context = viewInflate.getContext();
        if (this.f2791) {
            viewInflate.findViewById(p012.C0871.f3851).setLayoutParams(new android.widget.LinearLayout.LayoutParams(m3187(context), -2));
        } else {
            android.view.View viewFindViewById = viewInflate.findViewById(p012.C0871.f3854);
            android.view.View viewFindViewById2 = viewInflate.findViewById(p012.C0871.f3851);
            viewFindViewById.setLayoutParams(new android.widget.LinearLayout.LayoutParams(m3187(context), -1));
            viewFindViewById2.setMinimumHeight(m3193(m1044()));
        }
        android.widget.TextView textView = (android.widget.TextView) viewInflate.findViewById(p012.C0871.f3832);
        this.f2795 = textView;
        p116.C2415.m8679(textView, 1);
        this.f2793 = (com.google.android.material.internal.CheckableImageButton) viewInflate.findViewById(p012.C0871.f3844);
        android.widget.TextView textView2 = (android.widget.TextView) viewInflate.findViewById(p012.C0871.f3845);
        java.lang.CharSequence charSequence = this.f2783;
        if (charSequence != null) {
            textView2.setText(charSequence);
        } else {
            textView2.setText(this.f2787);
        }
        m3196(context);
        this.f2786 = (android.widget.Button) viewInflate.findViewById(p012.C0871.f3838);
        if (this.f2782.m3260()) {
            this.f2786.setEnabled(true);
        } else {
            this.f2786.setEnabled(false);
        }
        this.f2786.setTag(f2776);
        this.f2786.setOnClickListener(new com.google.android.material.datepicker.C0624.ViewOnClickListenerC0627());
        android.widget.Button button = (android.widget.Button) viewInflate.findViewById(p012.C0871.f3843);
        button.setTag(f2777);
        button.setOnClickListener(new com.google.android.material.datepicker.C0624.ViewOnClickListenerC0625());
        return viewInflate;
    }

    /* JADX INFO: renamed from: 㙏, reason: contains not printable characters */
    public final int m3197(android.content.Context context) {
        int i = this.f2790;
        return i != 0 ? i : this.f2782.m3258(context);
    }

    /* JADX INFO: renamed from: 㴈, reason: contains not printable characters */
    public java.lang.String m3198() {
        return this.f2782.m3257(m1079());
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317, androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㵑 */
    public final void mo1066(android.os.Bundle bundle) {
        super.mo1066(bundle);
        if (bundle == null) {
            bundle = m997();
        }
        this.f2790 = bundle.getInt("OVERRIDE_THEME_RES_ID");
        this.f2782 = (com.google.android.material.datepicker.InterfaceC0647) bundle.getParcelable("DATE_SELECTOR_KEY");
        this.f2779 = (com.google.android.material.datepicker.C0636) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.f2787 = bundle.getInt("TITLE_TEXT_RES_ID_KEY");
        this.f2783 = bundle.getCharSequence("TITLE_TEXT_KEY");
        this.f2794 = bundle.getInt("INPUT_MODE_KEY");
    }

    /* JADX INFO: renamed from: 㸹, reason: contains not printable characters */
    public final void m3199() {
        this.f2789 = com.google.android.material.datepicker.C0608.m3160(this.f2782, m3197(m1044()), this.f2779);
        this.f2784 = this.f2793.isChecked() ? com.google.android.material.datepicker.C0645.m3252(this.f2782, this.f2779) : this.f2789;
        m3200();
        androidx.fragment.app.AbstractC0274 abstractC0274M1285 = m970().m1285();
        abstractC0274M1285.m1326(p012.C0871.f3851, this.f2784);
        abstractC0274M1285.mo1323();
        this.f2784.m3175(new com.google.android.material.datepicker.C0624.C0626());
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317, androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㽙 */
    public void mo1069() {
        super.mo1069();
        android.view.Window window = m1461().getWindow();
        if (this.f2791) {
            window.setLayout(-1, -1);
            window.setBackgroundDrawable(this.f2792);
        } else {
            window.setLayout(-2, -2);
            int dimensionPixelOffset = m1012().getDimensionPixelOffset(p012.C0875.f4177);
            android.graphics.Rect rect = new android.graphics.Rect(dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset);
            window.setBackgroundDrawable(new android.graphics.drawable.InsetDrawable((android.graphics.drawable.Drawable) this.f2792, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset));
            window.getDecorView().setOnTouchListener(new p130.ViewOnTouchListenerC2575(m1461(), rect));
        }
        m3199();
    }

    @Override // androidx.fragment.app.DialogInterfaceOnCancelListenerC0317, androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㾙 */
    public final void mo1070(android.os.Bundle bundle) {
        super.mo1070(bundle);
        bundle.putInt("OVERRIDE_THEME_RES_ID", this.f2790);
        bundle.putParcelable("DATE_SELECTOR_KEY", this.f2782);
        com.google.android.material.datepicker.C0636.C0637 c0637 = new com.google.android.material.datepicker.C0636.C0637(this.f2779);
        if (this.f2789.m3168() != null) {
            c0637.m3226(this.f2789.m3168().f2847);
        }
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", c0637.m3227());
        bundle.putInt("TITLE_TEXT_RES_ID_KEY", this.f2787);
        bundle.putCharSequence("TITLE_TEXT_KEY", this.f2783);
    }

    /* JADX INFO: renamed from: 䂁, reason: contains not printable characters */
    public final void m3200() {
        java.lang.String strM3198 = m3198();
        this.f2795.setContentDescription(java.lang.String.format(m1083(p012.C0868.f3780), strM3198));
        this.f2795.setText(strM3198);
    }
}
