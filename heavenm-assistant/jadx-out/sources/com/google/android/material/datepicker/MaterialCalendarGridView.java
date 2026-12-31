package com.google.android.material.datepicker;

/* JADX INFO: loaded from: classes.dex */
final class MaterialCalendarGridView extends android.widget.GridView {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Calendar f2735;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.MaterialCalendarGridView$Ⲩ, reason: contains not printable characters */
    public class C0607 extends p116.C2459 {
        public C0607() {
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            super.mo829(view, c2044);
            c2044.m7370(null);
        }
    }

    public MaterialCalendarGridView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m3150(android.view.View view) {
        return view.getLeft() + (view.getWidth() / 2);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m3151(java.lang.Long l, java.lang.Long l2, java.lang.Long l3, java.lang.Long l4) {
        return l == null || l2 == null || l3 == null || l4 == null || l3.longValue() > l2.longValue() || l4.longValue() < l.longValue();
    }

    @Override // android.widget.AbsListView, android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        getAdapter().notifyDataSetChanged();
    }

    @Override // android.view.View
    public final void onDraw(android.graphics.Canvas canvas) {
        int iM3279;
        int iM3150;
        int iM32710;
        int iM3151;
        com.google.android.material.datepicker.MaterialCalendarGridView materialCalendarGridView = this;
        super.onDraw(canvas);
        com.google.android.material.datepicker.C0653 adapter = materialCalendarGridView.getAdapter();
        com.google.android.material.datepicker.InterfaceC0647<?> interfaceC0647 = adapter.f2857;
        com.google.android.material.datepicker.C0633 c0633 = adapter.f2858;
        java.lang.Long item = adapter.getItem(adapter.m3276());
        java.lang.Long item2 = adapter.getItem(adapter.m3274());
        for (p132.C2594<java.lang.Long, java.lang.Long> c2594 : interfaceC0647.m3256()) {
            java.lang.Long l = c2594.f11275;
            if (l != null) {
                if (c2594.f11274 == null) {
                    continue;
                } else {
                    java.lang.Long l2 = l;
                    long jLongValue = l2.longValue();
                    java.lang.Long l3 = c2594.f11274;
                    long jLongValue2 = l3.longValue();
                    if (m3151(item, item2, l2, l3)) {
                        return;
                    }
                    if (jLongValue < item.longValue()) {
                        iM3279 = adapter.m3276();
                        iM3150 = adapter.m3278(iM3279) ? 0 : materialCalendarGridView.getChildAt(iM3279 - 1).getRight();
                    } else {
                        materialCalendarGridView.f2735.setTimeInMillis(jLongValue);
                        iM3279 = adapter.m3279(materialCalendarGridView.f2735.get(5));
                        iM3150 = m3150(materialCalendarGridView.getChildAt(iM3279));
                    }
                    if (jLongValue2 > item2.longValue()) {
                        iM32710 = java.lang.Math.min(adapter.m3274(), materialCalendarGridView.getChildCount() - 1);
                        iM3151 = adapter.m3280(iM32710) ? materialCalendarGridView.getWidth() : materialCalendarGridView.getChildAt(iM32710).getRight();
                    } else {
                        materialCalendarGridView.f2735.setTimeInMillis(jLongValue2);
                        iM32710 = adapter.m3279(materialCalendarGridView.f2735.get(5));
                        iM3151 = m3150(materialCalendarGridView.getChildAt(iM32710));
                    }
                    int itemId = (int) adapter.getItemId(iM3279);
                    int itemId2 = (int) adapter.getItemId(iM32710);
                    while (itemId <= itemId2) {
                        int numColumns = materialCalendarGridView.getNumColumns() * itemId;
                        int numColumns2 = (materialCalendarGridView.getNumColumns() + numColumns) - 1;
                        android.view.View childAt = materialCalendarGridView.getChildAt(numColumns);
                        canvas.drawRect(numColumns > iM3279 ? 0 : iM3150, childAt.getTop() + c0633.f2818.m3209(), iM32710 > numColumns2 ? getWidth() : iM3151, childAt.getBottom() - c0633.f2818.m3208(), c0633.f2814);
                        itemId++;
                        materialCalendarGridView = this;
                    }
                }
            }
            materialCalendarGridView = this;
        }
    }

    @Override // android.widget.GridView, android.widget.AbsListView, android.view.View
    public void onFocusChanged(boolean z, int i, android.graphics.Rect rect) {
        if (z) {
            m3153(i, rect);
        } else {
            super.onFocusChanged(false, i, rect);
        }
    }

    @Override // android.widget.GridView, android.widget.AbsListView, android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, android.view.KeyEvent keyEvent) {
        if (!super.onKeyDown(i, keyEvent)) {
            return false;
        }
        if (getSelectedItemPosition() == -1 || getSelectedItemPosition() >= getAdapter().m3276()) {
            return true;
        }
        if (19 != i) {
            return false;
        }
        setSelection(getAdapter().m3276());
        return true;
    }

    @Override // android.widget.GridView, android.widget.AdapterView
    public void setSelection(int i) {
        if (i < getAdapter().m3276()) {
            super.setSelection(getAdapter().m3276());
        } else {
            super.setSelection(i);
        }
    }

    @Override // android.widget.GridView, android.widget.AdapterView
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.material.datepicker.C0653 getAdapter() {
        return (com.google.android.material.datepicker.C0653) super.getAdapter();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m3153(int i, android.graphics.Rect rect) {
        if (i == 33) {
            setSelection(getAdapter().m3274());
        } else if (i == 130) {
            setSelection(getAdapter().m3276());
        } else {
            super.onFocusChanged(true, i, rect);
        }
    }

    public MaterialCalendarGridView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f2735 = com.google.android.material.datepicker.C0640.m3241();
        if (com.google.android.material.datepicker.C0624.m3188(getContext())) {
            setNextFocusLeftId(p012.C0871.f3843);
            setNextFocusRightId(p012.C0871.f3838);
        }
        p116.C2415.m8650(this, new com.google.android.material.datepicker.MaterialCalendarGridView.C0607());
    }

    @Override // android.widget.AdapterView
    public final void setAdapter(android.widget.ListAdapter listAdapter) {
        if (!(listAdapter instanceof com.google.android.material.datepicker.C0653)) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("%1$s must have its Adapter set to a %2$s", com.google.android.material.datepicker.MaterialCalendarGridView.class.getCanonicalName(), com.google.android.material.datepicker.C0653.class.getCanonicalName()));
        }
        super.setAdapter(listAdapter);
    }
}
