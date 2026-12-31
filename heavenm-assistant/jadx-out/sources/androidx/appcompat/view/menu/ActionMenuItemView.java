package androidx.appcompat.view.menu;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuItemView extends p141.C2688 implements androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089, android.view.View.OnClickListener, androidx.appcompat.widget.ActionMenuView.InterfaceC0101 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 f235;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f236;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f237;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f238;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.CharSequence f239;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f240;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090.InterfaceC0091 f241;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p141.AbstractViewOnTouchListenerC2734 f242;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f243;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f244;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public androidx.appcompat.view.menu.ActionMenuItemView.AbstractC0065 f245;

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ActionMenuItemView$ᡋ, reason: contains not printable characters */
    public static abstract class AbstractC0065 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract p131.InterfaceC2583 mo229();
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ActionMenuItemView$Ⲩ, reason: contains not printable characters */
    public class C0066 extends p141.AbstractViewOnTouchListenerC2734 {
        public C0066() {
            super(androidx.appcompat.view.menu.ActionMenuItemView.this);
        }

        @Override // p141.AbstractViewOnTouchListenerC2734
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p131.InterfaceC2583 mo230() {
            androidx.appcompat.view.menu.ActionMenuItemView.AbstractC0065 abstractC0065 = androidx.appcompat.view.menu.ActionMenuItemView.this.f245;
            if (abstractC0065 != null) {
                return abstractC0065.mo229();
            }
            return null;
        }

        @Override // p141.AbstractViewOnTouchListenerC2734
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean mo231() {
            p131.InterfaceC2583 interfaceC2583Mo230;
            androidx.appcompat.view.menu.ActionMenuItemView actionMenuItemView = androidx.appcompat.view.menu.ActionMenuItemView.this;
            androidx.appcompat.view.menu.C0090.InterfaceC0091 interfaceC0091 = actionMenuItemView.f241;
            return interfaceC0091 != null && interfaceC0091.mo233(actionMenuItemView.f235) && (interfaceC2583Mo230 = mo230()) != null && interfaceC2583Mo230.mo270();
        }
    }

    public ActionMenuItemView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    public androidx.appcompat.view.menu.C0081 getItemData() {
        return this.f235;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(android.view.View view) {
        androidx.appcompat.view.menu.C0090.InterfaceC0091 interfaceC0091 = this.f241;
        if (interfaceC0091 != null) {
            interfaceC0091.mo233(this.f235);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f240 = m227();
        m222();
    }

    @Override // p141.C2688, android.widget.TextView, android.view.View
    public void onMeasure(int i, int i2) {
        int i3;
        boolean zM225 = m225();
        if (zM225 && (i3 = this.f243) >= 0) {
            super.setPadding(i3, getPaddingTop(), getPaddingRight(), getPaddingBottom());
        }
        super.onMeasure(i, i2);
        int mode = android.view.View.MeasureSpec.getMode(i);
        int size = android.view.View.MeasureSpec.getSize(i);
        int measuredWidth = getMeasuredWidth();
        int iMin = mode == Integer.MIN_VALUE ? java.lang.Math.min(size, this.f236) : this.f236;
        if (mode != 1073741824 && this.f236 > 0 && measuredWidth < iMin) {
            super.onMeasure(android.view.View.MeasureSpec.makeMeasureSpec(iMin, 1073741824), i2);
        }
        if (zM225 || this.f244 == null) {
            return;
        }
        super.setPadding((getMeasuredWidth() - this.f244.getBounds().width()) / 2, getPaddingTop(), getPaddingRight(), getPaddingBottom());
    }

    @Override // android.widget.TextView, android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        super.onRestoreInstanceState(null);
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        p141.AbstractViewOnTouchListenerC2734 abstractViewOnTouchListenerC2734;
        if (this.f235.hasSubMenu() && (abstractViewOnTouchListenerC2734 = this.f242) != null && abstractViewOnTouchListenerC2734.onTouch(this, motionEvent)) {
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setCheckable(boolean z) {
    }

    public void setChecked(boolean z) {
    }

    public void setExpandedFormat(boolean z) {
        if (this.f238 != z) {
            this.f238 = z;
            androidx.appcompat.view.menu.C0081 c0081 = this.f235;
            if (c0081 != null) {
                c0081.m313();
            }
        }
    }

    public void setIcon(android.graphics.drawable.Drawable drawable) {
        this.f244 = drawable;
        if (drawable != null) {
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = drawable.getIntrinsicHeight();
            int i = this.f237;
            if (intrinsicWidth > i) {
                intrinsicHeight = (int) (intrinsicHeight * (i / intrinsicWidth));
                intrinsicWidth = i;
            }
            if (intrinsicHeight > i) {
                intrinsicWidth = (int) (intrinsicWidth * (i / intrinsicHeight));
            } else {
                i = intrinsicHeight;
            }
            drawable.setBounds(0, 0, intrinsicWidth, i);
        }
        setCompoundDrawables(drawable, null, null, null);
        m222();
    }

    public void setItemInvoker(androidx.appcompat.view.menu.C0090.InterfaceC0091 interfaceC0091) {
        this.f241 = interfaceC0091;
    }

    @Override // android.widget.TextView, android.view.View
    public void setPadding(int i, int i2, int i3, int i4) {
        this.f243 = i;
        super.setPadding(i, i2, i3, i4);
    }

    public void setPopupCallback(androidx.appcompat.view.menu.ActionMenuItemView.AbstractC0065 abstractC0065) {
        this.f245 = abstractC0065;
    }

    public void setTitle(java.lang.CharSequence charSequence) {
        this.f239 = charSequence;
        m222();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m222() {
        boolean z = true;
        boolean z2 = !android.text.TextUtils.isEmpty(this.f239);
        if (this.f244 != null && (!this.f235.m322() || (!this.f240 && !this.f238))) {
            z = false;
        }
        boolean z3 = z2 & z;
        setText(z3 ? this.f239 : null);
        java.lang.CharSequence contentDescription = this.f235.getContentDescription();
        if (android.text.TextUtils.isEmpty(contentDescription)) {
            setContentDescription(z3 ? null : this.f235.getTitle());
        } else {
            setContentDescription(contentDescription);
        }
        java.lang.CharSequence tooltipText = this.f235.getTooltipText();
        if (android.text.TextUtils.isEmpty(tooltipText)) {
            p141.C2703.m9633(this, z3 ? null : this.f235.getTitle());
        } else {
            p141.C2703.m9633(this, tooltipText);
        }
    }

    @Override // androidx.appcompat.widget.ActionMenuView.InterfaceC0101
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean mo223() {
        return m225() && this.f235.getIcon() == null;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean mo224() {
        return true;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m225() {
        return !android.text.TextUtils.isEmpty(getText());
    }

    @Override // androidx.appcompat.widget.ActionMenuView.InterfaceC0101
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean mo226() {
        return m225();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m227() {
        android.content.res.Configuration configuration = getContext().getResources().getConfiguration();
        int i = configuration.screenWidthDp;
        int i2 = configuration.screenHeightDp;
        if (i < 480) {
            return (i >= 640 && i2 >= 480) || configuration.orientation == 2;
        }
        return true;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo228(androidx.appcompat.view.menu.C0081 c0081, int i) {
        this.f235 = c0081;
        setIcon(c0081.getIcon());
        setTitle(c0081.m309(this));
        setId(c0081.getItemId());
        setVisibility(c0081.isVisible() ? 0 : 8);
        setEnabled(c0081.isEnabled());
        if (c0081.hasSubMenu() && this.f242 == null) {
            this.f242 = new androidx.appcompat.view.menu.ActionMenuItemView.C0066();
        }
    }

    public ActionMenuItemView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        android.content.res.Resources resources = context.getResources();
        this.f240 = m227();
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8685, i, 0);
        this.f236 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p078.C1691.f8705, 0);
        typedArrayObtainStyledAttributes.recycle();
        this.f237 = (int) ((resources.getDisplayMetrics().density * 32.0f) + 0.5f);
        setOnClickListener(this);
        this.f243 = -1;
        setSaveEnabled(false);
    }
}
