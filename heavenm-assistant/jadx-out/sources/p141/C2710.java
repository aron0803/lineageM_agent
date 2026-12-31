package p141;

/* JADX INFO: renamed from: 䆛.㖝, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2710 implements p131.InterfaceC2583 {

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public static java.lang.reflect.Method f11651;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static java.lang.reflect.Method f11652;

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final p141.C2710.C2717 f11653;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f11654;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final p141.C2710.ViewOnTouchListenerC2713 f11655;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f11656;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f11657;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final android.os.Handler f11658;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final p141.C2710.RunnableC2715 f11659;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f11660;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f11661;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f11662;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f11663;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public android.widget.AdapterView.OnItemClickListener f11664;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.ListAdapter f11665;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f11666;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public android.widget.AdapterView.OnItemSelectedListener f11667;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public android.database.DataSetObserver f11668;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final android.graphics.Rect f11669;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public android.widget.PopupWindow f11670;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public android.view.View f11671;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f11672;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f11673;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f11674;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean f11675;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.C2742 f11676;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public java.lang.Runnable f11677;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f11678;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public android.graphics.Rect f11679;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.View f11680;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f11681;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f11682;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final p141.C2710.RunnableC2712 f11683;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11684;

    /* JADX INFO: renamed from: 䆛.㖝$ⰼ, reason: contains not printable characters */
    public class RunnableC2712 implements java.lang.Runnable {
        public RunnableC2712() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p141.C2710.this.m9654();
        }
    }

    /* JADX INFO: renamed from: 䆛.㖝$ⱍ, reason: contains not printable characters */
    public class ViewOnTouchListenerC2713 implements android.view.View.OnTouchListener {
        public ViewOnTouchListenerC2713() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
            android.widget.PopupWindow popupWindow;
            int action = motionEvent.getAction();
            int x = (int) motionEvent.getX();
            int y = (int) motionEvent.getY();
            if (action == 0 && (popupWindow = p141.C2710.this.f11670) != null && popupWindow.isShowing() && x >= 0 && x < p141.C2710.this.f11670.getWidth() && y >= 0 && y < p141.C2710.this.f11670.getHeight()) {
                p141.C2710 c2710 = p141.C2710.this;
                c2710.f11658.postDelayed(c2710.f11659, 250L);
                return false;
            }
            if (action != 1) {
                return false;
            }
            p141.C2710 c2711 = p141.C2710.this;
            c2711.f11658.removeCallbacks(c2711.f11659);
            return false;
        }
    }

    /* JADX INFO: renamed from: 䆛.㖝$Ⲩ, reason: contains not printable characters */
    public class RunnableC2714 implements java.lang.Runnable {
        public RunnableC2714() {
        }

        @Override // java.lang.Runnable
        public void run() {
            android.view.View viewM9669 = p141.C2710.this.m9669();
            if (viewM9669 == null || viewM9669.getWindowToken() == null) {
                return;
            }
            p141.C2710.this.mo282();
        }
    }

    /* JADX INFO: renamed from: 䆛.㖝$㫗, reason: contains not printable characters */
    public class RunnableC2715 implements java.lang.Runnable {
        public RunnableC2715() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p141.C2742 c2742 = p141.C2710.this.f11676;
            if (c2742 == null || !p116.C2415.m8685(c2742) || p141.C2710.this.f11676.getCount() <= p141.C2710.this.f11676.getChildCount()) {
                return;
            }
            int childCount = p141.C2710.this.f11676.getChildCount();
            p141.C2710 c2710 = p141.C2710.this;
            if (childCount <= c2710.f11656) {
                c2710.f11670.setInputMethodMode(2);
                p141.C2710.this.mo282();
            }
        }
    }

    /* JADX INFO: renamed from: 䆛.㖝$㷘, reason: contains not printable characters */
    public class C2716 extends android.database.DataSetObserver {
        public C2716() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            if (p141.C2710.this.mo270()) {
                p141.C2710.this.mo282();
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            p141.C2710.this.dismiss();
        }
    }

    static {
        if (android.os.Build.VERSION.SDK_INT <= 28) {
            try {
                f11651 = android.widget.PopupWindow.class.getDeclaredMethod("setClipToScreenEnabled", java.lang.Boolean.TYPE);
            } catch (java.lang.NoSuchMethodException unused) {
            }
            try {
                f11652 = android.widget.PopupWindow.class.getDeclaredMethod("setEpicenterBounds", android.graphics.Rect.class);
            } catch (java.lang.NoSuchMethodException unused2) {
            }
        }
    }

    public C2710(android.content.Context context) {
        this(context, null, p078.C1688.f8544);
    }

    @Override // p131.InterfaceC2583
    public void dismiss() {
        this.f11670.dismiss();
        m9655();
        this.f11670.setContentView(null);
        this.f11676 = null;
        this.f11658.removeCallbacks(this.f11659);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int m9650() {
        return this.f11666;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: Խ */
    public android.widget.ListView mo265() {
        return this.f11676;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public android.view.View m9651() {
        if (mo270()) {
            return this.f11676.getSelectedView();
        }
        return null;
    }

    /* JADX INFO: renamed from: ܓ */
    public void mo460(android.widget.ListAdapter listAdapter) {
        android.database.DataSetObserver dataSetObserver = this.f11668;
        if (dataSetObserver == null) {
            this.f11668 = new p141.C2710.C2716();
        } else {
            android.widget.ListAdapter listAdapter2 = this.f11665;
            if (listAdapter2 != null) {
                listAdapter2.unregisterDataSetObserver(dataSetObserver);
            }
        }
        this.f11665 = listAdapter;
        if (listAdapter != null) {
            listAdapter.registerDataSetObserver(this.f11668);
        }
        p141.C2742 c2742 = this.f11676;
        if (c2742 != null) {
            c2742.setAdapter(this.f11665);
        }
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public void m9652(int i) {
        this.f11666 = i;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public void m9653(int i) {
        this.f11657 = i;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m9654() {
        p141.C2742 c2742 = this.f11676;
        if (c2742 != null) {
            c2742.setListSelectionHidden(true);
            c2742.requestLayout();
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m9655() {
        android.view.View view = this.f11680;
        if (view != null) {
            android.view.ViewParent parent = view.getParent();
            if (parent instanceof android.view.ViewGroup) {
                ((android.view.ViewGroup) parent).removeView(this.f11680);
            }
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m9656(android.widget.PopupWindow.OnDismissListener onDismissListener) {
        this.f11670.setOnDismissListener(onDismissListener);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int m9657() {
        if (mo270()) {
            return this.f11676.getSelectedItemPosition();
        }
        return -1;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m9658(android.widget.AdapterView.OnItemClickListener onItemClickListener) {
        this.f11664 = onItemClickListener;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m9659(android.graphics.Rect rect) {
        this.f11679 = rect != null ? new android.graphics.Rect(rect) : null;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m9660() {
        if (this.f11681) {
            return this.f11654;
        }
        return 0;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9661(android.graphics.drawable.Drawable drawable) {
        this.f11670.setBackgroundDrawable(drawable);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m9662(boolean z) {
        this.f11675 = z;
        this.f11670.setFocusable(z);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.Object m9663() {
        if (mo270()) {
            return this.f11676.getSelectedItem();
        }
        return null;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m9664(boolean z) {
        if (android.os.Build.VERSION.SDK_INT > 28) {
            this.f11670.setIsClippedToScreen(z);
            return;
        }
        java.lang.reflect.Method method = f11651;
        if (method != null) {
            try {
                method.invoke(this.f11670, java.lang.Boolean.valueOf(z));
            } catch (java.lang.Exception unused) {
            }
        }
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: ⰼ */
    public boolean mo270() {
        return this.f11670.isShowing();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public long m9665() {
        if (mo270()) {
            return this.f11676.getSelectedItemId();
        }
        return Long.MIN_VALUE;
    }

    /* JADX INFO: renamed from: わ */
    public p141.C2742 mo9538(android.content.Context context, boolean z) {
        return new p141.C2742(context, z);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m9666(android.view.View view) {
        this.f11671 = view;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m9667(boolean z) {
        this.f11678 = true;
        this.f11674 = z;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m9668(int i) {
        this.f11682 = i;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public android.view.View m9669() {
        return this.f11671;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m9670(int i) {
        this.f11670.setInputMethodMode(i);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m9671() {
        return this.f11670.getBackground();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final int m9672(android.view.View view, int i, boolean z) {
        return this.f11670.getMaxAvailableHeight(view, i, z);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m9673(int i) {
        android.graphics.drawable.Drawable background = this.f11670.getBackground();
        if (background == null) {
            m9652(i);
            return;
        }
        background.getPadding(this.f11669);
        android.graphics.Rect rect = this.f11669;
        this.f11666 = rect.left + rect.right + i;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m9674() {
        return this.f11672;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean m9675() {
        return this.f11675;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m9676(int i) {
        this.f11672 = i;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m9677(int i) {
        this.f11670.setAnimationStyle(i);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final int m9678() {
        int measuredHeight;
        int i;
        int iMakeMeasureSpec;
        android.view.View view;
        int i2;
        if (this.f11676 == null) {
            android.content.Context context = this.f11663;
            this.f11677 = new p141.C2710.RunnableC2714();
            p141.C2742 c2742Mo9538 = mo9538(context, !this.f11675);
            this.f11676 = c2742Mo9538;
            android.graphics.drawable.Drawable drawable = this.f11673;
            if (drawable != null) {
                c2742Mo9538.setSelector(drawable);
            }
            this.f11676.setAdapter(this.f11665);
            this.f11676.setOnItemClickListener(this.f11664);
            this.f11676.setFocusable(true);
            this.f11676.setFocusableInTouchMode(true);
            this.f11676.setOnItemSelectedListener(new p141.C2710.C2711());
            this.f11676.setOnScrollListener(this.f11653);
            android.widget.AdapterView.OnItemSelectedListener onItemSelectedListener = this.f11667;
            if (onItemSelectedListener != null) {
                this.f11676.setOnItemSelectedListener(onItemSelectedListener);
            }
            p141.C2742 c2742 = this.f11676;
            android.view.View view2 = this.f11680;
            if (view2 != null) {
                android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(context);
                linearLayout.setOrientation(1);
                android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(-1, 0, 1.0f);
                int i3 = this.f11657;
                if (i3 == 0) {
                    linearLayout.addView(view2);
                    linearLayout.addView(c2742, layoutParams);
                } else if (i3 == 1) {
                    linearLayout.addView(c2742, layoutParams);
                    linearLayout.addView(view2);
                }
                int i4 = this.f11666;
                if (i4 >= 0) {
                    i2 = Integer.MIN_VALUE;
                } else {
                    i4 = 0;
                    i2 = 0;
                }
                view2.measure(android.view.View.MeasureSpec.makeMeasureSpec(i4, i2), 0);
                android.widget.LinearLayout.LayoutParams layoutParams2 = (android.widget.LinearLayout.LayoutParams) view2.getLayoutParams();
                measuredHeight = view2.getMeasuredHeight() + layoutParams2.topMargin + layoutParams2.bottomMargin;
                view = linearLayout;
            } else {
                measuredHeight = 0;
                view = c2742;
            }
            this.f11670.setContentView(view);
        } else {
            android.view.View view3 = this.f11680;
            if (view3 != null) {
                android.widget.LinearLayout.LayoutParams layoutParams3 = (android.widget.LinearLayout.LayoutParams) view3.getLayoutParams();
                measuredHeight = view3.getMeasuredHeight() + layoutParams3.topMargin + layoutParams3.bottomMargin;
            } else {
                measuredHeight = 0;
            }
        }
        android.graphics.drawable.Drawable background = this.f11670.getBackground();
        if (background != null) {
            background.getPadding(this.f11669);
            android.graphics.Rect rect = this.f11669;
            int i5 = rect.top;
            i = rect.bottom + i5;
            if (!this.f11681) {
                this.f11654 = -i5;
            }
        } else {
            this.f11669.setEmpty();
            i = 0;
        }
        int iM9672 = m9672(m9669(), this.f11654, this.f11670.getInputMethodMode() == 2);
        if (this.f11662 || this.f11684 == -1) {
            return iM9672 + i;
        }
        int i6 = this.f11666;
        if (i6 == -2) {
            int i7 = this.f11663.getResources().getDisplayMetrics().widthPixels;
            android.graphics.Rect rect2 = this.f11669;
            iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i7 - (rect2.left + rect2.right), Integer.MIN_VALUE);
        } else if (i6 != -1) {
            iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i6, 1073741824);
        } else {
            int i8 = this.f11663.getResources().getDisplayMetrics().widthPixels;
            android.graphics.Rect rect3 = this.f11669;
            iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i8 - (rect3.left + rect3.right), 1073741824);
        }
        int iMo9541 = this.f11676.mo9541(iMakeMeasureSpec, 0, -1, iM9672 - measuredHeight, -1);
        if (iMo9541 > 0) {
            measuredHeight += i + this.f11676.getPaddingTop() + this.f11676.getPaddingBottom();
        }
        return iMo9541 + measuredHeight;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9679(int i) {
        this.f11654 = i;
        this.f11681 = true;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m9680(int i) {
        p141.C2742 c2742 = this.f11676;
        if (!mo270() || c2742 == null) {
            return;
        }
        c2742.setListSelectionHidden(false);
        c2742.setSelection(i);
        if (c2742.getChoiceMode() != 0) {
            c2742.setItemChecked(i, true);
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m9681() {
        return this.f11670.getInputMethodMode() == 2;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: 䊌 */
    public void mo282() {
        int iM9678 = m9678();
        boolean zM9681 = m9681();
        p110.C2225.m7969(this.f11670, this.f11661);
        if (this.f11670.isShowing()) {
            if (p116.C2415.m8685(m9669())) {
                int width = this.f11666;
                if (width == -1) {
                    width = -1;
                } else if (width == -2) {
                    width = m9669().getWidth();
                }
                int i = this.f11684;
                if (i == -1) {
                    if (!zM9681) {
                        iM9678 = -1;
                    }
                    if (zM9681) {
                        this.f11670.setWidth(this.f11666 == -1 ? -1 : 0);
                        this.f11670.setHeight(0);
                    } else {
                        this.f11670.setWidth(this.f11666 == -1 ? -1 : 0);
                        this.f11670.setHeight(-1);
                    }
                } else if (i != -2) {
                    iM9678 = i;
                }
                this.f11670.setOutsideTouchable((this.f11660 || this.f11662) ? false : true);
                this.f11670.update(m9669(), this.f11672, this.f11654, width < 0 ? -1 : width, iM9678 < 0 ? -1 : iM9678);
                return;
            }
            return;
        }
        int width2 = this.f11666;
        if (width2 == -1) {
            width2 = -1;
        } else if (width2 == -2) {
            width2 = m9669().getWidth();
        }
        int i2 = this.f11684;
        if (i2 == -1) {
            iM9678 = -1;
        } else if (i2 != -2) {
            iM9678 = i2;
        }
        this.f11670.setWidth(width2);
        this.f11670.setHeight(iM9678);
        m9664(true);
        this.f11670.setOutsideTouchable((this.f11660 || this.f11662) ? false : true);
        this.f11670.setTouchInterceptor(this.f11655);
        if (this.f11678) {
            p110.C2225.m7971(this.f11670, this.f11674);
        }
        if (android.os.Build.VERSION.SDK_INT <= 28) {
            java.lang.reflect.Method method = f11652;
            if (method != null) {
                try {
                    method.invoke(this.f11670, this.f11679);
                } catch (java.lang.Exception unused) {
                }
            }
        } else {
            this.f11670.setEpicenterBounds(this.f11679);
        }
        p110.C2225.m7970(this.f11670, m9669(), this.f11672, this.f11654, this.f11682);
        this.f11676.setSelection(-1);
        if (!this.f11675 || this.f11676.isInTouchMode()) {
            m9654();
        }
        if (this.f11675) {
            return;
        }
        this.f11658.post(this.f11683);
    }

    public C2710(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, 0);
    }

    public C2710(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        this.f11684 = -2;
        this.f11666 = -2;
        this.f11661 = 1002;
        this.f11682 = 0;
        this.f11662 = false;
        this.f11660 = false;
        this.f11656 = Integer.MAX_VALUE;
        this.f11657 = 0;
        this.f11659 = new p141.C2710.RunnableC2715();
        this.f11655 = new p141.C2710.ViewOnTouchListenerC2713();
        this.f11653 = new p141.C2710.C2717();
        this.f11683 = new p141.C2710.RunnableC2712();
        this.f11669 = new android.graphics.Rect();
        this.f11663 = context;
        this.f11658 = new android.os.Handler(context.getMainLooper());
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8702, i, i2);
        this.f11672 = typedArrayObtainStyledAttributes.getDimensionPixelOffset(p078.C1691.f8608, 0);
        int dimensionPixelOffset = typedArrayObtainStyledAttributes.getDimensionPixelOffset(p078.C1691.f8659, 0);
        this.f11654 = dimensionPixelOffset;
        if (dimensionPixelOffset != 0) {
            this.f11681 = true;
        }
        typedArrayObtainStyledAttributes.recycle();
        p141.C2746 c2746 = new p141.C2746(context, attributeSet, i, i2);
        this.f11670 = c2746;
        c2746.setInputMethodMode(1);
    }

    /* JADX INFO: renamed from: 䆛.㖝$ᡋ, reason: contains not printable characters */
    public class C2711 implements android.widget.AdapterView.OnItemSelectedListener {
        public C2711() {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            p141.C2742 c2742;
            if (i == -1 || (c2742 = p141.C2710.this.f11676) == null) {
                return;
            }
            c2742.setListSelectionHidden(false);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: 䆛.㖝$䊌, reason: contains not printable characters */
    public class C2717 implements android.widget.AbsListView.OnScrollListener {
        public C2717() {
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScrollStateChanged(android.widget.AbsListView absListView, int i) {
            if (i != 1 || p141.C2710.this.m9681() || p141.C2710.this.f11670.getContentView() == null) {
                return;
            }
            p141.C2710 c2710 = p141.C2710.this;
            c2710.f11658.removeCallbacks(c2710.f11659);
            p141.C2710.this.f11659.run();
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScroll(android.widget.AbsListView absListView, int i, int i2, int i3) {
        }
    }
}
