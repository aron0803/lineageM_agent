package androidx.appcompat.widget;

/* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0150 extends androidx.appcompat.view.menu.AbstractC0080 implements p116.AbstractC2410.InterfaceC2412 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150.C0157 f723;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final android.util.SparseBooleanArray f724;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f725;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f726;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150.C0151 f727;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int f728;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f729;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f730;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f731;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f732;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f733;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final androidx.appcompat.widget.C0150.C0153 f734;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f735;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f736;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150.RunnableC0152 f737;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150.C0155 f738;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public int f739;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f740;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f741;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150.C0154 f742;

    /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$ᡋ, reason: contains not printable characters */
    public class C0151 extends androidx.appcompat.view.menu.ActionMenuItemView.AbstractC0065 {
        public C0151() {
        }

        @Override // androidx.appcompat.view.menu.ActionMenuItemView.AbstractC0065
        /* JADX INFO: renamed from: Ⲩ */
        public p131.InterfaceC2583 mo229() {
            androidx.appcompat.widget.C0150.C0154 c0154 = androidx.appcompat.widget.C0150.this.f742;
            if (c0154 != null) {
                return c0154.m244();
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$ⰼ, reason: contains not printable characters */
    public class RunnableC0152 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.appcompat.widget.C0150.C0157 f744;

        public RunnableC0152(androidx.appcompat.widget.C0150.C0157 c0157) {
            this.f744 = c0157;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (androidx.appcompat.widget.C0150.this.f339 != null) {
                androidx.appcompat.widget.C0150.this.f339.m381();
            }
            android.view.View view = (android.view.View) androidx.appcompat.widget.C0150.this.f340;
            if (view != null && view.getWindowToken() != null && this.f744.m252()) {
                androidx.appcompat.widget.C0150.this.f723 = this.f744;
            }
            androidx.appcompat.widget.C0150.this.f737 = null;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$ⱍ, reason: contains not printable characters */
    public class C0153 implements androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 {
        public C0153() {
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070
        /* JADX INFO: renamed from: ᡋ */
        public boolean mo262(androidx.appcompat.view.menu.C0090 c0090) {
            if (c0090 == androidx.appcompat.widget.C0150.this.f339) {
                return false;
            }
            androidx.appcompat.widget.C0150.this.f739 = ((androidx.appcompat.view.menu.SubMenuC0087) c0090).getItem().getItemId();
            androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070M299 = androidx.appcompat.widget.C0150.this.m299();
            if (interfaceC0070M299 != null) {
                return interfaceC0070M299.mo262(c0090);
            }
            return false;
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070
        /* JADX INFO: renamed from: Ⲩ */
        public void mo263(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
            if (c0090 instanceof androidx.appcompat.view.menu.SubMenuC0087) {
                c0090.mo338().m390(false);
            }
            androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070M299 = androidx.appcompat.widget.C0150.this.m299();
            if (interfaceC0070M299 != null) {
                interfaceC0070M299.mo263(c0090, z);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C0154 extends androidx.appcompat.view.menu.C0067 {
        public C0154(android.content.Context context, androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087, android.view.View view) {
            super(context, subMenuC0087, view, false, p078.C1688.f8543);
            if (!((androidx.appcompat.view.menu.C0081) subMenuC0087.getItem()).m323()) {
                android.view.View view2 = androidx.appcompat.widget.C0150.this.f738;
                m245(view2 == null ? (android.view.View) androidx.appcompat.widget.C0150.this.f340 : view2);
            }
            m251(androidx.appcompat.widget.C0150.this.f734);
        }

        @Override // androidx.appcompat.view.menu.C0067
        /* JADX INFO: renamed from: 䊌 */
        public void mo253() {
            androidx.appcompat.widget.C0150 c0150 = androidx.appcompat.widget.C0150.this;
            c0150.f742 = null;
            c0150.f739 = 0;
            super.mo253();
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$㷘, reason: contains not printable characters */
    public class C0155 extends p141.C2680 implements androidx.appcompat.widget.ActionMenuView.InterfaceC0101 {

        /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$㷘$Ⲩ, reason: contains not printable characters */
        public class C0156 extends p141.AbstractViewOnTouchListenerC2734 {

            /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.widget.C0150 f749;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C0156(android.view.View view, androidx.appcompat.widget.C0150 c0150) {
                super(view);
                this.f749 = c0150;
            }

            @Override // p141.AbstractViewOnTouchListenerC2734
            /* JADX INFO: renamed from: ᡋ */
            public p131.InterfaceC2583 mo230() {
                androidx.appcompat.widget.C0150.C0157 c0157 = androidx.appcompat.widget.C0150.this.f723;
                if (c0157 == null) {
                    return null;
                }
                return c0157.m244();
            }

            @Override // p141.AbstractViewOnTouchListenerC2734
            /* JADX INFO: renamed from: ⰼ */
            public boolean mo231() {
                androidx.appcompat.widget.C0150.this.m614();
                return true;
            }

            @Override // p141.AbstractViewOnTouchListenerC2734
            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public boolean mo624() {
                androidx.appcompat.widget.C0150 c0150 = androidx.appcompat.widget.C0150.this;
                if (c0150.f737 != null) {
                    return false;
                }
                c0150.m621();
                return true;
            }
        }

        public C0155(android.content.Context context) {
            super(context, null, p078.C1688.f8539);
            setClickable(true);
            setFocusable(true);
            setVisibility(0);
            setEnabled(true);
            p141.C2703.m9633(this, getContentDescription());
            setOnTouchListener(new androidx.appcompat.widget.C0150.C0155.C0156(this, androidx.appcompat.widget.C0150.this));
        }

        @Override // android.view.View
        public boolean performClick() {
            if (super.performClick()) {
                return true;
            }
            playSoundEffect(0);
            androidx.appcompat.widget.C0150.this.m614();
            return true;
        }

        @Override // android.widget.ImageView
        public boolean setFrame(int i, int i2, int i3, int i4) {
            boolean frame = super.setFrame(i, i2, i3, i4);
            android.graphics.drawable.Drawable drawable = getDrawable();
            android.graphics.drawable.Drawable background = getBackground();
            if (drawable != null && background != null) {
                int width = getWidth();
                int height = getHeight();
                int iMax = java.lang.Math.max(width, height) / 2;
                int paddingLeft = (width + (getPaddingLeft() - getPaddingRight())) / 2;
                int paddingTop = (height + (getPaddingTop() - getPaddingBottom())) / 2;
                p003.C0826.m4346(background, paddingLeft - iMax, paddingTop - iMax, paddingLeft + iMax, paddingTop + iMax);
            }
            return frame;
        }

        @Override // androidx.appcompat.widget.ActionMenuView.InterfaceC0101
        /* JADX INFO: renamed from: ᡋ */
        public boolean mo223() {
            return false;
        }

        @Override // androidx.appcompat.widget.ActionMenuView.InterfaceC0101
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo226() {
            return false;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.Ⲩ$䊌, reason: contains not printable characters */
    public class C0157 extends androidx.appcompat.view.menu.C0067 {
        public C0157(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090, android.view.View view, boolean z) {
            super(context, c0090, view, z, p078.C1688.f8543);
            m240(8388613);
            m251(androidx.appcompat.widget.C0150.this.f734);
        }

        @Override // androidx.appcompat.view.menu.C0067
        /* JADX INFO: renamed from: 䊌 */
        public void mo253() {
            if (androidx.appcompat.widget.C0150.this.f339 != null) {
                androidx.appcompat.widget.C0150.this.f339.close();
            }
            androidx.appcompat.widget.C0150.this.f723 = null;
            super.mo253();
        }
    }

    public C0150(android.content.Context context) {
        super(context, p078.C1689.f8557, p078.C1689.f8556);
        this.f724 = new android.util.SparseBooleanArray();
        this.f734 = new androidx.appcompat.widget.C0150.C0153();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final android.view.View m611(android.view.MenuItem menuItem) {
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) this.f340;
        if (viewGroup == null) {
            return null;
        }
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = viewGroup.getChildAt(i);
            if ((childAt instanceof androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) && ((androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) childAt).getItemData() == menuItem) {
                return childAt;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean m612() {
        return m621() | m613();
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public boolean m613() {
        androidx.appcompat.widget.C0150.C0154 c0154 = this.f742;
        if (c0154 == null) {
            return false;
        }
        c0154.m243();
        return true;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public boolean m614() {
        androidx.appcompat.view.menu.C0090 c0090;
        if (!this.f729 || m622() || (c0090 = this.f339) == null || this.f340 == null || this.f737 != null || c0090.m346().isEmpty()) {
            return false;
        }
        androidx.appcompat.widget.C0150.RunnableC0152 runnableC0152 = new androidx.appcompat.widget.C0150.RunnableC0152(new androidx.appcompat.widget.C0150.C0157(this.f335, this.f339, this.f738, true));
        this.f737 = runnableC0152;
        ((android.view.View) this.f340).post(runnableC0152);
        return true;
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080
    /* JADX INFO: renamed from: ᔫ */
    public androidx.appcompat.view.menu.InterfaceC0088 mo294(android.view.ViewGroup viewGroup) {
        androidx.appcompat.view.menu.InterfaceC0088 interfaceC0088 = this.f340;
        androidx.appcompat.view.menu.InterfaceC0088 interfaceC0088Mo294 = super.mo294(viewGroup);
        if (interfaceC0088 != interfaceC0088Mo294) {
            ((androidx.appcompat.widget.ActionMenuView) interfaceC0088Mo294).setPresenter(this);
        }
        return interfaceC0088Mo294;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m615(androidx.appcompat.widget.ActionMenuView actionMenuView) {
        this.f340 = actionMenuView;
        actionMenuView.mo232(this.f339);
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080
    /* JADX INFO: renamed from: ᠰ */
    public android.view.View mo295(androidx.appcompat.view.menu.C0081 c0081, android.view.View view, android.view.ViewGroup viewGroup) {
        android.view.View actionView = c0081.getActionView();
        if (actionView == null || c0081.m325()) {
            actionView = super.mo295(c0081, view, viewGroup);
        }
        actionView.setVisibility(c0081.isActionViewExpanded() ? 8 : 0);
        androidx.appcompat.widget.ActionMenuView actionMenuView = (androidx.appcompat.widget.ActionMenuView) viewGroup;
        android.view.ViewGroup.LayoutParams layoutParams = actionView.getLayoutParams();
        if (!actionMenuView.checkLayoutParams(layoutParams)) {
            actionView.setLayoutParams(actionMenuView.generateLayoutParams(layoutParams));
        }
        return actionView;
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080, androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᡋ */
    public void mo255(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090) {
        super.mo255(context, c0090);
        android.content.res.Resources resources = context.getResources();
        p114.C2374 c2374M8572 = p114.C2374.m8572(context);
        if (!this.f725) {
            this.f729 = c2374M8572.m8573();
        }
        if (!this.f731) {
            this.f740 = c2374M8572.m8574();
        }
        if (!this.f735) {
            this.f733 = c2374M8572.m8578();
        }
        int measuredWidth = this.f740;
        if (this.f729) {
            if (this.f738 == null) {
                androidx.appcompat.widget.C0150.C0155 c0155 = new androidx.appcompat.widget.C0150.C0155(this.f334);
                this.f738 = c0155;
                if (this.f730) {
                    c0155.setImageDrawable(this.f741);
                    this.f741 = null;
                    this.f730 = false;
                }
                int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(0, 0);
                this.f738.measure(iMakeMeasureSpec, iMakeMeasureSpec);
            }
            measuredWidth -= this.f738.getMeasuredWidth();
        } else {
            this.f738 = null;
        }
        this.f726 = measuredWidth;
        this.f728 = (int) (resources.getDisplayMetrics().density * 56.0f);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m616(boolean z) {
        this.f729 = z;
        this.f725 = true;
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080, androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ⱍ */
    public void mo256(boolean z) {
        super.mo256(z);
        ((android.view.View) this.f340).requestLayout();
        androidx.appcompat.view.menu.C0090 c0090 = this.f339;
        boolean z2 = false;
        if (c0090 != null) {
            java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM374 = c0090.m374();
            int size = arrayListM374.size();
            for (int i = 0; i < size; i++) {
                p116.AbstractC2410 abstractC2410Mo311 = arrayListM374.get(i).mo311();
                if (abstractC2410Mo311 != null) {
                    abstractC2410Mo311.m8634(this);
                }
            }
        }
        androidx.appcompat.view.menu.C0090 c0091 = this.f339;
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM346 = c0091 != null ? c0091.m346() : null;
        if (this.f729 && arrayListM346 != null) {
            int size2 = arrayListM346.size();
            if (size2 == 1) {
                z2 = !arrayListM346.get(0).isActionViewExpanded();
            } else if (size2 > 0) {
                z2 = true;
            }
        }
        if (z2) {
            if (this.f738 == null) {
                this.f738 = new androidx.appcompat.widget.C0150.C0155(this.f334);
            }
            android.view.ViewGroup viewGroup = (android.view.ViewGroup) this.f738.getParent();
            if (viewGroup != this.f340) {
                if (viewGroup != null) {
                    viewGroup.removeView(this.f738);
                }
                androidx.appcompat.widget.ActionMenuView actionMenuView = (androidx.appcompat.widget.ActionMenuView) this.f340;
                actionMenuView.addView(this.f738, actionMenuView.m443());
            }
        } else {
            androidx.appcompat.widget.C0150.C0155 c0155 = this.f738;
            if (c0155 != null) {
                java.lang.Object parent = c0155.getParent();
                java.lang.Object obj = this.f340;
                if (parent == obj) {
                    ((android.view.ViewGroup) obj).removeView(this.f738);
                }
            }
        }
        ((androidx.appcompat.widget.ActionMenuView) this.f340).setOverflowReserved(this.f729);
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080, androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: Ⲩ */
    public void mo257(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        m612();
        super.mo257(c0090, z);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean m617() {
        return this.f737 != null || m622();
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m618(boolean z) {
        this.f732 = z;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m619(android.graphics.drawable.Drawable drawable) {
        androidx.appcompat.widget.C0150.C0155 c0155 = this.f738;
        if (c0155 != null) {
            c0155.setImageDrawable(drawable);
        } else {
            this.f730 = true;
            this.f741 = drawable;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [androidx.appcompat.widget.Ⲩ] */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v2, types: [boolean] */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r15v1, types: [androidx.appcompat.view.menu.㫗] */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [int] */
    /* JADX WARN: Type inference failed for: r3v12 */
    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㫗 */
    public boolean mo258() {
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM384;
        int size;
        int i;
        int iM436;
        ?? r0;
        androidx.appcompat.widget.C0150 c0150 = this;
        androidx.appcompat.view.menu.C0090 c0090 = c0150.f339;
        android.view.View view = null;
        ?? r3 = 0;
        if (c0090 != null) {
            arrayListM384 = c0090.m384();
            size = arrayListM384.size();
        } else {
            arrayListM384 = null;
            size = 0;
        }
        int i2 = c0150.f733;
        int i3 = c0150.f726;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(0, 0);
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) c0150.f340;
        boolean z = false;
        int i4 = 0;
        int i5 = 0;
        for (int i6 = 0; i6 < size; i6++) {
            androidx.appcompat.view.menu.C0081 c0081 = arrayListM384.get(i6);
            if (c0081.m308()) {
                i4++;
            } else if (c0081.m310()) {
                i5++;
            } else {
                z = true;
            }
            if (c0150.f732 && c0081.isActionViewExpanded()) {
                i2 = 0;
            }
        }
        if (c0150.f729 && (z || i5 + i4 > i2)) {
            i2--;
        }
        int i7 = i2 - i4;
        android.util.SparseBooleanArray sparseBooleanArray = c0150.f724;
        sparseBooleanArray.clear();
        if (c0150.f736) {
            int i8 = c0150.f728;
            iM436 = i3 / i8;
            i = i8 + ((i3 % i8) / iM436);
        } else {
            i = 0;
            iM436 = 0;
        }
        int i9 = 0;
        int i10 = 0;
        ?? r1 = c0150;
        while (i9 < size) {
            androidx.appcompat.view.menu.C0081 c0082 = arrayListM384.get(i9);
            if (c0082.m308()) {
                android.view.View viewMo295 = r1.mo295(c0082, view, viewGroup);
                if (r1.f736) {
                    iM436 -= androidx.appcompat.widget.ActionMenuView.m436(viewMo295, i, iM436, iMakeMeasureSpec, r3);
                } else {
                    viewMo295.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                }
                int measuredWidth = viewMo295.getMeasuredWidth();
                i3 -= measuredWidth;
                if (i10 == 0) {
                    i10 = measuredWidth;
                }
                int groupId = c0082.getGroupId();
                if (groupId != 0) {
                    sparseBooleanArray.put(groupId, true);
                }
                c0082.m320(true);
                r0 = r3;
            } else if (c0082.m310()) {
                int groupId2 = c0082.getGroupId();
                boolean z2 = sparseBooleanArray.get(groupId2);
                boolean z3 = (i7 > 0 || z2) && i3 > 0 && (!r1.f736 || iM436 > 0);
                boolean z4 = z3;
                if (z3) {
                    android.view.View viewMo296 = r1.mo295(c0082, null, viewGroup);
                    if (r1.f736) {
                        int iM437 = androidx.appcompat.widget.ActionMenuView.m436(viewMo296, i, iM436, iMakeMeasureSpec, 0);
                        iM436 -= iM437;
                        if (iM437 == 0) {
                            z4 = false;
                        }
                    } else {
                        viewMo296.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                    }
                    boolean z5 = z4;
                    int measuredWidth2 = viewMo296.getMeasuredWidth();
                    i3 -= measuredWidth2;
                    if (i10 == 0) {
                        i10 = measuredWidth2;
                    }
                    z3 = z5 & (!r1.f736 ? i3 + i10 <= 0 : i3 < 0);
                }
                if (z3 && groupId2 != 0) {
                    sparseBooleanArray.put(groupId2, true);
                } else if (z2) {
                    sparseBooleanArray.put(groupId2, false);
                    for (int i11 = 0; i11 < i9; i11++) {
                        androidx.appcompat.view.menu.C0081 c0083 = arrayListM384.get(i11);
                        if (c0083.getGroupId() == groupId2) {
                            if (c0083.m323()) {
                                i7++;
                            }
                            c0083.m320(false);
                        }
                    }
                }
                if (z3) {
                    i7--;
                }
                c0082.m320(z3);
                r0 = 0;
            } else {
                r0 = r3;
                c0082.m320(r0);
            }
            i9++;
            r3 = r0;
            size = size;
            view = null;
            r1 = this;
        }
        return true;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m620(android.content.res.Configuration configuration) {
        if (!this.f735) {
            this.f733 = p114.C2374.m8572(this.f335).m8578();
        }
        androidx.appcompat.view.menu.C0090 c0090 = this.f339;
        if (c0090 != null) {
            c0090.m355(true);
        }
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080, androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo260(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
        boolean z = false;
        if (!subMenuC0087.hasVisibleItems()) {
            return false;
        }
        androidx.appcompat.view.menu.SubMenuC0087 subMenuC0088 = subMenuC0087;
        while (subMenuC0088.m335() != this.f339) {
            subMenuC0088 = (androidx.appcompat.view.menu.SubMenuC0087) subMenuC0088.m335();
        }
        android.view.View viewM611 = m611(subMenuC0088.getItem());
        if (viewM611 == null) {
            return false;
        }
        this.f739 = subMenuC0087.getItem().getItemId();
        int size = subMenuC0087.size();
        for (int i = 0; i < size; i++) {
            android.view.MenuItem item = subMenuC0087.getItem(i);
            if (item.isVisible() && item.getIcon() != null) {
                z = true;
                break;
            }
        }
        androidx.appcompat.widget.C0150.C0154 c0154 = new androidx.appcompat.widget.C0150.C0154(this.f335, subMenuC0087, viewM611);
        this.f742 = c0154;
        c0154.m247(z);
        this.f742.m248();
        super.mo260(subMenuC0087);
        return true;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean m621() {
        java.lang.Object obj;
        androidx.appcompat.widget.C0150.RunnableC0152 runnableC0152 = this.f737;
        if (runnableC0152 != null && (obj = this.f340) != null) {
            ((android.view.View) obj).removeCallbacks(runnableC0152);
            this.f737 = null;
            return true;
        }
        androidx.appcompat.widget.C0150.C0157 c0157 = this.f723;
        if (c0157 == null) {
            return false;
        }
        c0157.m243();
        return true;
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo297(android.view.ViewGroup viewGroup, int i) {
        if (viewGroup.getChildAt(i) == this.f738) {
            return false;
        }
        return super.mo297(viewGroup, i);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean m622() {
        androidx.appcompat.widget.C0150.C0157 c0157 = this.f723;
        return c0157 != null && c0157.m249();
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo298(int i, androidx.appcompat.view.menu.C0081 c0081) {
        return c0081.m323();
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m623() {
        androidx.appcompat.widget.C0150.C0155 c0155 = this.f738;
        if (c0155 != null) {
            return c0155.getDrawable();
        }
        if (this.f730) {
            return this.f741;
        }
        return null;
    }

    @Override // androidx.appcompat.view.menu.AbstractC0080
    /* JADX INFO: renamed from: 䊌 */
    public void mo300(androidx.appcompat.view.menu.C0081 c0081, androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 interfaceC0089) {
        interfaceC0089.mo228(c0081, 0);
        androidx.appcompat.view.menu.ActionMenuItemView actionMenuItemView = (androidx.appcompat.view.menu.ActionMenuItemView) interfaceC0089;
        actionMenuItemView.setItemInvoker((androidx.appcompat.widget.ActionMenuView) this.f340);
        if (this.f727 == null) {
            this.f727 = new androidx.appcompat.widget.C0150.C0151();
        }
        actionMenuItemView.setPopupCallback(this.f727);
    }
}
