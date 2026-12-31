package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class Toolbar extends android.view.ViewGroup {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public java.lang.CharSequence f633;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.CharSequence f634;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public java.lang.CharSequence f635;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f636;

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final java.lang.Runnable f637;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090.InterfaceC0092 f638;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f639;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public boolean f640;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0158 f641;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int f642;

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150 f643;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f644;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final p116.C2399 f645;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.widget.ImageButton f646;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f647;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionMenuView f648;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final androidx.appcompat.widget.ActionMenuView.InterfaceC0103 f649;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int f650;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f651;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.TextView f652;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.widget.ImageView f653;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int f654;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f655;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean f656;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public androidx.appcompat.widget.Toolbar.C0140 f657;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final int[] f658;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int f659;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public java.util.ArrayList<android.view.MenuItem> f660;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f661;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public p141.C2704 f662;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.content.Context f663;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final java.util.ArrayList<android.view.View> f664;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.widget.TextView f665;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public android.content.res.ColorStateList f666;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f667;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final java.util.ArrayList<android.view.View> f668;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f669;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.view.View f670;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f671;

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean f672;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.content.res.ColorStateList f673;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.ImageButton f674;

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$ᡋ, reason: contains not printable characters */
    public class RunnableC0134 implements java.lang.Runnable {
        public RunnableC0134() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.appcompat.widget.Toolbar.this.m569();
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$ⰼ, reason: contains not printable characters */
    public class ViewOnClickListenerC0135 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0135() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            androidx.appcompat.widget.Toolbar.this.m571();
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$ⱍ, reason: contains not printable characters */
    public interface InterfaceC0136 {
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$Ⲩ, reason: contains not printable characters */
    public class C0137 implements androidx.appcompat.widget.ActionMenuView.InterfaceC0103 {
        public C0137() {
        }

        @Override // androidx.appcompat.widget.ActionMenuView.InterfaceC0103
        public boolean onMenuItemClick(android.view.MenuItem menuItem) {
            if (androidx.appcompat.widget.Toolbar.this.f645.m8618(menuItem)) {
                return true;
            }
            androidx.appcompat.widget.Toolbar.this.getClass();
            return false;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$㷘, reason: contains not printable characters */
    public class C0140 implements androidx.appcompat.view.menu.InterfaceC0069 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.appcompat.view.menu.C0090 f680;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.appcompat.view.menu.C0081 f681;

        public C0140() {
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: ᜩ */
        public boolean mo254(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
            android.view.KeyEvent.Callback callback = androidx.appcompat.widget.Toolbar.this.f670;
            if (callback instanceof p114.InterfaceC2371) {
                ((p114.InterfaceC2371) callback).onActionViewCollapsed();
            }
            androidx.appcompat.widget.Toolbar toolbar = androidx.appcompat.widget.Toolbar.this;
            toolbar.removeView(toolbar.f670);
            androidx.appcompat.widget.Toolbar toolbar2 = androidx.appcompat.widget.Toolbar.this;
            toolbar2.removeView(toolbar2.f646);
            androidx.appcompat.widget.Toolbar toolbar3 = androidx.appcompat.widget.Toolbar.this;
            toolbar3.f670 = null;
            toolbar3.m551();
            this.f681 = null;
            androidx.appcompat.widget.Toolbar.this.requestLayout();
            c0081.m306(false);
            return true;
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: ᡋ */
        public void mo255(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090) {
            androidx.appcompat.view.menu.C0081 c0081;
            androidx.appcompat.view.menu.C0090 c0091 = this.f680;
            if (c0091 != null && (c0081 = this.f681) != null) {
                c0091.mo337(c0081);
            }
            this.f680 = c0090;
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: ⱍ */
        public void mo256(boolean z) {
            if (this.f681 != null) {
                androidx.appcompat.view.menu.C0090 c0090 = this.f680;
                if (c0090 != null) {
                    int size = c0090.size();
                    for (int i = 0; i < size; i++) {
                        if (this.f680.getItem(i) == this.f681) {
                            return;
                        }
                    }
                }
                mo254(this.f680, this.f681);
            }
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: Ⲩ */
        public void mo257(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: 㫗 */
        public boolean mo258() {
            return false;
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: 㷘 */
        public boolean mo260(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069
        /* JADX INFO: renamed from: 䅮 */
        public boolean mo261(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
            androidx.appcompat.widget.Toolbar.this.m558();
            android.view.ViewParent parent = androidx.appcompat.widget.Toolbar.this.f646.getParent();
            androidx.appcompat.widget.Toolbar toolbar = androidx.appcompat.widget.Toolbar.this;
            if (parent != toolbar) {
                if (parent instanceof android.view.ViewGroup) {
                    ((android.view.ViewGroup) parent).removeView(toolbar.f646);
                }
                androidx.appcompat.widget.Toolbar toolbar2 = androidx.appcompat.widget.Toolbar.this;
                toolbar2.addView(toolbar2.f646);
            }
            androidx.appcompat.widget.Toolbar.this.f670 = c0081.getActionView();
            this.f681 = c0081;
            android.view.ViewParent parent2 = androidx.appcompat.widget.Toolbar.this.f670.getParent();
            androidx.appcompat.widget.Toolbar toolbar3 = androidx.appcompat.widget.Toolbar.this;
            if (parent2 != toolbar3) {
                if (parent2 instanceof android.view.ViewGroup) {
                    ((android.view.ViewGroup) parent2).removeView(toolbar3.f670);
                }
                androidx.appcompat.widget.Toolbar.C0141 c0141GenerateDefaultLayoutParams = androidx.appcompat.widget.Toolbar.this.generateDefaultLayoutParams();
                androidx.appcompat.widget.Toolbar toolbar4 = androidx.appcompat.widget.Toolbar.this;
                c0141GenerateDefaultLayoutParams.f10632 = (toolbar4.f644 & 112) | 8388611;
                c0141GenerateDefaultLayoutParams.f683 = 2;
                toolbar4.f670.setLayoutParams(c0141GenerateDefaultLayoutParams);
                androidx.appcompat.widget.Toolbar toolbar5 = androidx.appcompat.widget.Toolbar.this;
                toolbar5.addView(toolbar5.f670);
            }
            androidx.appcompat.widget.Toolbar.this.m557();
            androidx.appcompat.widget.Toolbar.this.requestLayout();
            c0081.m306(true);
            android.view.KeyEvent.Callback callback = androidx.appcompat.widget.Toolbar.this.f670;
            if (callback instanceof p114.InterfaceC2371) {
                ((p114.InterfaceC2371) callback).onActionViewExpanded();
            }
            return true;
        }
    }

    public Toolbar(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8526);
    }

    private java.util.ArrayList<android.view.MenuItem> getCurrentMenuItems() {
        java.util.ArrayList<android.view.MenuItem> arrayList = new java.util.ArrayList<>();
        android.view.Menu menu = getMenu();
        for (int i = 0; i < menu.size(); i++) {
            arrayList.add(menu.getItem(i));
        }
        return arrayList;
    }

    private android.view.MenuInflater getMenuInflater() {
        return new p114.C2375(getContext());
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return super.checkLayoutParams(layoutParams) && (layoutParams instanceof androidx.appcompat.widget.Toolbar.C0141);
    }

    public java.lang.CharSequence getCollapseContentDescription() {
        android.widget.ImageButton imageButton = this.f646;
        if (imageButton != null) {
            return imageButton.getContentDescription();
        }
        return null;
    }

    public android.graphics.drawable.Drawable getCollapseIcon() {
        android.widget.ImageButton imageButton = this.f646;
        if (imageButton != null) {
            return imageButton.getDrawable();
        }
        return null;
    }

    public int getContentInsetEnd() {
        p141.C2704 c2704 = this.f662;
        if (c2704 != null) {
            return c2704.m9637();
        }
        return 0;
    }

    public int getContentInsetEndWithActions() {
        int i = this.f654;
        return i != Integer.MIN_VALUE ? i : getContentInsetEnd();
    }

    public int getContentInsetLeft() {
        p141.C2704 c2704 = this.f662;
        if (c2704 != null) {
            return c2704.m9634();
        }
        return 0;
    }

    public int getContentInsetRight() {
        p141.C2704 c2704 = this.f662;
        if (c2704 != null) {
            return c2704.m9635();
        }
        return 0;
    }

    public int getContentInsetStart() {
        p141.C2704 c2704 = this.f662;
        if (c2704 != null) {
            return c2704.m9639();
        }
        return 0;
    }

    public int getContentInsetStartWithNavigation() {
        int i = this.f650;
        return i != Integer.MIN_VALUE ? i : getContentInsetStart();
    }

    public int getCurrentContentInsetEnd() {
        androidx.appcompat.view.menu.C0090 c0090M440;
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        return (actionMenuView == null || (c0090M440 = actionMenuView.m440()) == null || !c0090M440.hasVisibleItems()) ? getContentInsetEnd() : java.lang.Math.max(getContentInsetEnd(), java.lang.Math.max(this.f654, 0));
    }

    public int getCurrentContentInsetLeft() {
        return p116.C2415.m8647(this) == 1 ? getCurrentContentInsetEnd() : getCurrentContentInsetStart();
    }

    public int getCurrentContentInsetRight() {
        return p116.C2415.m8647(this) == 1 ? getCurrentContentInsetStart() : getCurrentContentInsetEnd();
    }

    public int getCurrentContentInsetStart() {
        return getNavigationIcon() != null ? java.lang.Math.max(getContentInsetStart(), java.lang.Math.max(this.f650, 0)) : getContentInsetStart();
    }

    public android.graphics.drawable.Drawable getLogo() {
        android.widget.ImageView imageView = this.f653;
        if (imageView != null) {
            return imageView.getDrawable();
        }
        return null;
    }

    public java.lang.CharSequence getLogoDescription() {
        android.widget.ImageView imageView = this.f653;
        if (imageView != null) {
            return imageView.getContentDescription();
        }
        return null;
    }

    public android.view.Menu getMenu() {
        m567();
        return this.f648.getMenu();
    }

    public android.view.View getNavButtonView() {
        return this.f674;
    }

    public java.lang.CharSequence getNavigationContentDescription() {
        android.widget.ImageButton imageButton = this.f674;
        if (imageButton != null) {
            return imageButton.getContentDescription();
        }
        return null;
    }

    public android.graphics.drawable.Drawable getNavigationIcon() {
        android.widget.ImageButton imageButton = this.f674;
        if (imageButton != null) {
            return imageButton.getDrawable();
        }
        return null;
    }

    public androidx.appcompat.widget.C0150 getOuterActionMenuPresenter() {
        return this.f643;
    }

    public android.graphics.drawable.Drawable getOverflowIcon() {
        m567();
        return this.f648.getOverflowIcon();
    }

    public android.content.Context getPopupContext() {
        return this.f663;
    }

    public int getPopupTheme() {
        return this.f667;
    }

    public java.lang.CharSequence getSubtitle() {
        return this.f633;
    }

    public final android.widget.TextView getSubtitleTextView() {
        return this.f665;
    }

    public java.lang.CharSequence getTitle() {
        return this.f635;
    }

    public int getTitleMarginBottom() {
        return this.f659;
    }

    public int getTitleMarginEnd() {
        return this.f639;
    }

    public int getTitleMarginStart() {
        return this.f669;
    }

    public int getTitleMarginTop() {
        return this.f655;
    }

    public final android.widget.TextView getTitleTextView() {
        return this.f652;
    }

    public p141.InterfaceC2750 getWrapper() {
        if (this.f641 == null) {
            this.f641 = new androidx.appcompat.widget.C0158(this, true);
        }
        return this.f641;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this.f637);
    }

    @Override // android.view.View
    public boolean onHoverEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.f656 = false;
        }
        if (!this.f656) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.f656 = true;
            }
        }
        if (actionMasked == 10 || actionMasked == 3) {
            this.f656 = false;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0280  */
    /* JADX WARN: Code duplicated, block: B:102:0x0283  */
    /* JADX WARN: Code duplicated, block: B:105:0x0297 A[LOOP:0: B:104:0x0295->B:105:0x0297, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:108:0x02b5 A[LOOP:1: B:107:0x02b3->B:108:0x02b5, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:112:0x02dd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:113:0x02df  */
    /* JADX WARN: Code duplicated, block: B:114:0x02e3  */
    /* JADX WARN: Code duplicated, block: B:117:0x02ec A[LOOP:2: B:116:0x02ea->B:117:0x02ec, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:19:0x0060 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x0062  */
    /* JADX WARN: Code duplicated, block: B:21:0x0069  */
    /* JADX WARN: Code duplicated, block: B:24:0x0077 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x0079  */
    /* JADX WARN: Code duplicated, block: B:26:0x0080  */
    /* JADX WARN: Code duplicated, block: B:29:0x00b4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:30:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:31:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:34:0x00cb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:36:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:39:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:40:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:42:0x0104  */
    /* JADX WARN: Code duplicated, block: B:43:0x011d  */
    /* JADX WARN: Code duplicated, block: B:48:0x0127 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:49:0x0129  */
    /* JADX WARN: Code duplicated, block: B:50:0x012c  */
    /* JADX WARN: Code duplicated, block: B:52:0x0130  */
    /* JADX WARN: Code duplicated, block: B:53:0x0133  */
    /* JADX WARN: Code duplicated, block: B:56:0x0145  */
    /* JADX WARN: Code duplicated, block: B:58:0x014d A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:65:0x0166  */
    /* JADX WARN: Code duplicated, block: B:67:0x016a  */
    /* JADX WARN: Code duplicated, block: B:69:0x017d  */
    /* JADX WARN: Code duplicated, block: B:70:0x0180  */
    /* JADX WARN: Code duplicated, block: B:72:0x018c  */
    /* JADX WARN: Code duplicated, block: B:74:0x0198  */
    /* JADX WARN: Code duplicated, block: B:75:0x01a2  */
    /* JADX WARN: Code duplicated, block: B:77:0x01af A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:78:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:79:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:82:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:83:0x01eb  */
    /* JADX WARN: Code duplicated, block: B:85:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:86:0x0212  */
    /* JADX WARN: Code duplicated, block: B:88:0x0215  */
    /* JADX WARN: Code duplicated, block: B:90:0x021e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:91:0x0220  */
    /* JADX WARN: Code duplicated, block: B:93:0x0224  */
    /* JADX WARN: Code duplicated, block: B:96:0x0238  */
    /* JADX WARN: Code duplicated, block: B:97:0x025b  */
    /* JADX WARN: Code duplicated, block: B:99:0x025e  */
    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int iM536;
        int iM553;
        int iMax;
        int iMin;
        boolean zM534;
        boolean zM535;
        int measuredHeight;
        android.widget.TextView textView;
        android.widget.TextView textView2;
        androidx.appcompat.widget.Toolbar.C0141 c0141;
        androidx.appcompat.widget.Toolbar.C0141 c0142;
        int i5;
        boolean z2;
        int i6;
        int i7;
        int paddingTop;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int iMax2;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int size;
        int iM537;
        int i20;
        int size2;
        int i21;
        int i22;
        int i23;
        int size3;
        boolean z3 = p116.C2415.m8647(this) == 1;
        int width = getWidth();
        int height = getHeight();
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int paddingTop2 = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int i24 = width - paddingRight;
        int[] iArr = this.f658;
        iArr[1] = 0;
        iArr[0] = 0;
        int iM8645 = p116.C2415.m8645(this);
        int iMin2 = iM8645 >= 0 ? java.lang.Math.min(iM8645, i4 - i2) : 0;
        if (m534(this.f674)) {
            if (z3) {
                iM553 = m553(this.f674, i24, iArr, iMin2);
                iM536 = paddingLeft;
            } else {
                iM536 = m536(this.f674, paddingLeft, iArr, iMin2);
            }
            if (m534(this.f646)) {
                if (z3) {
                    iM553 = m553(this.f646, iM553, iArr, iMin2);
                } else {
                    iM536 = m536(this.f646, iM536, iArr, iMin2);
                }
            }
            if (m534(this.f648)) {
                if (z3) {
                    iM536 = m536(this.f648, iM536, iArr, iMin2);
                } else {
                    iM553 = m553(this.f648, iM553, iArr, iMin2);
                }
            }
            int currentContentInsetLeft = getCurrentContentInsetLeft();
            int currentContentInsetRight = getCurrentContentInsetRight();
            iArr[0] = java.lang.Math.max(0, currentContentInsetLeft - iM536);
            iArr[1] = java.lang.Math.max(0, currentContentInsetRight - (i24 - iM553));
            iMax = java.lang.Math.max(iM536, currentContentInsetLeft);
            iMin = java.lang.Math.min(iM553, i24 - currentContentInsetRight);
            if (m534(this.f670)) {
                if (z3) {
                    iMin = m553(this.f670, iMin, iArr, iMin2);
                } else {
                    iMax = m536(this.f670, iMax, iArr, iMin2);
                }
            }
            if (m534(this.f653)) {
                if (z3) {
                    iMin = m553(this.f653, iMin, iArr, iMin2);
                } else {
                    iMax = m536(this.f653, iMax, iArr, iMin2);
                }
            }
            zM534 = m534(this.f652);
            zM535 = m534(this.f665);
            if (zM534) {
                androidx.appcompat.widget.Toolbar.C0141 c0143 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                measuredHeight = ((android.view.ViewGroup.MarginLayoutParams) c0143).bottomMargin + ((android.view.ViewGroup.MarginLayoutParams) c0143).topMargin + this.f652.getMeasuredHeight();
            } else {
                measuredHeight = 0;
            }
            if (zM535) {
                androidx.appcompat.widget.Toolbar.C0141 c0144 = (androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams();
                measuredHeight += ((android.view.ViewGroup.MarginLayoutParams) c0144).topMargin + this.f665.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0144).bottomMargin;
            }
            if (!zM534 || zM535) {
                if (zM534) {
                    textView = this.f652;
                } else {
                    textView = this.f665;
                }
                if (zM535) {
                    textView2 = this.f665;
                } else {
                    textView2 = this.f652;
                }
                c0141 = (androidx.appcompat.widget.Toolbar.C0141) textView.getLayoutParams();
                c0142 = (androidx.appcompat.widget.Toolbar.C0141) textView2.getLayoutParams();
                i5 = measuredHeight;
                z2 = (!zM534 && this.f652.getMeasuredWidth() > 0) || (zM535 && this.f665.getMeasuredWidth() > 0);
                i6 = this.f642 & 112;
                i7 = iMax;
                if (i6 == 48) {
                    paddingTop = getPaddingTop() + ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin + this.f655;
                } else if (i6 != 80) {
                    iMax2 = (((height - paddingTop2) - paddingBottom) - i5) / 2;
                    i15 = ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin;
                    i16 = this.f655;
                    if (iMax2 < i15 + i16) {
                        iMax2 = i15 + i16;
                    } else {
                        i17 = (((height - paddingBottom) - i5) - iMax2) - paddingTop2;
                        i18 = ((android.view.ViewGroup.MarginLayoutParams) c0141).bottomMargin;
                        i19 = this.f659;
                        if (i17 < i18 + i19) {
                            iMax2 = java.lang.Math.max(0, iMax2 - ((((android.view.ViewGroup.MarginLayoutParams) c0142).bottomMargin + i19) - i17));
                        }
                    }
                    paddingTop = paddingTop2 + iMax2;
                } else {
                    paddingTop = (((height - paddingBottom) - ((android.view.ViewGroup.MarginLayoutParams) c0142).bottomMargin) - this.f659) - i5;
                }
                if (z3) {
                    if (z2) {
                        i12 = this.f669;
                    } else {
                        i12 = 0;
                    }
                    int i25 = i12 - iArr[1];
                    iMin -= java.lang.Math.max(0, i25);
                    iArr[1] = java.lang.Math.max(0, -i25);
                    if (zM534) {
                        androidx.appcompat.widget.Toolbar.C0141 c0145 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                        int measuredWidth = iMin - this.f652.getMeasuredWidth();
                        int measuredHeight2 = this.f652.getMeasuredHeight() + paddingTop;
                        this.f652.layout(measuredWidth, paddingTop, iMin, measuredHeight2);
                        i13 = measuredWidth - this.f639;
                        paddingTop = measuredHeight2 + ((android.view.ViewGroup.MarginLayoutParams) c0145).bottomMargin;
                    } else {
                        i13 = iMin;
                    }
                    if (zM535) {
                        int i26 = paddingTop + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams())).topMargin;
                        this.f665.layout(iMin - this.f665.getMeasuredWidth(), i26, iMin, this.f665.getMeasuredHeight() + i26);
                        i14 = iMin - this.f639;
                    } else {
                        i14 = iMin;
                    }
                    if (z2) {
                        iMin = java.lang.Math.min(i13, i14);
                    }
                    iMax = i7;
                    i9 = 0;
                } else {
                    if (z2) {
                        i8 = this.f669;
                    } else {
                        i8 = 0;
                    }
                    i9 = 0;
                    int i27 = i8 - iArr[0];
                    iMax = i7 + java.lang.Math.max(0, i27);
                    iArr[0] = java.lang.Math.max(0, -i27);
                    if (zM534) {
                        androidx.appcompat.widget.Toolbar.C0141 c0146 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                        int measuredWidth2 = this.f652.getMeasuredWidth() + iMax;
                        int measuredHeight3 = this.f652.getMeasuredHeight() + paddingTop;
                        this.f652.layout(iMax, paddingTop, measuredWidth2, measuredHeight3);
                        i10 = measuredWidth2 + this.f639;
                        paddingTop = measuredHeight3 + ((android.view.ViewGroup.MarginLayoutParams) c0146).bottomMargin;
                    } else {
                        i10 = iMax;
                    }
                    if (zM535) {
                        int i28 = paddingTop + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams())).topMargin;
                        int measuredWidth3 = this.f665.getMeasuredWidth() + iMax;
                        this.f665.layout(iMax, i28, measuredWidth3, this.f665.getMeasuredHeight() + i28);
                        i11 = measuredWidth3 + this.f639;
                    } else {
                        i11 = iMax;
                    }
                    if (z2) {
                        iMax = java.lang.Math.max(i10, i11);
                    }
                }
            } else {
                i9 = 0;
            }
            m544(this.f668, 3);
            size = this.f668.size();
            iM537 = iMax;
            for (i20 = i9; i20 < size; i20++) {
                iM537 = m536(this.f668.get(i20), iM537, iArr, iMin2);
            }
            m544(this.f668, 5);
            size2 = this.f668.size();
            for (i21 = i9; i21 < size2; i21++) {
                iMin = m553(this.f668.get(i21), iMin, iArr, iMin2);
            }
            m544(this.f668, 1);
            int iM559 = m559(this.f668, iArr);
            i22 = (paddingLeft + (((width - paddingLeft) - paddingRight) / 2)) - (iM559 / 2);
            i23 = iM559 + i22;
            if (i22 >= iM537) {
                if (i23 > iMin) {
                    iM537 = i22 - (i23 - iMin);
                } else {
                    iM537 = i22;
                }
            }
            size3 = this.f668.size();
            while (i9 < size3) {
                iM537 = m536(this.f668.get(i9), iM537, iArr, iMin2);
                i9++;
            }
            this.f668.clear();
        }
        iM536 = paddingLeft;
        iM553 = i24;
        if (m534(this.f646)) {
            if (z3) {
                iM553 = m553(this.f646, iM553, iArr, iMin2);
            } else {
                iM536 = m536(this.f646, iM536, iArr, iMin2);
            }
        }
        if (m534(this.f648)) {
            if (z3) {
                iM536 = m536(this.f648, iM536, iArr, iMin2);
            } else {
                iM553 = m553(this.f648, iM553, iArr, iMin2);
            }
        }
        int currentContentInsetLeft2 = getCurrentContentInsetLeft();
        int currentContentInsetRight2 = getCurrentContentInsetRight();
        iArr[0] = java.lang.Math.max(0, currentContentInsetLeft2 - iM536);
        iArr[1] = java.lang.Math.max(0, currentContentInsetRight2 - (i24 - iM553));
        iMax = java.lang.Math.max(iM536, currentContentInsetLeft2);
        iMin = java.lang.Math.min(iM553, i24 - currentContentInsetRight2);
        if (m534(this.f670)) {
            if (z3) {
                iMin = m553(this.f670, iMin, iArr, iMin2);
            } else {
                iMax = m536(this.f670, iMax, iArr, iMin2);
            }
        }
        if (m534(this.f653)) {
            if (z3) {
                iMin = m553(this.f653, iMin, iArr, iMin2);
            } else {
                iMax = m536(this.f653, iMax, iArr, iMin2);
            }
        }
        zM534 = m534(this.f652);
        zM535 = m534(this.f665);
        if (zM534) {
            androidx.appcompat.widget.Toolbar.C0141 c0147 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
            measuredHeight = ((android.view.ViewGroup.MarginLayoutParams) c0147).bottomMargin + ((android.view.ViewGroup.MarginLayoutParams) c0147).topMargin + this.f652.getMeasuredHeight();
        } else {
            measuredHeight = 0;
        }
        if (zM535) {
            androidx.appcompat.widget.Toolbar.C0141 c0148 = (androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams();
            measuredHeight += ((android.view.ViewGroup.MarginLayoutParams) c0148).topMargin + this.f665.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0148).bottomMargin;
        }
        if (zM534) {
            if (zM534) {
                textView = this.f652;
            } else {
                textView = this.f665;
            }
            if (zM535) {
                textView2 = this.f665;
            } else {
                textView2 = this.f652;
            }
            c0141 = (androidx.appcompat.widget.Toolbar.C0141) textView.getLayoutParams();
            c0142 = (androidx.appcompat.widget.Toolbar.C0141) textView2.getLayoutParams();
            i5 = measuredHeight;
            if (zM534) {
            }
            i6 = this.f642 & 112;
            i7 = iMax;
            if (i6 == 48) {
                paddingTop = getPaddingTop() + ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin + this.f655;
            } else if (i6 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - i5) / 2;
                i15 = ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin;
                i16 = this.f655;
                if (iMax2 < i15 + i16) {
                    iMax2 = i15 + i16;
                } else {
                    i17 = (((height - paddingBottom) - i5) - iMax2) - paddingTop2;
                    i18 = ((android.view.ViewGroup.MarginLayoutParams) c0141).bottomMargin;
                    i19 = this.f659;
                    if (i17 < i18 + i19) {
                        iMax2 = java.lang.Math.max(0, iMax2 - ((((android.view.ViewGroup.MarginLayoutParams) c0142).bottomMargin + i19) - i17));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((android.view.ViewGroup.MarginLayoutParams) c0142).bottomMargin) - this.f659) - i5;
            }
            if (z3) {
                if (z2) {
                    i12 = this.f669;
                } else {
                    i12 = 0;
                }
                int i29 = i12 - iArr[1];
                iMin -= java.lang.Math.max(0, i29);
                iArr[1] = java.lang.Math.max(0, -i29);
                if (zM534) {
                    androidx.appcompat.widget.Toolbar.C0141 c0149 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                    int measuredWidth4 = iMin - this.f652.getMeasuredWidth();
                    int measuredHeight4 = this.f652.getMeasuredHeight() + paddingTop;
                    this.f652.layout(measuredWidth4, paddingTop, iMin, measuredHeight4);
                    i13 = measuredWidth4 - this.f639;
                    paddingTop = measuredHeight4 + ((android.view.ViewGroup.MarginLayoutParams) c0149).bottomMargin;
                } else {
                    i13 = iMin;
                }
                if (zM535) {
                    int i210 = paddingTop + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams())).topMargin;
                    this.f665.layout(iMin - this.f665.getMeasuredWidth(), i210, iMin, this.f665.getMeasuredHeight() + i210);
                    i14 = iMin - this.f639;
                } else {
                    i14 = iMin;
                }
                if (z2) {
                    iMin = java.lang.Math.min(i13, i14);
                }
                iMax = i7;
                i9 = 0;
            } else {
                if (z2) {
                    i8 = this.f669;
                } else {
                    i8 = 0;
                }
                i9 = 0;
                int i211 = i8 - iArr[0];
                iMax = i7 + java.lang.Math.max(0, i211);
                iArr[0] = java.lang.Math.max(0, -i211);
                if (zM534) {
                    androidx.appcompat.widget.Toolbar.C0141 c01410 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                    int measuredWidth5 = this.f652.getMeasuredWidth() + iMax;
                    int measuredHeight5 = this.f652.getMeasuredHeight() + paddingTop;
                    this.f652.layout(iMax, paddingTop, measuredWidth5, measuredHeight5);
                    i10 = measuredWidth5 + this.f639;
                    paddingTop = measuredHeight5 + ((android.view.ViewGroup.MarginLayoutParams) c01410).bottomMargin;
                } else {
                    i10 = iMax;
                }
                if (zM535) {
                    int i212 = paddingTop + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams())).topMargin;
                    int measuredWidth6 = this.f665.getMeasuredWidth() + iMax;
                    this.f665.layout(iMax, i212, measuredWidth6, this.f665.getMeasuredHeight() + i212);
                    i11 = measuredWidth6 + this.f639;
                } else {
                    i11 = iMax;
                }
                if (z2) {
                    iMax = java.lang.Math.max(i10, i11);
                }
            }
        } else {
            if (zM534) {
                textView = this.f652;
            } else {
                textView = this.f665;
            }
            if (zM535) {
                textView2 = this.f665;
            } else {
                textView2 = this.f652;
            }
            c0141 = (androidx.appcompat.widget.Toolbar.C0141) textView.getLayoutParams();
            c0142 = (androidx.appcompat.widget.Toolbar.C0141) textView2.getLayoutParams();
            i5 = measuredHeight;
            if (zM534) {
            }
            i6 = this.f642 & 112;
            i7 = iMax;
            if (i6 == 48) {
                paddingTop = getPaddingTop() + ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin + this.f655;
            } else if (i6 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - i5) / 2;
                i15 = ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin;
                i16 = this.f655;
                if (iMax2 < i15 + i16) {
                    iMax2 = i15 + i16;
                } else {
                    i17 = (((height - paddingBottom) - i5) - iMax2) - paddingTop2;
                    i18 = ((android.view.ViewGroup.MarginLayoutParams) c0141).bottomMargin;
                    i19 = this.f659;
                    if (i17 < i18 + i19) {
                        iMax2 = java.lang.Math.max(0, iMax2 - ((((android.view.ViewGroup.MarginLayoutParams) c0142).bottomMargin + i19) - i17));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((android.view.ViewGroup.MarginLayoutParams) c0142).bottomMargin) - this.f659) - i5;
            }
            if (z3) {
                if (z2) {
                    i12 = this.f669;
                } else {
                    i12 = 0;
                }
                int i213 = i12 - iArr[1];
                iMin -= java.lang.Math.max(0, i213);
                iArr[1] = java.lang.Math.max(0, -i213);
                if (zM534) {
                    androidx.appcompat.widget.Toolbar.C0141 c01411 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                    int measuredWidth7 = iMin - this.f652.getMeasuredWidth();
                    int measuredHeight6 = this.f652.getMeasuredHeight() + paddingTop;
                    this.f652.layout(measuredWidth7, paddingTop, iMin, measuredHeight6);
                    i13 = measuredWidth7 - this.f639;
                    paddingTop = measuredHeight6 + ((android.view.ViewGroup.MarginLayoutParams) c01411).bottomMargin;
                } else {
                    i13 = iMin;
                }
                if (zM535) {
                    int i214 = paddingTop + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams())).topMargin;
                    this.f665.layout(iMin - this.f665.getMeasuredWidth(), i214, iMin, this.f665.getMeasuredHeight() + i214);
                    i14 = iMin - this.f639;
                } else {
                    i14 = iMin;
                }
                if (z2) {
                    iMin = java.lang.Math.min(i13, i14);
                }
                iMax = i7;
                i9 = 0;
            } else {
                if (z2) {
                    i8 = this.f669;
                } else {
                    i8 = 0;
                }
                i9 = 0;
                int i215 = i8 - iArr[0];
                iMax = i7 + java.lang.Math.max(0, i215);
                iArr[0] = java.lang.Math.max(0, -i215);
                if (zM534) {
                    androidx.appcompat.widget.Toolbar.C0141 c01412 = (androidx.appcompat.widget.Toolbar.C0141) this.f652.getLayoutParams();
                    int measuredWidth8 = this.f652.getMeasuredWidth() + iMax;
                    int measuredHeight7 = this.f652.getMeasuredHeight() + paddingTop;
                    this.f652.layout(iMax, paddingTop, measuredWidth8, measuredHeight7);
                    i10 = measuredWidth8 + this.f639;
                    paddingTop = measuredHeight7 + ((android.view.ViewGroup.MarginLayoutParams) c01412).bottomMargin;
                } else {
                    i10 = iMax;
                }
                if (zM535) {
                    int i216 = paddingTop + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.appcompat.widget.Toolbar.C0141) this.f665.getLayoutParams())).topMargin;
                    int measuredWidth9 = this.f665.getMeasuredWidth() + iMax;
                    this.f665.layout(iMax, i216, measuredWidth9, this.f665.getMeasuredHeight() + i216);
                    i11 = measuredWidth9 + this.f639;
                } else {
                    i11 = iMax;
                }
                if (z2) {
                    iMax = java.lang.Math.max(i10, i11);
                }
            }
        }
        m544(this.f668, 3);
        size = this.f668.size();
        iM537 = iMax;
        while (i20 < size) {
            iM537 = m536(this.f668.get(i20), iM537, iArr, iMin2);
        }
        m544(this.f668, 5);
        size2 = this.f668.size();
        while (i21 < size2) {
            iMin = m553(this.f668.get(i21), iMin, iArr, iMin2);
        }
        m544(this.f668, 1);
        int iM5510 = m559(this.f668, iArr);
        i22 = (paddingLeft + (((width - paddingLeft) - paddingRight) / 2)) - (iM5510 / 2);
        i23 = iM5510 + i22;
        if (i22 >= iM537) {
            if (i23 > iMin) {
                iM537 = i22 - (i23 - iMin);
            } else {
                iM537 = i22;
            }
        }
        size3 = this.f668.size();
        while (i9 < size3) {
            iM537 = m536(this.f668.get(i9), iM537, iArr, iMin2);
            i9++;
        }
        this.f668.clear();
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        int measuredWidth;
        int iMax;
        int iCombineMeasuredStates;
        int measuredWidth2;
        int[] iArr;
        int iMax2;
        int iCombineMeasuredStates2;
        int measuredHeight;
        int[] iArr2 = this.f658;
        boolean zM9611 = p141.C2695.m9611(this);
        int i3 = !zM9611 ? 1 : 0;
        if (m534(this.f674)) {
            m561(this.f674, i, 0, i2, 0, this.f636);
            measuredWidth = this.f674.getMeasuredWidth() + m552(this.f674);
            iMax = java.lang.Math.max(0, this.f674.getMeasuredHeight() + m556(this.f674));
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(0, this.f674.getMeasuredState());
        } else {
            measuredWidth = 0;
            iMax = 0;
            iCombineMeasuredStates = 0;
        }
        if (m534(this.f646)) {
            m561(this.f646, i, 0, i2, 0, this.f636);
            measuredWidth = this.f646.getMeasuredWidth() + m552(this.f646);
            iMax = java.lang.Math.max(iMax, this.f646.getMeasuredHeight() + m556(this.f646));
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, this.f646.getMeasuredState());
        }
        int currentContentInsetStart = getCurrentContentInsetStart();
        int iMax3 = java.lang.Math.max(currentContentInsetStart, measuredWidth);
        iArr2[zM9611 ? 1 : 0] = java.lang.Math.max(0, currentContentInsetStart - measuredWidth);
        if (m534(this.f648)) {
            m561(this.f648, i, iMax3, i2, 0, this.f636);
            measuredWidth2 = this.f648.getMeasuredWidth() + m552(this.f648);
            iMax = java.lang.Math.max(iMax, this.f648.getMeasuredHeight() + m556(this.f648));
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, this.f648.getMeasuredState());
        } else {
            measuredWidth2 = 0;
        }
        int currentContentInsetEnd = getCurrentContentInsetEnd();
        int iMax4 = iMax3 + java.lang.Math.max(currentContentInsetEnd, measuredWidth2);
        iArr2[i3] = java.lang.Math.max(0, currentContentInsetEnd - measuredWidth2);
        if (m534(this.f670)) {
            iArr = iArr2;
            iMax4 += m565(this.f670, i, iMax4, i2, 0, iArr);
            iMax = java.lang.Math.max(iMax, this.f670.getMeasuredHeight() + m556(this.f670));
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, this.f670.getMeasuredState());
        } else {
            iArr = iArr2;
        }
        if (m534(this.f653)) {
            iMax4 += m565(this.f653, i, iMax4, i2, 0, iArr);
            iMax = java.lang.Math.max(iMax, this.f653.getMeasuredHeight() + m556(this.f653));
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, this.f653.getMeasuredState());
        }
        int childCount = getChildCount();
        for (int i4 = 0; i4 < childCount; i4++) {
            android.view.View childAt = getChildAt(i4);
            if (((androidx.appcompat.widget.Toolbar.C0141) childAt.getLayoutParams()).f683 == 0 && m534(childAt)) {
                iMax4 += m565(childAt, i, iMax4, i2, 0, iArr);
                int iMax5 = java.lang.Math.max(iMax, childAt.getMeasuredHeight() + m556(childAt));
                iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState());
                iMax = iMax5;
            } else {
                iMax4 = iMax4;
            }
        }
        int i5 = iMax4;
        int i6 = this.f655 + this.f659;
        int i7 = this.f669 + this.f639;
        if (m534(this.f652)) {
            m565(this.f652, i, i5 + i7, i2, i6, iArr);
            int measuredWidth3 = this.f652.getMeasuredWidth() + m552(this.f652);
            int measuredHeight2 = this.f652.getMeasuredHeight() + m556(this.f652);
            iMax2 = measuredWidth3;
            iCombineMeasuredStates2 = android.view.View.combineMeasuredStates(iCombineMeasuredStates, this.f652.getMeasuredState());
            measuredHeight = measuredHeight2;
        } else {
            iMax2 = 0;
            iCombineMeasuredStates2 = iCombineMeasuredStates;
            measuredHeight = 0;
        }
        if (m534(this.f665)) {
            iMax2 = java.lang.Math.max(iMax2, m565(this.f665, i, i5 + i7, i2, i6 + measuredHeight, iArr));
            measuredHeight += this.f665.getMeasuredHeight() + m556(this.f665);
            iCombineMeasuredStates2 = android.view.View.combineMeasuredStates(iCombineMeasuredStates2, this.f665.getMeasuredState());
        }
        setMeasuredDimension(android.view.View.resolveSizeAndState(java.lang.Math.max(i5 + iMax2 + getPaddingLeft() + getPaddingRight(), getSuggestedMinimumWidth()), i, (-16777216) & iCombineMeasuredStates2), m547() ? 0 : android.view.View.resolveSizeAndState(java.lang.Math.max(java.lang.Math.max(iMax, measuredHeight) + getPaddingTop() + getPaddingBottom(), getSuggestedMinimumHeight()), i2, iCombineMeasuredStates2 << 16));
    }

    @Override // android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        android.view.MenuItem menuItemFindItem;
        if (!(parcelable instanceof androidx.appcompat.widget.Toolbar.C0138)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        androidx.appcompat.widget.Toolbar.C0138 c0138 = (androidx.appcompat.widget.Toolbar.C0138) parcelable;
        super.onRestoreInstanceState(c0138.m5067());
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        androidx.appcompat.view.menu.C0090 c0090M440 = actionMenuView != null ? actionMenuView.m440() : null;
        int i = c0138.f678;
        if (i != 0 && this.f657 != null && c0090M440 != null && (menuItemFindItem = c0090M440.findItem(i)) != null) {
            menuItemFindItem.expandActionView();
        }
        if (c0138.f679) {
            m541();
        }
    }

    @Override // android.view.View
    public void onRtlPropertiesChanged(int i) {
        super.onRtlPropertiesChanged(i);
        m531();
        this.f662.m9636(i == 1);
    }

    @Override // android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        androidx.appcompat.view.menu.C0081 c0081;
        androidx.appcompat.widget.Toolbar.C0138 c0138 = new androidx.appcompat.widget.Toolbar.C0138(super.onSaveInstanceState());
        androidx.appcompat.widget.Toolbar.C0140 c0140 = this.f657;
        if (c0140 != null && (c0081 = c0140.f681) != null) {
            c0138.f678 = c0081.getItemId();
        }
        c0138.f679 = m563();
        return c0138;
    }

    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f640 = false;
        }
        if (!this.f640) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.f640 = true;
            }
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.f640 = false;
        }
        return true;
    }

    public void setCollapseContentDescription(int i) {
        setCollapseContentDescription(i != 0 ? getContext().getText(i) : null);
    }

    public void setCollapseIcon(int i) {
        setCollapseIcon(p002.C0824.m4338(getContext(), i));
    }

    public void setCollapsible(boolean z) {
        this.f672 = z;
        requestLayout();
    }

    public void setContentInsetEndWithActions(int i) {
        if (i < 0) {
            i = Integer.MIN_VALUE;
        }
        if (i != this.f654) {
            this.f654 = i;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setContentInsetStartWithNavigation(int i) {
        if (i < 0) {
            i = Integer.MIN_VALUE;
        }
        if (i != this.f650) {
            this.f650 = i;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setLogo(int i) {
        setLogo(p002.C0824.m4338(getContext(), i));
    }

    public void setLogoDescription(int i) {
        setLogoDescription(getContext().getText(i));
    }

    public void setNavigationContentDescription(int i) {
        setNavigationContentDescription(i != 0 ? getContext().getText(i) : null);
    }

    public void setNavigationIcon(int i) {
        setNavigationIcon(p002.C0824.m4338(getContext(), i));
    }

    public void setNavigationOnClickListener(android.view.View.OnClickListener onClickListener) {
        m564();
        this.f674.setOnClickListener(onClickListener);
    }

    public void setOnMenuItemClickListener(androidx.appcompat.widget.Toolbar.InterfaceC0136 interfaceC0136) {
    }

    public void setOverflowIcon(android.graphics.drawable.Drawable drawable) {
        m567();
        this.f648.setOverflowIcon(drawable);
    }

    public void setPopupTheme(int i) {
        if (this.f667 != i) {
            this.f667 = i;
            if (i == 0) {
                this.f663 = getContext();
            } else {
                this.f663 = new android.view.ContextThemeWrapper(getContext(), i);
            }
        }
    }

    public void setSubtitle(int i) {
        setSubtitle(getContext().getText(i));
    }

    public void setSubtitleTextColor(int i) {
        setSubtitleTextColor(android.content.res.ColorStateList.valueOf(i));
    }

    public void setTitle(int i) {
        setTitle(getContext().getText(i));
    }

    public void setTitleMarginBottom(int i) {
        this.f659 = i;
        requestLayout();
    }

    public void setTitleMarginEnd(int i) {
        this.f639 = i;
        requestLayout();
    }

    public void setTitleMarginStart(int i) {
        this.f669 = i;
        requestLayout();
    }

    public void setTitleMarginTop(int i) {
        this.f655 = i;
        requestLayout();
    }

    public void setTitleTextColor(int i) {
        setTitleTextColor(android.content.res.ColorStateList.valueOf(i));
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final boolean m530(android.view.View view) {
        return view.getParent() == this || this.f664.contains(view);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m531() {
        if (this.f662 == null) {
            this.f662 = new p141.C2704();
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m532() {
        java.util.ArrayList<android.view.MenuItem> arrayList = this.f660;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            android.view.MenuItem menuItem = arrayList.get(i);
            i++;
            getMenu().removeItem(menuItem.getItemId());
        }
        m555();
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final int m533(int i) {
        int iM8647 = p116.C2415.m8647(this);
        int iM8950 = p116.C2478.m8950(i, iM8647) & 7;
        if (iM8950 == 1 || iM8950 == 3 || iM8950 == 5) {
            return iM8950;
        }
        return iM8647 == 1 ? 5 : 3;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final boolean m534(android.view.View view) {
        return (view == null || view.getParent() != this || view.getVisibility() == 8) ? false : true;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final int m535(int i) {
        int i2 = i & 112;
        return (i2 == 16 || i2 == 48 || i2 == 80) ? i2 : this.f642 & 112;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final int m536(android.view.View view, int i, int[] iArr, int i2) {
        androidx.appcompat.widget.Toolbar.C0141 c0141 = (androidx.appcompat.widget.Toolbar.C0141) view.getLayoutParams();
        int i3 = ((android.view.ViewGroup.MarginLayoutParams) c0141).leftMargin - iArr[0];
        int iMax = i + java.lang.Math.max(0, i3);
        iArr[0] = java.lang.Math.max(0, -i3);
        int iM566 = m566(view, i2);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax, iM566, iMax + measuredWidth, view.getMeasuredHeight() + iM566);
        return iMax + measuredWidth + ((android.view.ViewGroup.MarginLayoutParams) c0141).rightMargin;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m537(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.widget.C0150 c0150) {
        if (c0090 == null && this.f648 == null) {
            return;
        }
        m560();
        androidx.appcompat.view.menu.C0090 c0090M440 = this.f648.m440();
        if (c0090M440 == c0090) {
            return;
        }
        if (c0090M440 != null) {
            c0090M440.m351(this.f643);
            c0090M440.m351(this.f657);
        }
        if (this.f657 == null) {
            this.f657 = new androidx.appcompat.widget.Toolbar.C0140();
        }
        c0150.m618(true);
        if (c0090 != null) {
            c0090.m370(c0150, this.f663);
            c0090.m370(this.f657, this.f663);
        } else {
            c0150.mo255(this.f663, null);
            this.f657.mo255(this.f663, null);
            c0150.mo256(true);
            this.f657.mo256(true);
        }
        this.f648.setPopupTheme(this.f667);
        this.f648.setPresenter(c0150);
        this.f643 = c0150;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m538(int i) {
        getMenuInflater().inflate(i, getMenu());
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m539(android.content.Context context, int i) {
        this.f647 = i;
        android.widget.TextView textView = this.f665;
        if (textView != null) {
            textView.setTextAppearance(context, i);
        }
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.Toolbar.C0141 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof androidx.appcompat.widget.Toolbar.C0141) {
            return new androidx.appcompat.widget.Toolbar.C0141((androidx.appcompat.widget.Toolbar.C0141) layoutParams);
        }
        if (layoutParams instanceof p112.AbstractC2283.C2286) {
            return new androidx.appcompat.widget.Toolbar.C0141((p112.AbstractC2283.C2286) layoutParams);
        }
        return layoutParams instanceof android.view.ViewGroup.MarginLayoutParams ? new androidx.appcompat.widget.Toolbar.C0141((android.view.ViewGroup.MarginLayoutParams) layoutParams) : new androidx.appcompat.widget.Toolbar.C0141(layoutParams);
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m541() {
        removeCallbacks(this.f637);
        post(this.f637);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m542() {
        if (this.f653 == null) {
            this.f653 = new p141.C2680(getContext());
        }
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.Toolbar.C0141 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.Toolbar.C0141(getContext(), attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m544(java.util.List<android.view.View> list, int i) {
        boolean z = p116.C2415.m8647(this) == 1;
        int childCount = getChildCount();
        int iM8950 = p116.C2478.m8950(i, p116.C2415.m8647(this));
        list.clear();
        if (!z) {
            for (int i2 = 0; i2 < childCount; i2++) {
                android.view.View childAt = getChildAt(i2);
                androidx.appcompat.widget.Toolbar.C0141 c0141 = (androidx.appcompat.widget.Toolbar.C0141) childAt.getLayoutParams();
                if (c0141.f683 == 0 && m534(childAt) && m533(c0141.f10632) == iM8950) {
                    list.add(childAt);
                }
            }
            return;
        }
        for (int i3 = childCount - 1; i3 >= 0; i3--) {
            android.view.View childAt2 = getChildAt(i3);
            androidx.appcompat.widget.Toolbar.C0141 c0142 = (androidx.appcompat.widget.Toolbar.C0141) childAt2.getLayoutParams();
            if (c0142.f683 == 0 && m534(childAt2) && m533(c0142.f10632) == iM8950) {
                list.add(childAt2);
            }
        }
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m545(int i, int i2) {
        m531();
        this.f662.m9638(i, i2);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean m546() {
        androidx.appcompat.widget.Toolbar.C0140 c0140 = this.f657;
        return (c0140 == null || c0140.f681 == null) ? false : true;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final boolean m547() {
        if (!this.f672) {
            return false;
        }
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            if (m534(childAt) && childAt.getMeasuredWidth() > 0 && childAt.getMeasuredHeight() > 0) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m548(android.view.View view, boolean z) {
        androidx.appcompat.widget.Toolbar.C0141 c0141GenerateLayoutParams;
        android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            c0141GenerateLayoutParams = generateDefaultLayoutParams();
        } else {
            c0141GenerateLayoutParams = !checkLayoutParams(layoutParams) ? generateLayoutParams(layoutParams) : (androidx.appcompat.widget.Toolbar.C0141) layoutParams;
        }
        c0141GenerateLayoutParams.f683 = 1;
        if (!z || this.f670 == null) {
            addView(view, c0141GenerateLayoutParams);
        } else {
            view.setLayoutParams(c0141GenerateLayoutParams);
            this.f664.add(view);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m549() {
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        if (actionMenuView != null) {
            actionMenuView.m437();
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m550() {
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        return actionMenuView != null && actionMenuView.m448();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m551() {
        for (int size = this.f664.size() - 1; size >= 0; size--) {
            addView(this.f664.get(size));
        }
        this.f664.clear();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final int m552(android.view.View view) {
        android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return p116.C2458.m8916(marginLayoutParams) + p116.C2458.m8918(marginLayoutParams);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final int m553(android.view.View view, int i, int[] iArr, int i2) {
        androidx.appcompat.widget.Toolbar.C0141 c0141 = (androidx.appcompat.widget.Toolbar.C0141) view.getLayoutParams();
        int i3 = ((android.view.ViewGroup.MarginLayoutParams) c0141).rightMargin - iArr[1];
        int iMax = i - java.lang.Math.max(0, i3);
        iArr[1] = java.lang.Math.max(0, -i3);
        int iM566 = m566(view, i2);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax - measuredWidth, iM566, iMax, view.getMeasuredHeight() + iM566);
        return iMax - (measuredWidth + ((android.view.ViewGroup.MarginLayoutParams) c0141).leftMargin);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m554(android.content.Context context, int i) {
        this.f671 = i;
        android.widget.TextView textView = this.f652;
        if (textView != null) {
            textView.setTextAppearance(context, i);
        }
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final void m555() {
        java.util.ArrayList<android.view.MenuItem> currentMenuItems = getCurrentMenuItems();
        this.f645.m8619(getMenu(), getMenuInflater());
        java.util.ArrayList<android.view.MenuItem> currentMenuItems2 = getCurrentMenuItems();
        currentMenuItems2.removeAll(currentMenuItems);
        this.f660 = currentMenuItems2;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final int m556(android.view.View view) {
        android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m557() {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            android.view.View childAt = getChildAt(childCount);
            if (((androidx.appcompat.widget.Toolbar.C0141) childAt.getLayoutParams()).f683 != 2 && childAt != this.f648) {
                removeViewAt(childCount);
                this.f664.add(childAt);
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m558() {
        if (this.f646 == null) {
            p141.C2749 c2749 = new p141.C2749(getContext(), null, p078.C1688.f8533);
            this.f646 = c2749;
            c2749.setImageDrawable(this.f661);
            this.f646.setContentDescription(this.f634);
            androidx.appcompat.widget.Toolbar.C0141 c0141GenerateDefaultLayoutParams = generateDefaultLayoutParams();
            c0141GenerateDefaultLayoutParams.f10632 = (this.f644 & 112) | 8388611;
            c0141GenerateDefaultLayoutParams.f683 = 2;
            this.f646.setLayoutParams(c0141GenerateDefaultLayoutParams);
            this.f646.setOnClickListener(new androidx.appcompat.widget.Toolbar.ViewOnClickListenerC0135());
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final int m559(java.util.List<android.view.View> list, int[] iArr) {
        int i = iArr[0];
        int i2 = iArr[1];
        int size = list.size();
        int i3 = 0;
        int measuredWidth = 0;
        while (i3 < size) {
            android.view.View view = list.get(i3);
            androidx.appcompat.widget.Toolbar.C0141 c0141 = (androidx.appcompat.widget.Toolbar.C0141) view.getLayoutParams();
            int i4 = ((android.view.ViewGroup.MarginLayoutParams) c0141).leftMargin - i;
            int i5 = ((android.view.ViewGroup.MarginLayoutParams) c0141).rightMargin - i2;
            int iMax = java.lang.Math.max(0, i4);
            int iMax2 = java.lang.Math.max(0, i5);
            int iMax3 = java.lang.Math.max(0, -i4);
            int iMax4 = java.lang.Math.max(0, -i5);
            measuredWidth += iMax + view.getMeasuredWidth() + iMax2;
            i3++;
            i2 = iMax4;
            i = iMax3;
        }
        return measuredWidth;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final void m560() {
        if (this.f648 == null) {
            androidx.appcompat.widget.ActionMenuView actionMenuView = new androidx.appcompat.widget.ActionMenuView(getContext());
            this.f648 = actionMenuView;
            actionMenuView.setPopupTheme(this.f667);
            this.f648.setOnMenuItemClickListener(this.f649);
            this.f648.m444(this.f651, this.f638);
            androidx.appcompat.widget.Toolbar.C0141 c0141GenerateDefaultLayoutParams = generateDefaultLayoutParams();
            c0141GenerateDefaultLayoutParams.f10632 = (this.f644 & 112) | 8388613;
            this.f648.setLayoutParams(c0141GenerateDefaultLayoutParams);
            m548(this.f648, false);
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m561(android.view.View view, int i, int i2, int i3, int i4, int i5) {
        android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int childMeasureSpec = android.view.ViewGroup.getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i2, marginLayoutParams.width);
        int childMeasureSpec2 = android.view.ViewGroup.getChildMeasureSpec(i3, getPaddingTop() + getPaddingBottom() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + i4, marginLayoutParams.height);
        int mode = android.view.View.MeasureSpec.getMode(childMeasureSpec2);
        if (mode != 1073741824 && i5 >= 0) {
            if (mode != 0) {
                i5 = java.lang.Math.min(android.view.View.MeasureSpec.getSize(childMeasureSpec2), i5);
            }
            childMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(i5, 1073741824);
        }
        view.measure(childMeasureSpec, childMeasureSpec2);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m562() {
        androidx.appcompat.widget.ActionMenuView actionMenuView;
        return getVisibility() == 0 && (actionMenuView = this.f648) != null && actionMenuView.m446();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean m563() {
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        return actionMenuView != null && actionMenuView.m441();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m564() {
        if (this.f674 == null) {
            this.f674 = new p141.C2749(getContext(), null, p078.C1688.f8533);
            androidx.appcompat.widget.Toolbar.C0141 c0141GenerateDefaultLayoutParams = generateDefaultLayoutParams();
            c0141GenerateDefaultLayoutParams.f10632 = (this.f644 & 112) | 8388611;
            this.f674.setLayoutParams(c0141GenerateDefaultLayoutParams);
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final int m565(android.view.View view, int i, int i2, int i3, int i4, int[] iArr) {
        android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int i5 = marginLayoutParams.leftMargin - iArr[0];
        int i6 = marginLayoutParams.rightMargin - iArr[1];
        int iMax = java.lang.Math.max(0, i5) + java.lang.Math.max(0, i6);
        iArr[0] = java.lang.Math.max(0, -i5);
        iArr[1] = java.lang.Math.max(0, -i6);
        view.measure(android.view.ViewGroup.getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight() + iMax + i2, marginLayoutParams.width), android.view.ViewGroup.getChildMeasureSpec(i3, getPaddingTop() + getPaddingBottom() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + i4, marginLayoutParams.height));
        return view.getMeasuredWidth() + iMax;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final int m566(android.view.View view, int i) {
        androidx.appcompat.widget.Toolbar.C0141 c0141 = (androidx.appcompat.widget.Toolbar.C0141) view.getLayoutParams();
        int measuredHeight = view.getMeasuredHeight();
        int i2 = i > 0 ? (measuredHeight - i) / 2 : 0;
        int iM535 = m535(c0141.f10632);
        if (iM535 == 48) {
            return getPaddingTop() - i2;
        }
        if (iM535 == 80) {
            return (((getHeight() - getPaddingBottom()) - measuredHeight) - ((android.view.ViewGroup.MarginLayoutParams) c0141).bottomMargin) - i2;
        }
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int height = getHeight();
        int iMax = (((height - paddingTop) - paddingBottom) - measuredHeight) / 2;
        int i3 = ((android.view.ViewGroup.MarginLayoutParams) c0141).topMargin;
        if (iMax < i3) {
            iMax = i3;
        } else {
            int i4 = (((height - paddingBottom) - measuredHeight) - iMax) - paddingTop;
            int i5 = ((android.view.ViewGroup.MarginLayoutParams) c0141).bottomMargin;
            if (i4 < i5) {
                iMax = java.lang.Math.max(0, iMax - (i5 - i4));
            }
        }
        return paddingTop + iMax;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m567() {
        m560();
        if (this.f648.m440() == null) {
            androidx.appcompat.view.menu.C0090 c0090 = (androidx.appcompat.view.menu.C0090) this.f648.getMenu();
            if (this.f657 == null) {
                this.f657 = new androidx.appcompat.widget.Toolbar.C0140();
            }
            this.f648.setExpandedActionViewsExclusive(true);
            c0090.m370(this.f657, this.f663);
        }
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.Toolbar.C0141 generateDefaultLayoutParams() {
        return new androidx.appcompat.widget.Toolbar.C0141(-2, -2);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean m569() {
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        return actionMenuView != null && actionMenuView.m442();
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m570() {
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f648;
        return actionMenuView != null && actionMenuView.m445();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m571() {
        androidx.appcompat.widget.Toolbar.C0140 c0140 = this.f657;
        androidx.appcompat.view.menu.C0081 c0081 = c0140 == null ? null : c0140.f681;
        if (c0081 != null) {
            c0081.collapseActionView();
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$䊌, reason: contains not printable characters */
    public static class C0141 extends p112.AbstractC2283.C2286 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f683;

        public C0141(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f683 = 0;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m575(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            ((android.view.ViewGroup.MarginLayoutParams) this).leftMargin = marginLayoutParams.leftMargin;
            ((android.view.ViewGroup.MarginLayoutParams) this).topMargin = marginLayoutParams.topMargin;
            ((android.view.ViewGroup.MarginLayoutParams) this).rightMargin = marginLayoutParams.rightMargin;
            ((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin = marginLayoutParams.bottomMargin;
        }

        public C0141(int i, int i2) {
            super(i, i2);
            this.f683 = 0;
            this.f10632 = 8388627;
        }

        public C0141(androidx.appcompat.widget.Toolbar.C0141 c0141) {
            super((p112.AbstractC2283.C2286) c0141);
            this.f683 = 0;
            this.f683 = c0141.f683;
        }

        public C0141(p112.AbstractC2283.C2286 c2286) {
            super(c2286);
            this.f683 = 0;
        }

        public C0141(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f683 = 0;
            m575(marginLayoutParams);
        }

        public C0141(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f683 = 0;
        }
    }

    public Toolbar(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f642 = 8388627;
        this.f668 = new java.util.ArrayList<>();
        this.f664 = new java.util.ArrayList<>();
        this.f658 = new int[2];
        this.f645 = new p116.C2399(new java.lang.Runnable() { // from class: 䆛.䈻
            @Override // java.lang.Runnable
            public final void run() {
                this.f11804.m532();
            }
        });
        this.f660 = new java.util.ArrayList<>();
        this.f649 = new androidx.appcompat.widget.Toolbar.C0137();
        this.f637 = new androidx.appcompat.widget.Toolbar.RunnableC0134();
        android.content.Context context2 = getContext();
        int[] iArr = p078.C1691.f8787;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context2, attributeSet, iArr, i, 0);
        p116.C2415.m8664(this, context, iArr, attributeSet, c2689M9561.m9566(), i, 0);
        this.f671 = c2689M9561.m9569(p078.C1691.f8684, 0);
        this.f647 = c2689M9561.m9569(p078.C1691.f8753, 0);
        this.f642 = c2689M9561.m9579(p078.C1691.f8625, this.f642);
        this.f644 = c2689M9561.m9579(p078.C1691.f8712, 48);
        int iM9583 = c2689M9561.m9583(p078.C1691.f8801, 0);
        int i2 = p078.C1691.f8693;
        iM9583 = c2689M9561.m9575(i2) ? c2689M9561.m9583(i2, iM9583) : iM9583;
        this.f659 = iM9583;
        this.f655 = iM9583;
        this.f639 = iM9583;
        this.f669 = iM9583;
        int iM9584 = c2689M9561.m9583(p078.C1691.f8748, -1);
        if (iM9584 >= 0) {
            this.f669 = iM9584;
        }
        int iM9585 = c2689M9561.m9583(p078.C1691.f8624, -1);
        if (iM9585 >= 0) {
            this.f639 = iM9585;
        }
        int iM9586 = c2689M9561.m9583(p078.C1691.f8717, -1);
        if (iM9586 >= 0) {
            this.f655 = iM9586;
        }
        int iM9587 = c2689M9561.m9583(p078.C1691.f8770, -1);
        if (iM9587 >= 0) {
            this.f659 = iM9587;
        }
        this.f636 = c2689M9561.m9572(p078.C1691.f8727, -1);
        int iM9588 = c2689M9561.m9583(p078.C1691.f8768, Integer.MIN_VALUE);
        int iM9589 = c2689M9561.m9583(p078.C1691.f8662, Integer.MIN_VALUE);
        int iM9572 = c2689M9561.m9572(p078.C1691.f8609, 0);
        int iM9573 = c2689M9561.m9572(p078.C1691.f8648, 0);
        m531();
        this.f662.m9640(iM9572, iM9573);
        if (iM9588 != Integer.MIN_VALUE || iM9589 != Integer.MIN_VALUE) {
            this.f662.m9638(iM9588, iM9589);
        }
        this.f650 = c2689M9561.m9583(p078.C1691.f8699, Integer.MIN_VALUE);
        this.f654 = c2689M9561.m9583(p078.C1691.f8816, Integer.MIN_VALUE);
        this.f661 = c2689M9561.m9576(p078.C1691.f8687);
        this.f634 = c2689M9561.m9565(p078.C1691.f8694);
        java.lang.CharSequence charSequenceM9565 = c2689M9561.m9565(p078.C1691.f8756);
        if (!android.text.TextUtils.isEmpty(charSequenceM9565)) {
            setTitle(charSequenceM9565);
        }
        java.lang.CharSequence charSequenceM9566 = c2689M9561.m9565(p078.C1691.f8784);
        if (!android.text.TextUtils.isEmpty(charSequenceM9566)) {
            setSubtitle(charSequenceM9566);
        }
        this.f663 = getContext();
        setPopupTheme(c2689M9561.m9569(p078.C1691.f8754, 0));
        android.graphics.drawable.Drawable drawableM9576 = c2689M9561.m9576(p078.C1691.f8626);
        if (drawableM9576 != null) {
            setNavigationIcon(drawableM9576);
        }
        java.lang.CharSequence charSequenceM9567 = c2689M9561.m9565(p078.C1691.f8589);
        if (!android.text.TextUtils.isEmpty(charSequenceM9567)) {
            setNavigationContentDescription(charSequenceM9567);
        }
        android.graphics.drawable.Drawable drawableM9577 = c2689M9561.m9576(p078.C1691.f8742);
        if (drawableM9577 != null) {
            setLogo(drawableM9577);
        }
        java.lang.CharSequence charSequenceM9568 = c2689M9561.m9565(p078.C1691.f8678);
        if (!android.text.TextUtils.isEmpty(charSequenceM9568)) {
            setLogoDescription(charSequenceM9568);
        }
        int i3 = p078.C1691.f8607;
        if (c2689M9561.m9575(i3)) {
            setTitleTextColor(c2689M9561.m9571(i3));
        }
        int i4 = p078.C1691.f8765;
        if (c2689M9561.m9575(i4)) {
            setSubtitleTextColor(c2689M9561.m9571(i4));
        }
        int i5 = p078.C1691.f8799;
        if (c2689M9561.m9575(i5)) {
            m538(c2689M9561.m9569(i5, 0));
        }
        c2689M9561.m9573();
    }

    public void setCollapseContentDescription(java.lang.CharSequence charSequence) {
        if (!android.text.TextUtils.isEmpty(charSequence)) {
            m558();
        }
        android.widget.ImageButton imageButton = this.f646;
        if (imageButton != null) {
            imageButton.setContentDescription(charSequence);
        }
    }

    public void setCollapseIcon(android.graphics.drawable.Drawable drawable) {
        if (drawable != null) {
            m558();
            this.f646.setImageDrawable(drawable);
        } else {
            android.widget.ImageButton imageButton = this.f646;
            if (imageButton != null) {
                imageButton.setImageDrawable(this.f661);
            }
        }
    }

    public void setLogo(android.graphics.drawable.Drawable drawable) {
        if (drawable != null) {
            m542();
            if (!m530(this.f653)) {
                m548(this.f653, true);
            }
        } else {
            android.widget.ImageView imageView = this.f653;
            if (imageView != null && m530(imageView)) {
                removeView(this.f653);
                this.f664.remove(this.f653);
            }
        }
        android.widget.ImageView imageView2 = this.f653;
        if (imageView2 != null) {
            imageView2.setImageDrawable(drawable);
        }
    }

    public void setLogoDescription(java.lang.CharSequence charSequence) {
        if (!android.text.TextUtils.isEmpty(charSequence)) {
            m542();
        }
        android.widget.ImageView imageView = this.f653;
        if (imageView != null) {
            imageView.setContentDescription(charSequence);
        }
    }

    public void setNavigationContentDescription(java.lang.CharSequence charSequence) {
        if (!android.text.TextUtils.isEmpty(charSequence)) {
            m564();
        }
        android.widget.ImageButton imageButton = this.f674;
        if (imageButton != null) {
            imageButton.setContentDescription(charSequence);
            p141.C2703.m9633(this.f674, charSequence);
        }
    }

    public void setNavigationIcon(android.graphics.drawable.Drawable drawable) {
        if (drawable != null) {
            m564();
            if (!m530(this.f674)) {
                m548(this.f674, true);
            }
        } else {
            android.widget.ImageButton imageButton = this.f674;
            if (imageButton != null && m530(imageButton)) {
                removeView(this.f674);
                this.f664.remove(this.f674);
            }
        }
        android.widget.ImageButton imageButton2 = this.f674;
        if (imageButton2 != null) {
            imageButton2.setImageDrawable(drawable);
        }
    }

    public void setSubtitle(java.lang.CharSequence charSequence) {
        if (android.text.TextUtils.isEmpty(charSequence)) {
            android.widget.TextView textView = this.f665;
            if (textView != null && m530(textView)) {
                removeView(this.f665);
                this.f664.remove(this.f665);
            }
        } else {
            if (this.f665 == null) {
                android.content.Context context = getContext();
                p141.C2688 c2688 = new p141.C2688(context);
                this.f665 = c2688;
                c2688.setSingleLine();
                this.f665.setEllipsize(android.text.TextUtils.TruncateAt.END);
                int i = this.f647;
                if (i != 0) {
                    this.f665.setTextAppearance(context, i);
                }
                android.content.res.ColorStateList colorStateList = this.f666;
                if (colorStateList != null) {
                    this.f665.setTextColor(colorStateList);
                }
            }
            if (!m530(this.f665)) {
                m548(this.f665, true);
            }
        }
        android.widget.TextView textView2 = this.f665;
        if (textView2 != null) {
            textView2.setText(charSequence);
        }
        this.f633 = charSequence;
    }

    public void setSubtitleTextColor(android.content.res.ColorStateList colorStateList) {
        this.f666 = colorStateList;
        android.widget.TextView textView = this.f665;
        if (textView != null) {
            textView.setTextColor(colorStateList);
        }
    }

    public void setTitle(java.lang.CharSequence charSequence) {
        if (android.text.TextUtils.isEmpty(charSequence)) {
            android.widget.TextView textView = this.f652;
            if (textView != null && m530(textView)) {
                removeView(this.f652);
                this.f664.remove(this.f652);
            }
        } else {
            if (this.f652 == null) {
                android.content.Context context = getContext();
                p141.C2688 c2688 = new p141.C2688(context);
                this.f652 = c2688;
                c2688.setSingleLine();
                this.f652.setEllipsize(android.text.TextUtils.TruncateAt.END);
                int i = this.f671;
                if (i != 0) {
                    this.f652.setTextAppearance(context, i);
                }
                android.content.res.ColorStateList colorStateList = this.f673;
                if (colorStateList != null) {
                    this.f652.setTextColor(colorStateList);
                }
            }
            if (!m530(this.f652)) {
                m548(this.f652, true);
            }
        }
        android.widget.TextView textView2 = this.f652;
        if (textView2 != null) {
            textView2.setText(charSequence);
        }
        this.f635 = charSequence;
    }

    public void setTitleTextColor(android.content.res.ColorStateList colorStateList) {
        this.f673 = colorStateList;
        android.widget.TextView textView = this.f652;
        if (textView != null) {
            textView.setTextColor(colorStateList);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$㫗, reason: contains not printable characters */
    public static class C0138 extends p025.AbstractC1050 {
        public static final android.os.Parcelable.Creator<androidx.appcompat.widget.Toolbar.C0138> CREATOR = new androidx.appcompat.widget.Toolbar.C0138.C0139();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f678;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f679;

        /* JADX INFO: renamed from: androidx.appcompat.widget.Toolbar$㫗$Ⲩ, reason: contains not printable characters */
        public class C0139 implements android.os.Parcelable.ClassLoaderCreator<androidx.appcompat.widget.Toolbar.C0138> {
            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.appcompat.widget.Toolbar.C0138 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                return new androidx.appcompat.widget.Toolbar.C0138(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.appcompat.widget.Toolbar.C0138[] newArray(int i) {
                return new androidx.appcompat.widget.Toolbar.C0138[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.appcompat.widget.Toolbar.C0138 createFromParcel(android.os.Parcel parcel) {
                return new androidx.appcompat.widget.Toolbar.C0138(parcel, null);
            }
        }

        public C0138(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f678 = parcel.readInt();
            this.f679 = parcel.readInt() != 0;
        }

        @Override // p025.AbstractC1050, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.f678);
            parcel.writeInt(this.f679 ? 1 : 0);
        }

        public C0138(android.os.Parcelable parcelable) {
            super(parcelable);
        }
    }
}
