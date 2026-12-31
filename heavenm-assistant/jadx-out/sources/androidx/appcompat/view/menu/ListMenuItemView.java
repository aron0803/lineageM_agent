package androidx.appcompat.view.menu;

/* JADX INFO: loaded from: classes.dex */
public class ListMenuItemView extends android.widget.LinearLayout implements androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089, android.widget.AbsListView.SelectionBoundsAdjuster {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.widget.ImageView f250;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f251;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f252;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f253;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.widget.ImageView f254;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f255;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 f256;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.ImageView f257;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.widget.CheckBox f258;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.widget.TextView f259;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f260;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.widget.RadioButton f261;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f262;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.LayoutInflater f263;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.widget.LinearLayout f264;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.content.Context f265;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.TextView f266;

    public ListMenuItemView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8532);
    }

    private android.view.LayoutInflater getInflater() {
        if (this.f263 == null) {
            this.f263 = android.view.LayoutInflater.from(getContext());
        }
        return this.f263;
    }

    private void setSubMenuArrowVisible(boolean z) {
        android.widget.ImageView imageView = this.f250;
        if (imageView != null) {
            imageView.setVisibility(z ? 0 : 8);
        }
    }

    @Override // android.widget.AbsListView.SelectionBoundsAdjuster
    public void adjustListItemSelectionBounds(android.graphics.Rect rect) {
        android.widget.ImageView imageView = this.f254;
        if (imageView == null || imageView.getVisibility() != 0) {
            return;
        }
        android.widget.LinearLayout.LayoutParams layoutParams = (android.widget.LinearLayout.LayoutParams) this.f254.getLayoutParams();
        rect.top += this.f254.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    public androidx.appcompat.view.menu.C0081 getItemData() {
        return this.f256;
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        p116.C2415.m8717(this, this.f260);
        android.widget.TextView textView = (android.widget.TextView) findViewById(p078.C1687.f8492);
        this.f266 = textView;
        int i = this.f262;
        if (i != -1) {
            textView.setTextAppearance(this.f265, i);
        }
        this.f259 = (android.widget.TextView) findViewById(p078.C1687.f8499);
        android.widget.ImageView imageView = (android.widget.ImageView) findViewById(p078.C1687.f8495);
        this.f250 = imageView;
        if (imageView != null) {
            imageView.setImageDrawable(this.f253);
        }
        this.f254 = (android.widget.ImageView) findViewById(p078.C1687.f8473);
        this.f264 = (android.widget.LinearLayout) findViewById(p078.C1687.f8502);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public void onMeasure(int i, int i2) {
        if (this.f257 != null && this.f255) {
            android.view.ViewGroup.LayoutParams layoutParams = getLayoutParams();
            android.widget.LinearLayout.LayoutParams layoutParams2 = (android.widget.LinearLayout.LayoutParams) this.f257.getLayoutParams();
            int i3 = layoutParams.height;
            if (i3 > 0 && layoutParams2.width <= 0) {
                layoutParams2.width = i3;
            }
        }
        super.onMeasure(i, i2);
    }

    public void setCheckable(boolean z) {
        android.widget.CompoundButton compoundButton;
        android.view.View view;
        if (!z && this.f261 == null && this.f258 == null) {
            return;
        }
        if (this.f256.m326()) {
            if (this.f261 == null) {
                m238();
            }
            compoundButton = this.f261;
            view = this.f258;
        } else {
            if (this.f258 == null) {
                m239();
            }
            compoundButton = this.f258;
            view = this.f261;
        }
        if (z) {
            compoundButton.setChecked(this.f256.isChecked());
            if (compoundButton.getVisibility() != 0) {
                compoundButton.setVisibility(0);
            }
            if (view == null || view.getVisibility() == 8) {
                return;
            }
            view.setVisibility(8);
            return;
        }
        android.widget.CheckBox checkBox = this.f258;
        if (checkBox != null) {
            checkBox.setVisibility(8);
        }
        android.widget.RadioButton radioButton = this.f261;
        if (radioButton != null) {
            radioButton.setVisibility(8);
        }
    }

    public void setChecked(boolean z) {
        android.widget.CompoundButton compoundButton;
        if (this.f256.m326()) {
            if (this.f261 == null) {
                m238();
            }
            compoundButton = this.f261;
        } else {
            if (this.f258 == null) {
                m239();
            }
            compoundButton = this.f258;
        }
        compoundButton.setChecked(z);
    }

    public void setForceShowIcon(boolean z) {
        this.f252 = z;
        this.f255 = z;
    }

    public void setGroupDividerEnabled(boolean z) {
        android.widget.ImageView imageView = this.f254;
        if (imageView != null) {
            imageView.setVisibility((this.f251 || !z) ? 8 : 0);
        }
    }

    public void setIcon(android.graphics.drawable.Drawable drawable) {
        boolean z = this.f256.m302() || this.f252;
        if (z || this.f255) {
            android.widget.ImageView imageView = this.f257;
            if (imageView == null && drawable == null && !this.f255) {
                return;
            }
            if (imageView == null) {
                m236();
            }
            if (drawable == null && !this.f255) {
                this.f257.setVisibility(8);
                return;
            }
            android.widget.ImageView imageView2 = this.f257;
            if (!z) {
                drawable = null;
            }
            imageView2.setImageDrawable(drawable);
            if (this.f257.getVisibility() != 0) {
                this.f257.setVisibility(0);
            }
        }
    }

    public void setTitle(java.lang.CharSequence charSequence) {
        if (charSequence == null) {
            if (this.f266.getVisibility() != 8) {
                this.f266.setVisibility(8);
            }
        } else {
            this.f266.setText(charSequence);
            if (this.f266.getVisibility() != 0) {
                this.f266.setVisibility(0);
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m234(boolean z, char c) {
        int i = (z && this.f256.m327()) ? 0 : 8;
        if (i == 0) {
            this.f259.setText(this.f256.m303());
        }
        if (this.f259.getVisibility() != i) {
            this.f259.setVisibility(i);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m235(android.view.View view, int i) {
        android.widget.LinearLayout linearLayout = this.f264;
        if (linearLayout != null) {
            linearLayout.addView(view, i);
        } else {
            addView(view, i);
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    /* JADX INFO: renamed from: ⰼ */
    public boolean mo224() {
        return false;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m236() {
        android.widget.ImageView imageView = (android.widget.ImageView) getInflater().inflate(p078.C1689.f8554, (android.view.ViewGroup) this, false);
        this.f257 = imageView;
        m235(imageView, 0);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m237(android.view.View view) {
        m235(view, -1);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m238() {
        android.widget.RadioButton radioButton = (android.widget.RadioButton) getInflater().inflate(p078.C1689.f8563, (android.view.ViewGroup) this, false);
        this.f261 = radioButton;
        m237(radioButton);
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    /* JADX INFO: renamed from: 㷘 */
    public void mo228(androidx.appcompat.view.menu.C0081 c0081, int i) {
        this.f256 = c0081;
        setVisibility(c0081.isVisible() ? 0 : 8);
        setTitle(c0081.m309(this));
        setCheckable(c0081.isCheckable());
        m234(c0081.m327(), c0081.m319());
        setIcon(c0081.getIcon());
        setEnabled(c0081.isEnabled());
        setSubMenuArrowVisible(c0081.hasSubMenu());
        setContentDescription(c0081.getContentDescription());
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m239() {
        android.widget.CheckBox checkBox = (android.widget.CheckBox) getInflater().inflate(p078.C1689.f8550, (android.view.ViewGroup) this, false);
        this.f258 = checkBox;
        m237(checkBox);
    }

    public ListMenuItemView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet);
        p141.C2689 c2689M9561 = p141.C2689.m9561(getContext(), attributeSet, p078.C1691.f8714, i, 0);
        this.f260 = c2689M9561.m9576(p078.C1691.f8673);
        this.f262 = c2689M9561.m9569(p078.C1691.f8654, -1);
        this.f255 = c2689M9561.m9574(p078.C1691.f8757, false);
        this.f265 = context;
        this.f253 = c2689M9561.m9576(p078.C1691.f8767);
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(null, new int[]{android.R.attr.divider}, p078.C1688.f8548, 0);
        this.f251 = typedArrayObtainStyledAttributes.hasValue(0);
        c2689M9561.m9573();
        typedArrayObtainStyledAttributes.recycle();
    }
}
