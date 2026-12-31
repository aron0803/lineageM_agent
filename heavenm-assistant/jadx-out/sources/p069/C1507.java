package p069;

/* JADX INFO: renamed from: ἷ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1507 extends p141.C2698 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.graphics.Rect f8079;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p141.C2710 f8080;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.view.accessibility.AccessibilityManager f8081;

    /* JADX INFO: renamed from: ἷ.䊌$Ⲩ, reason: contains not printable characters */
    public class C1508 implements android.widget.AdapterView.OnItemClickListener {
        public C1508() {
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            p069.C1507.this.m6583(i < 0 ? p069.C1507.this.f8080.m9663() : p069.C1507.this.getAdapter().getItem(i));
            android.widget.AdapterView.OnItemClickListener onItemClickListener = p069.C1507.this.getOnItemClickListener();
            if (onItemClickListener != null) {
                if (view == null || i < 0) {
                    view = p069.C1507.this.f8080.m9651();
                    i = p069.C1507.this.f8080.m9657();
                    j = p069.C1507.this.f8080.m9665();
                }
                onItemClickListener.onItemClick(p069.C1507.this.f8080.mo265(), view, i, j);
            }
            p069.C1507.this.f8080.dismiss();
        }
    }

    public C1507(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3809);
    }

    @Override // android.widget.TextView
    public java.lang.CharSequence getHint() {
        com.google.android.material.textfield.TextInputLayout textInputLayoutM6584 = m6584();
        return (textInputLayoutM6584 == null || !textInputLayoutM6584.m3458()) ? super.getHint() : textInputLayoutM6584.getHint();
    }

    @Override // android.widget.AutoCompleteTextView, android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        com.google.android.material.textfield.TextInputLayout textInputLayoutM6584 = m6584();
        if (textInputLayoutM6584 != null && textInputLayoutM6584.m3458() && super.getHint() == null && p101.C2098.m7572()) {
            setHint("");
        }
    }

    @Override // android.widget.TextView, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (android.view.View.MeasureSpec.getMode(i) == Integer.MIN_VALUE) {
            setMeasuredDimension(java.lang.Math.min(java.lang.Math.max(getMeasuredWidth(), m6582()), android.view.View.MeasureSpec.getSize(i)), getMeasuredHeight());
        }
    }

    @Override // android.widget.AutoCompleteTextView
    public <T extends android.widget.ListAdapter & android.widget.Filterable> void setAdapter(T t) {
        super.setAdapter(t);
        this.f8080.mo460(getAdapter());
    }

    @Override // android.widget.AutoCompleteTextView
    public void showDropDown() {
        android.view.accessibility.AccessibilityManager accessibilityManager;
        if (getInputType() == 0 && (accessibilityManager = this.f8081) != null && accessibilityManager.isTouchExplorationEnabled()) {
            this.f8080.mo282();
        } else {
            super.showDropDown();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int m6582() {
        android.widget.ListAdapter adapter = getAdapter();
        com.google.android.material.textfield.TextInputLayout textInputLayoutM6584 = m6584();
        int i = 0;
        if (adapter == null || textInputLayoutM6584 == null) {
            return 0;
        }
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 0);
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 0);
        int iMin = java.lang.Math.min(adapter.getCount(), java.lang.Math.max(0, this.f8080.m9657()) + 15);
        android.view.View view = null;
        int iMax = 0;
        for (int iMax2 = java.lang.Math.max(0, iMin - 15); iMax2 < iMin; iMax2++) {
            int itemViewType = adapter.getItemViewType(iMax2);
            if (itemViewType != i) {
                view = null;
                i = itemViewType;
            }
            view = adapter.getView(iMax2, view, textInputLayoutM6584);
            if (view.getLayoutParams() == null) {
                view.setLayoutParams(new android.view.ViewGroup.LayoutParams(-2, -2));
            }
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            iMax = java.lang.Math.max(iMax, view.getMeasuredWidth());
        }
        android.graphics.drawable.Drawable drawableM9671 = this.f8080.m9671();
        if (drawableM9671 != null) {
            drawableM9671.getPadding(this.f8079);
            android.graphics.Rect rect = this.f8079;
            iMax += rect.left + rect.right;
        }
        return iMax + textInputLayoutM6584.getEndIconView().getMeasuredWidth();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final <T extends android.widget.ListAdapter & android.widget.Filterable> void m6583(java.lang.Object obj) {
        setText(convertSelectionToString(obj), false);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout m6584() {
        for (android.view.ViewParent parent = getParent(); parent != null; parent = parent.getParent()) {
            if (parent instanceof com.google.android.material.textfield.TextInputLayout) {
                return (com.google.android.material.textfield.TextInputLayout) parent;
            }
        }
        return null;
    }

    public C1507(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p118.C2517.m9047(context, attributeSet, i, 0), attributeSet, i);
        this.f8079 = new android.graphics.Rect();
        android.content.Context context2 = getContext();
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context2, attributeSet, p012.C0874.f3957, i, p012.C0876.f4205, new int[0]);
        int i2 = p012.C0874.f3940;
        if (typedArrayM7487.hasValue(i2) && typedArrayM7487.getInt(i2, 0) == 0) {
            setKeyListener(null);
        }
        this.f8081 = (android.view.accessibility.AccessibilityManager) context2.getSystemService("accessibility");
        p141.C2710 c2710 = new p141.C2710(context2);
        this.f8080 = c2710;
        c2710.m9662(true);
        c2710.m9666(this);
        c2710.m9670(2);
        c2710.mo460(getAdapter());
        c2710.m9658(new p069.C1507.C1508());
        typedArrayM7487.recycle();
    }
}
