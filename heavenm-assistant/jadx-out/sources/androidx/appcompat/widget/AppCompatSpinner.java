package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatSpinner extends android.widget.Spinner {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final int[] f518 = {android.R.attr.spinnerMode};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f519;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.graphics.Rect f520;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f521;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f522;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean f523;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 f524;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.AbstractViewOnTouchListenerC2734 f525;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.SpinnerAdapter f526;

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$ᡋ, reason: contains not printable characters */
    public class ViewTreeObserverOnGlobalLayoutListenerC0104 implements android.view.ViewTreeObserver.OnGlobalLayoutListener {
        public ViewTreeObserverOnGlobalLayoutListenerC0104() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (!androidx.appcompat.widget.AppCompatSpinner.this.getInternalPopup().mo465()) {
                androidx.appcompat.widget.AppCompatSpinner.this.m458();
            }
            android.view.ViewTreeObserver viewTreeObserver = androidx.appcompat.widget.AppCompatSpinner.this.getViewTreeObserver();
            if (viewTreeObserver != null) {
                viewTreeObserver.removeOnGlobalLayoutListener(this);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$ⰼ, reason: contains not printable characters */
    public class DialogInterfaceOnClickListenerC0105 implements androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109, android.content.DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063 f528;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.widget.ListAdapter f529;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.CharSequence f530;

        public DialogInterfaceOnClickListenerC0105() {
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        public void dismiss() {
            androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063 = this.f528;
            if (dialogInterfaceC0063 != null) {
                dialogInterfaceC0063.dismiss();
                this.f528 = null;
            }
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(android.content.DialogInterface dialogInterface, int i) {
            androidx.appcompat.widget.AppCompatSpinner.this.setSelection(i);
            if (androidx.appcompat.widget.AppCompatSpinner.this.getOnItemClickListener() != null) {
                androidx.appcompat.widget.AppCompatSpinner.this.performItemClick(null, i, this.f529.getItemId(i));
            }
            dismiss();
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public void mo460(android.widget.ListAdapter listAdapter) {
            this.f529 = listAdapter;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public java.lang.CharSequence mo461() {
            return this.f530;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public void mo462(java.lang.CharSequence charSequence) {
            this.f530 = charSequence;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public int mo463() {
            return 0;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo464(android.graphics.drawable.Drawable drawable) {
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean mo465() {
            androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063 = this.f528;
            if (dialogInterfaceC0063 != null) {
                return dialogInterfaceC0063.isShowing();
            }
            return false;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public android.graphics.drawable.Drawable mo466() {
            return null;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void mo467(int i) {
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int mo468() {
            return 0;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void mo469(int i) {
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void mo470(int i) {
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void mo471(int i, int i2) {
            if (this.f529 == null) {
                return;
            }
            androidx.appcompat.app.DialogInterfaceC0063.C0064 c0064 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(androidx.appcompat.widget.AppCompatSpinner.this.getPopupContext());
            java.lang.CharSequence charSequence = this.f530;
            if (charSequence != null) {
                c0064.m205(charSequence);
            }
            androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = c0064.m204(this.f529, androidx.appcompat.widget.AppCompatSpinner.this.getSelectedItemPosition(), this).m212();
            this.f528 = dialogInterfaceC0063M212;
            android.widget.ListView listViewM202 = dialogInterfaceC0063M212.m202();
            listViewM202.setTextDirection(i);
            listViewM202.setTextAlignment(i2);
            this.f528.show();
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$ⱍ, reason: contains not printable characters */
    public static class C0106 extends android.view.View.BaseSavedState {
        public static final android.os.Parcelable.Creator<androidx.appcompat.widget.AppCompatSpinner.C0106> CREATOR = new androidx.appcompat.widget.AppCompatSpinner.C0106.C0107();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f532;

        /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$ⱍ$Ⲩ, reason: contains not printable characters */
        public class C0107 implements android.os.Parcelable.Creator<androidx.appcompat.widget.AppCompatSpinner.C0106> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.appcompat.widget.AppCompatSpinner.C0106[] newArray(int i) {
                return new androidx.appcompat.widget.AppCompatSpinner.C0106[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.appcompat.widget.AppCompatSpinner.C0106 createFromParcel(android.os.Parcel parcel) {
                return new androidx.appcompat.widget.AppCompatSpinner.C0106(parcel);
            }
        }

        public C0106(android.os.Parcelable parcelable) {
            super(parcelable);
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeByte(this.f532 ? (byte) 1 : (byte) 0);
        }

        public C0106(android.os.Parcel parcel) {
            super(parcel);
            this.f532 = parcel.readByte() != 0;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$Ⲩ, reason: contains not printable characters */
    public class C0108 extends p141.AbstractViewOnTouchListenerC2734 {

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner.C0111 f533;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0108(android.view.View view, androidx.appcompat.widget.AppCompatSpinner.C0111 c0111) {
            super(view);
            this.f533 = c0111;
        }

        @Override // p141.AbstractViewOnTouchListenerC2734
        /* JADX INFO: renamed from: ᡋ */
        public p131.InterfaceC2583 mo230() {
            return this.f533;
        }

        @Override // p141.AbstractViewOnTouchListenerC2734
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        /* JADX INFO: renamed from: ⰼ */
        public boolean mo231() {
            if (androidx.appcompat.widget.AppCompatSpinner.this.getInternalPopup().mo465()) {
                return true;
            }
            androidx.appcompat.widget.AppCompatSpinner.this.m458();
            return true;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$㫗, reason: contains not printable characters */
    public interface InterfaceC0109 {
        void dismiss();

        /* JADX INFO: renamed from: ܓ */
        void mo460(android.widget.ListAdapter listAdapter);

        /* JADX INFO: renamed from: ᔫ */
        java.lang.CharSequence mo461();

        /* JADX INFO: renamed from: ᜩ */
        void mo462(java.lang.CharSequence charSequence);

        /* JADX INFO: renamed from: ᠰ */
        int mo463();

        /* JADX INFO: renamed from: ᡋ */
        void mo464(android.graphics.drawable.Drawable drawable);

        /* JADX INFO: renamed from: ⰼ */
        boolean mo465();

        /* JADX INFO: renamed from: 㫗 */
        android.graphics.drawable.Drawable mo466();

        /* JADX INFO: renamed from: 㭈 */
        void mo467(int i);

        /* JADX INFO: renamed from: 㷘 */
        int mo468();

        /* JADX INFO: renamed from: 㿊 */
        void mo469(int i);

        /* JADX INFO: renamed from: 䅮 */
        void mo470(int i);

        /* JADX INFO: renamed from: 䆛 */
        void mo471(int i, int i2);
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$㷘, reason: contains not printable characters */
    public static class C0110 implements android.widget.ListAdapter, android.widget.SpinnerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.widget.SpinnerAdapter f535;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.widget.ListAdapter f536;

        public C0110(android.widget.SpinnerAdapter spinnerAdapter, android.content.res.Resources.Theme theme) {
            this.f535 = spinnerAdapter;
            if (spinnerAdapter instanceof android.widget.ListAdapter) {
                this.f536 = (android.widget.ListAdapter) spinnerAdapter;
            }
            if (theme != null) {
                if (spinnerAdapter instanceof android.widget.ThemedSpinnerAdapter) {
                    android.widget.ThemedSpinnerAdapter themedSpinnerAdapter = (android.widget.ThemedSpinnerAdapter) spinnerAdapter;
                    if (themedSpinnerAdapter.getDropDownViewTheme() != theme) {
                        themedSpinnerAdapter.setDropDownViewTheme(theme);
                        return;
                    }
                    return;
                }
                if (spinnerAdapter instanceof p141.InterfaceC2676) {
                    p141.InterfaceC2676 interfaceC2676 = (p141.InterfaceC2676) spinnerAdapter;
                    if (interfaceC2676.getDropDownViewTheme() == null) {
                        interfaceC2676.setDropDownViewTheme(theme);
                    }
                }
            }
        }

        @Override // android.widget.ListAdapter
        public boolean areAllItemsEnabled() {
            android.widget.ListAdapter listAdapter = this.f536;
            if (listAdapter != null) {
                return listAdapter.areAllItemsEnabled();
            }
            return true;
        }

        @Override // android.widget.Adapter
        public int getCount() {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            if (spinnerAdapter == null) {
                return 0;
            }
            return spinnerAdapter.getCount();
        }

        @Override // android.widget.SpinnerAdapter
        public android.view.View getDropDownView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            if (spinnerAdapter == null) {
                return null;
            }
            return spinnerAdapter.getDropDownView(i, view, viewGroup);
        }

        @Override // android.widget.Adapter
        public java.lang.Object getItem(int i) {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            if (spinnerAdapter == null) {
                return null;
            }
            return spinnerAdapter.getItem(i);
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            if (spinnerAdapter == null) {
                return -1L;
            }
            return spinnerAdapter.getItemId(i);
        }

        @Override // android.widget.Adapter
        public int getItemViewType(int i) {
            return 0;
        }

        @Override // android.widget.Adapter
        public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
            return getDropDownView(i, view, viewGroup);
        }

        @Override // android.widget.Adapter
        public int getViewTypeCount() {
            return 1;
        }

        @Override // android.widget.Adapter
        public boolean hasStableIds() {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            return spinnerAdapter != null && spinnerAdapter.hasStableIds();
        }

        @Override // android.widget.Adapter
        public boolean isEmpty() {
            return getCount() == 0;
        }

        @Override // android.widget.ListAdapter
        public boolean isEnabled(int i) {
            android.widget.ListAdapter listAdapter = this.f536;
            if (listAdapter != null) {
                return listAdapter.isEnabled(i);
            }
            return true;
        }

        @Override // android.widget.Adapter
        public void registerDataSetObserver(android.database.DataSetObserver dataSetObserver) {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            if (spinnerAdapter != null) {
                spinnerAdapter.registerDataSetObserver(dataSetObserver);
            }
        }

        @Override // android.widget.Adapter
        public void unregisterDataSetObserver(android.database.DataSetObserver dataSetObserver) {
            android.widget.SpinnerAdapter spinnerAdapter = this.f535;
            if (spinnerAdapter != null) {
                spinnerAdapter.unregisterDataSetObserver(dataSetObserver);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$䊌, reason: contains not printable characters */
    public class C0111 extends p141.C2710 implements androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 {

        /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
        public android.widget.ListAdapter f537;

        /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
        public final android.graphics.Rect f538;

        /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
        public java.lang.CharSequence f539;

        /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
        public int f541;

        /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$䊌$ᡋ, reason: contains not printable characters */
        public class ViewTreeObserverOnGlobalLayoutListenerC0112 implements android.view.ViewTreeObserver.OnGlobalLayoutListener {
            public ViewTreeObserverOnGlobalLayoutListenerC0112() {
            }

            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                androidx.appcompat.widget.AppCompatSpinner.C0111 c0111 = androidx.appcompat.widget.AppCompatSpinner.C0111.this;
                if (!c0111.m475(androidx.appcompat.widget.AppCompatSpinner.this)) {
                    androidx.appcompat.widget.AppCompatSpinner.C0111.this.dismiss();
                } else {
                    androidx.appcompat.widget.AppCompatSpinner.C0111.this.m476();
                    androidx.appcompat.widget.AppCompatSpinner.C0111.super.mo282();
                }
            }
        }

        /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$䊌$ⰼ, reason: contains not printable characters */
        public class C0113 implements android.widget.PopupWindow.OnDismissListener {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ android.view.ViewTreeObserver.OnGlobalLayoutListener f543;

            public C0113(android.view.ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener) {
                this.f543 = onGlobalLayoutListener;
            }

            @Override // android.widget.PopupWindow.OnDismissListener
            public void onDismiss() {
                android.view.ViewTreeObserver viewTreeObserver = androidx.appcompat.widget.AppCompatSpinner.this.getViewTreeObserver();
                if (viewTreeObserver != null) {
                    viewTreeObserver.removeGlobalOnLayoutListener(this.f543);
                }
            }
        }

        /* JADX INFO: renamed from: androidx.appcompat.widget.AppCompatSpinner$䊌$Ⲩ, reason: contains not printable characters */
        public class C0114 implements android.widget.AdapterView.OnItemClickListener {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f545;

            public C0114(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner) {
                this.f545 = appCompatSpinner;
            }

            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
                androidx.appcompat.widget.AppCompatSpinner.this.setSelection(i);
                if (androidx.appcompat.widget.AppCompatSpinner.this.getOnItemClickListener() != null) {
                    androidx.appcompat.widget.AppCompatSpinner.C0111 c0111 = androidx.appcompat.widget.AppCompatSpinner.C0111.this;
                    androidx.appcompat.widget.AppCompatSpinner.this.performItemClick(view, i, c0111.f537.getItemId(i));
                }
                androidx.appcompat.widget.AppCompatSpinner.C0111.this.dismiss();
            }
        }

        public C0111(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
            super(context, attributeSet, i);
            this.f538 = new android.graphics.Rect();
            m9666(androidx.appcompat.widget.AppCompatSpinner.this);
            m9662(true);
            m9653(0);
            m9658(new androidx.appcompat.widget.AppCompatSpinner.C0111.C0114(androidx.appcompat.widget.AppCompatSpinner.this));
        }

        /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
        public boolean m475(android.view.View view) {
            return p116.C2415.m8685(view) && view.getGlobalVisibleRect(this.f538);
        }

        @Override // p141.C2710, androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ܓ */
        public void mo460(android.widget.ListAdapter listAdapter) {
            super.mo460(listAdapter);
            this.f537 = listAdapter;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ᔫ */
        public java.lang.CharSequence mo461() {
            return this.f539;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: ᜩ */
        public void mo462(java.lang.CharSequence charSequence) {
            this.f539 = charSequence;
        }

        /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
        public void m476() {
            int i;
            android.graphics.drawable.Drawable drawableM9671 = m9671();
            if (drawableM9671 != null) {
                drawableM9671.getPadding(androidx.appcompat.widget.AppCompatSpinner.this.f520);
                i = p141.C2695.m9611(androidx.appcompat.widget.AppCompatSpinner.this) ? androidx.appcompat.widget.AppCompatSpinner.this.f520.right : -androidx.appcompat.widget.AppCompatSpinner.this.f520.left;
            } else {
                android.graphics.Rect rect = androidx.appcompat.widget.AppCompatSpinner.this.f520;
                rect.right = 0;
                rect.left = 0;
                i = 0;
            }
            int paddingLeft = androidx.appcompat.widget.AppCompatSpinner.this.getPaddingLeft();
            int paddingRight = androidx.appcompat.widget.AppCompatSpinner.this.getPaddingRight();
            int width = androidx.appcompat.widget.AppCompatSpinner.this.getWidth();
            androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = androidx.appcompat.widget.AppCompatSpinner.this;
            int i2 = appCompatSpinner.f519;
            if (i2 == -2) {
                int iM459 = appCompatSpinner.m459((android.widget.SpinnerAdapter) this.f537, m9671());
                int i3 = androidx.appcompat.widget.AppCompatSpinner.this.getContext().getResources().getDisplayMetrics().widthPixels;
                android.graphics.Rect rect2 = androidx.appcompat.widget.AppCompatSpinner.this.f520;
                int i4 = (i3 - rect2.left) - rect2.right;
                if (iM459 > i4) {
                    iM459 = i4;
                }
                m9673(java.lang.Math.max(iM459, (width - paddingLeft) - paddingRight));
            } else if (i2 == -1) {
                m9673((width - paddingLeft) - paddingRight);
            } else {
                m9673(i2);
            }
            m9676(p141.C2695.m9611(androidx.appcompat.widget.AppCompatSpinner.this) ? i + (((width - paddingRight) - m9650()) - m477()) : i + paddingLeft + m477());
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 㭈 */
        public void mo467(int i) {
            this.f541 = i;
        }

        /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
        public int m477() {
            return this.f541;
        }

        @Override // androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109
        /* JADX INFO: renamed from: 䆛 */
        public void mo471(int i, int i2) {
            android.view.ViewTreeObserver viewTreeObserver;
            boolean zMo270 = mo270();
            m476();
            m9670(2);
            super.mo282();
            android.widget.ListView listViewMo265 = mo265();
            listViewMo265.setChoiceMode(1);
            listViewMo265.setTextDirection(i);
            listViewMo265.setTextAlignment(i2);
            m9680(androidx.appcompat.widget.AppCompatSpinner.this.getSelectedItemPosition());
            if (zMo270 || (viewTreeObserver = androidx.appcompat.widget.AppCompatSpinner.this.getViewTreeObserver()) == null) {
                return;
            }
            androidx.appcompat.widget.AppCompatSpinner.C0111.ViewTreeObserverOnGlobalLayoutListenerC0112 viewTreeObserverOnGlobalLayoutListenerC0112 = new androidx.appcompat.widget.AppCompatSpinner.C0111.ViewTreeObserverOnGlobalLayoutListenerC0112();
            viewTreeObserver.addOnGlobalLayoutListener(viewTreeObserverOnGlobalLayoutListenerC0112);
            m9656(new androidx.appcompat.widget.AppCompatSpinner.C0111.C0113(viewTreeObserverOnGlobalLayoutListenerC0112));
        }
    }

    public AppCompatSpinner(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8516);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            c2733.m9741();
        }
    }

    @Override // android.widget.Spinner
    public int getDropDownHorizontalOffset() {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        return interfaceC0109 != null ? interfaceC0109.mo468() : super.getDropDownHorizontalOffset();
    }

    @Override // android.widget.Spinner
    public int getDropDownVerticalOffset() {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        return interfaceC0109 != null ? interfaceC0109.mo463() : super.getDropDownVerticalOffset();
    }

    @Override // android.widget.Spinner
    public int getDropDownWidth() {
        return this.f524 != null ? this.f519 : super.getDropDownWidth();
    }

    public final androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 getInternalPopup() {
        return this.f524;
    }

    @Override // android.widget.Spinner
    public android.graphics.drawable.Drawable getPopupBackground() {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        return interfaceC0109 != null ? interfaceC0109.mo466() : super.getPopupBackground();
    }

    @Override // android.widget.Spinner
    public android.content.Context getPopupContext() {
        return this.f522;
    }

    @Override // android.widget.Spinner
    public java.lang.CharSequence getPrompt() {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        return interfaceC0109 != null ? interfaceC0109.mo461() : super.getPrompt();
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    @Override // android.widget.Spinner, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        if (interfaceC0109 == null || !interfaceC0109.mo465()) {
            return;
        }
        this.f524.dismiss();
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.f524 == null || android.view.View.MeasureSpec.getMode(i) != Integer.MIN_VALUE) {
            return;
        }
        setMeasuredDimension(java.lang.Math.min(java.lang.Math.max(getMeasuredWidth(), m459(getAdapter(), getBackground())), android.view.View.MeasureSpec.getSize(i)), getMeasuredHeight());
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        android.view.ViewTreeObserver viewTreeObserver;
        androidx.appcompat.widget.AppCompatSpinner.C0106 c0106 = (androidx.appcompat.widget.AppCompatSpinner.C0106) parcelable;
        super.onRestoreInstanceState(c0106.getSuperState());
        if (!c0106.f532 || (viewTreeObserver = getViewTreeObserver()) == null) {
            return;
        }
        viewTreeObserver.addOnGlobalLayoutListener(new androidx.appcompat.widget.AppCompatSpinner.ViewTreeObserverOnGlobalLayoutListenerC0104());
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        androidx.appcompat.widget.AppCompatSpinner.C0106 c0106 = new androidx.appcompat.widget.AppCompatSpinner.C0106(super.onSaveInstanceState());
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        c0106.f532 = interfaceC0109 != null && interfaceC0109.mo465();
        return c0106;
    }

    @Override // android.widget.Spinner, android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        p141.AbstractViewOnTouchListenerC2734 abstractViewOnTouchListenerC2734 = this.f525;
        if (abstractViewOnTouchListenerC2734 == null || !abstractViewOnTouchListenerC2734.onTouch(this, motionEvent)) {
            return super.onTouchEvent(motionEvent);
        }
        return true;
    }

    @Override // android.widget.Spinner, android.view.View
    public boolean performClick() {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        if (interfaceC0109 == null) {
            return super.performClick();
        }
        if (interfaceC0109.mo465()) {
            return true;
        }
        m458();
        return true;
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownHorizontalOffset(int i) {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        if (interfaceC0109 == null) {
            super.setDropDownHorizontalOffset(i);
        } else {
            interfaceC0109.mo467(i);
            this.f524.mo469(i);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownVerticalOffset(int i) {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        if (interfaceC0109 != null) {
            interfaceC0109.mo470(i);
        } else {
            super.setDropDownVerticalOffset(i);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownWidth(int i) {
        if (this.f524 != null) {
            this.f519 = i;
        } else {
            super.setDropDownWidth(i);
        }
    }

    @Override // android.widget.Spinner
    public void setPopupBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        if (interfaceC0109 != null) {
            interfaceC0109.mo464(drawable);
        } else {
            super.setPopupBackgroundDrawable(drawable);
        }
    }

    @Override // android.widget.Spinner
    public void setPopupBackgroundResource(int i) {
        setPopupBackgroundDrawable(p002.C0824.m4338(getPopupContext(), i));
    }

    @Override // android.widget.Spinner
    public void setPrompt(java.lang.CharSequence charSequence) {
        androidx.appcompat.widget.AppCompatSpinner.InterfaceC0109 interfaceC0109 = this.f524;
        if (interfaceC0109 != null) {
            interfaceC0109.mo462(charSequence);
        } else {
            super.setPrompt(charSequence);
        }
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f521;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m458() {
        this.f524.mo471(getTextDirection(), getTextAlignment());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m459(android.widget.SpinnerAdapter spinnerAdapter, android.graphics.drawable.Drawable drawable) {
        int i = 0;
        if (spinnerAdapter == null) {
            return 0;
        }
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 0);
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 0);
        int iMax = java.lang.Math.max(0, getSelectedItemPosition());
        int iMin = java.lang.Math.min(spinnerAdapter.getCount(), iMax + 15);
        android.view.View view = null;
        int iMax2 = 0;
        for (int iMax3 = java.lang.Math.max(0, iMax - (15 - (iMin - iMax))); iMax3 < iMin; iMax3++) {
            int itemViewType = spinnerAdapter.getItemViewType(iMax3);
            if (itemViewType != i) {
                view = null;
                i = itemViewType;
            }
            view = spinnerAdapter.getView(iMax3, view, this);
            if (view.getLayoutParams() == null) {
                view.setLayoutParams(new android.view.ViewGroup.LayoutParams(-2, -2));
            }
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            iMax2 = java.lang.Math.max(iMax2, view.getMeasuredWidth());
        }
        if (drawable == null) {
            return iMax2;
        }
        drawable.getPadding(this.f520);
        android.graphics.Rect rect = this.f520;
        return iMax2 + rect.left + rect.right;
    }

    public AppCompatSpinner(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, -1);
    }

    @Override // android.widget.AdapterView
    public void setAdapter(android.widget.SpinnerAdapter spinnerAdapter) {
        if (!this.f523) {
            this.f526 = spinnerAdapter;
            return;
        }
        super.setAdapter(spinnerAdapter);
        if (this.f524 != null) {
            android.content.Context context = this.f522;
            if (context == null) {
                context = getContext();
            }
            this.f524.mo460(new androidx.appcompat.widget.AppCompatSpinner.C0110(spinnerAdapter, context.getTheme()));
        }
    }

    public AppCompatSpinner(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        this(context, attributeSet, i, i2, null);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0067 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:31:0x006a  */
    /* JADX WARN: Code duplicated, block: B:32:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:35:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:38:0x00d2  */
    public AppCompatSpinner(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2, android.content.res.Resources.Theme theme) throws java.lang.Throwable {
        android.content.res.TypedArray typedArrayObtainStyledAttributes;
        java.lang.CharSequence[] charSequenceArrM9580;
        android.widget.SpinnerAdapter spinnerAdapter;
        super(context, attributeSet, i);
        this.f520 = new android.graphics.Rect();
        p141.C2748.m9801(this, getContext());
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, p078.C1691.f8690, i, 0);
        this.f521 = new p141.C2733(this);
        if (theme != null) {
            this.f522 = new p114.C2378(context, theme);
        } else {
            int iM9569 = c2689M9561.m9569(p078.C1691.f8588, 0);
            if (iM9569 != 0) {
                this.f522 = new p114.C2378(context, iM9569);
            } else {
                this.f522 = context;
            }
        }
        android.content.res.TypedArray typedArray = null;
        if (i2 == -1) {
            try {
                typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f518, i, 0);
                try {
                    if (typedArrayObtainStyledAttributes.hasValue(0)) {
                        i2 = typedArrayObtainStyledAttributes.getInt(0, 0);
                    }
                } catch (java.lang.Exception unused) {
                    if (typedArrayObtainStyledAttributes != null) {
                    }
                    if (i2 != 0) {
                        androidx.appcompat.widget.AppCompatSpinner.DialogInterfaceOnClickListenerC0105 dialogInterfaceOnClickListenerC0105 = new androidx.appcompat.widget.AppCompatSpinner.DialogInterfaceOnClickListenerC0105();
                        this.f524 = dialogInterfaceOnClickListenerC0105;
                        dialogInterfaceOnClickListenerC0105.mo462(c2689M9561.m9567(p078.C1691.f8761));
                    } else if (i2 == 1) {
                        androidx.appcompat.widget.AppCompatSpinner.C0111 c0111 = new androidx.appcompat.widget.AppCompatSpinner.C0111(this.f522, attributeSet, i);
                        p141.C2689 c2689M9562 = p141.C2689.m9561(this.f522, attributeSet, p078.C1691.f8690, i, 0);
                        this.f519 = c2689M9562.m9582(p078.C1691.f8731, -2);
                        c0111.m9661(c2689M9562.m9576(p078.C1691.f8681));
                        c0111.mo462(c2689M9561.m9567(p078.C1691.f8761));
                        c2689M9562.m9573();
                        this.f524 = c0111;
                        this.f525 = new androidx.appcompat.widget.AppCompatSpinner.C0108(this, c0111);
                    }
                    charSequenceArrM9580 = c2689M9561.m9580(p078.C1691.f8611);
                    if (charSequenceArrM9580 != null) {
                        android.widget.ArrayAdapter arrayAdapter = new android.widget.ArrayAdapter(context, android.R.layout.simple_spinner_item, charSequenceArrM9580);
                        arrayAdapter.setDropDownViewResource(p078.C1689.f8561);
                        setAdapter((android.widget.SpinnerAdapter) arrayAdapter);
                    }
                    c2689M9561.m9573();
                    this.f523 = true;
                    spinnerAdapter = this.f526;
                    if (spinnerAdapter != null) {
                        setAdapter(spinnerAdapter);
                        this.f526 = null;
                    }
                    this.f521.m9749(attributeSet, i);
                } catch (java.lang.Throwable th) {
                    th = th;
                    typedArray = typedArrayObtainStyledAttributes;
                    if (typedArray != null) {
                        typedArray.recycle();
                    }
                    throw th;
                }
            } catch (java.lang.Exception unused2) {
                typedArrayObtainStyledAttributes = null;
            } catch (java.lang.Throwable th2) {
                th = th2;
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        if (i2 != 0) {
            androidx.appcompat.widget.AppCompatSpinner.DialogInterfaceOnClickListenerC0105 dialogInterfaceOnClickListenerC0106 = new androidx.appcompat.widget.AppCompatSpinner.DialogInterfaceOnClickListenerC0105();
            this.f524 = dialogInterfaceOnClickListenerC0106;
            dialogInterfaceOnClickListenerC0106.mo462(c2689M9561.m9567(p078.C1691.f8761));
        } else if (i2 == 1) {
            androidx.appcompat.widget.AppCompatSpinner.C0111 c0112 = new androidx.appcompat.widget.AppCompatSpinner.C0111(this.f522, attributeSet, i);
            p141.C2689 c2689M9563 = p141.C2689.m9561(this.f522, attributeSet, p078.C1691.f8690, i, 0);
            this.f519 = c2689M9563.m9582(p078.C1691.f8731, -2);
            c0112.m9661(c2689M9563.m9576(p078.C1691.f8681));
            c0112.mo462(c2689M9561.m9567(p078.C1691.f8761));
            c2689M9563.m9573();
            this.f524 = c0112;
            this.f525 = new androidx.appcompat.widget.AppCompatSpinner.C0108(this, c0112);
        }
        charSequenceArrM9580 = c2689M9561.m9580(p078.C1691.f8611);
        if (charSequenceArrM9580 != null) {
            android.widget.ArrayAdapter arrayAdapter2 = new android.widget.ArrayAdapter(context, android.R.layout.simple_spinner_item, charSequenceArrM9580);
            arrayAdapter2.setDropDownViewResource(p078.C1689.f8561);
            setAdapter((android.widget.SpinnerAdapter) arrayAdapter2);
        }
        c2689M9561.m9573();
        this.f523 = true;
        spinnerAdapter = this.f526;
        if (spinnerAdapter != null) {
            setAdapter(spinnerAdapter);
            this.f526 = null;
        }
        this.f521.m9749(attributeSet, i);
    }
}
