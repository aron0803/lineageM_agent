package com.google.android.material.chip;

/* JADX INFO: loaded from: classes.dex */
public class ChipGroup extends p101.C2083 {

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static final int f2659 = p012.C0876.f4210;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f2660;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f2661;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f2662;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f2663;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public com.google.android.material.chip.ChipGroup.ViewGroupOnHierarchyChangeListenerC0604 f2664;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f2665;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final com.google.android.material.chip.ChipGroup.C0600 f2666;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f2667;

    /* JADX INFO: renamed from: com.google.android.material.chip.ChipGroup$ᡋ, reason: contains not printable characters */
    public class C0600 implements android.widget.CompoundButton.OnCheckedChangeListener {
        public C0600() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
            if (com.google.android.material.chip.ChipGroup.this.f2667) {
                return;
            }
            if (com.google.android.material.chip.ChipGroup.this.getCheckedChipIds().isEmpty() && com.google.android.material.chip.ChipGroup.this.f2661) {
                com.google.android.material.chip.ChipGroup.this.m3010(compoundButton.getId(), true);
                com.google.android.material.chip.ChipGroup.this.m3006(compoundButton.getId(), false);
                return;
            }
            int id = compoundButton.getId();
            if (!z) {
                if (com.google.android.material.chip.ChipGroup.this.f2665 == id) {
                    com.google.android.material.chip.ChipGroup.this.setCheckedId(-1);
                }
            } else {
                if (com.google.android.material.chip.ChipGroup.this.f2665 != -1 && com.google.android.material.chip.ChipGroup.this.f2665 != id && com.google.android.material.chip.ChipGroup.this.f2660) {
                    com.google.android.material.chip.ChipGroup chipGroup = com.google.android.material.chip.ChipGroup.this;
                    chipGroup.m3010(chipGroup.f2665, false);
                }
                com.google.android.material.chip.ChipGroup.this.setCheckedId(id);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.chip.ChipGroup$ⰼ, reason: contains not printable characters */
    public static class C0601 extends android.view.ViewGroup.MarginLayoutParams {
        public C0601(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public C0601(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }

        public C0601(int i, int i2) {
            super(i, i2);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.chip.ChipGroup$㷘, reason: contains not printable characters */
    public interface InterfaceC0603 {
    }

    /* JADX INFO: renamed from: com.google.android.material.chip.ChipGroup$䊌, reason: contains not printable characters */
    public class ViewGroupOnHierarchyChangeListenerC0604 implements android.view.ViewGroup.OnHierarchyChangeListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.view.ViewGroup.OnHierarchyChangeListener f2670;

        public ViewGroupOnHierarchyChangeListenerC0604() {
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewAdded(android.view.View view, android.view.View view2) {
            if (view == com.google.android.material.chip.ChipGroup.this && (view2 instanceof com.google.android.material.chip.Chip)) {
                if (view2.getId() == -1) {
                    view2.setId(android.view.View.generateViewId());
                }
                ((com.google.android.material.chip.Chip) view2).setOnCheckedChangeListenerInternal(com.google.android.material.chip.ChipGroup.this.f2666);
            }
            android.view.ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener = this.f2670;
            if (onHierarchyChangeListener != null) {
                onHierarchyChangeListener.onChildViewAdded(view, view2);
            }
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewRemoved(android.view.View view, android.view.View view2) {
            if (view == com.google.android.material.chip.ChipGroup.this && (view2 instanceof com.google.android.material.chip.Chip)) {
                ((com.google.android.material.chip.Chip) view2).setOnCheckedChangeListenerInternal(null);
            }
            android.view.ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener = this.f2670;
            if (onHierarchyChangeListener != null) {
                onHierarchyChangeListener.onChildViewRemoved(view, view2);
            }
        }
    }

    public ChipGroup(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3815);
    }

    private int getChipCount() {
        int i = 0;
        for (int i2 = 0; i2 < getChildCount(); i2++) {
            if (getChildAt(i2) instanceof com.google.android.material.chip.Chip) {
                i++;
            }
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setCheckedId(int i) {
        m3006(i, true);
    }

    @Override // android.view.ViewGroup
    public void addView(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams) {
        if (view instanceof com.google.android.material.chip.Chip) {
            com.google.android.material.chip.Chip chip = (com.google.android.material.chip.Chip) view;
            if (chip.isChecked()) {
                int i2 = this.f2665;
                if (i2 != -1 && this.f2660) {
                    m3010(i2, false);
                }
                setCheckedId(chip.getId());
            }
        }
        super.addView(view, i, layoutParams);
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return super.checkLayoutParams(layoutParams) && (layoutParams instanceof com.google.android.material.chip.ChipGroup.C0601);
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new com.google.android.material.chip.ChipGroup.C0601(-2, -2);
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new com.google.android.material.chip.ChipGroup.C0601(getContext(), attributeSet);
    }

    public int getCheckedChipId() {
        if (this.f2660) {
            return this.f2665;
        }
        return -1;
    }

    public java.util.List<java.lang.Integer> getCheckedChipIds() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (int i = 0; i < getChildCount(); i++) {
            android.view.View childAt = getChildAt(i);
            if ((childAt instanceof com.google.android.material.chip.Chip) && ((com.google.android.material.chip.Chip) childAt).isChecked()) {
                arrayList.add(java.lang.Integer.valueOf(childAt.getId()));
                if (this.f2660) {
                    break;
                }
            }
        }
        return arrayList;
    }

    public int getChipSpacingHorizontal() {
        return this.f2662;
    }

    public int getChipSpacingVertical() {
        return this.f2663;
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        int i = this.f2665;
        if (i != -1) {
            m3010(i, true);
            setCheckedId(this.f2665);
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        p098.C2044.m7347(accessibilityNodeInfo).m7370(p098.C2044.C2045.m7419(getRowCount(), mo3009() ? getChipCount() : -1, false, m3007() ? 1 : 2));
    }

    public void setChipSpacing(int i) {
        setChipSpacingHorizontal(i);
        setChipSpacingVertical(i);
    }

    public void setChipSpacingHorizontal(int i) {
        if (this.f2662 != i) {
            this.f2662 = i;
            setItemSpacing(i);
            requestLayout();
        }
    }

    public void setChipSpacingHorizontalResource(int i) {
        setChipSpacingHorizontal(getResources().getDimensionPixelOffset(i));
    }

    public void setChipSpacingResource(int i) {
        setChipSpacing(getResources().getDimensionPixelOffset(i));
    }

    public void setChipSpacingVertical(int i) {
        if (this.f2663 != i) {
            this.f2663 = i;
            setLineSpacing(i);
            requestLayout();
        }
    }

    public void setChipSpacingVerticalResource(int i) {
        setChipSpacingVertical(getResources().getDimensionPixelOffset(i));
    }

    @java.lang.Deprecated
    public void setDividerDrawableHorizontal(android.graphics.drawable.Drawable drawable) {
        throw new java.lang.UnsupportedOperationException("Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @java.lang.Deprecated
    public void setDividerDrawableVertical(android.graphics.drawable.Drawable drawable) {
        throw new java.lang.UnsupportedOperationException("Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @java.lang.Deprecated
    public void setFlexWrap(int i) {
        throw new java.lang.UnsupportedOperationException("Changing flex wrap not allowed. ChipGroup exposes a singleLine attribute instead.");
    }

    public void setOnCheckedChangeListener(com.google.android.material.chip.ChipGroup.InterfaceC0603 interfaceC0603) {
    }

    @Override // android.view.ViewGroup
    public void setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener) {
        this.f2664.f2670 = onHierarchyChangeListener;
    }

    public void setSelectionRequired(boolean z) {
        this.f2661 = z;
    }

    @java.lang.Deprecated
    public void setShowDividerHorizontal(int i) {
        throw new java.lang.UnsupportedOperationException("Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @java.lang.Deprecated
    public void setShowDividerVertical(int i) {
        throw new java.lang.UnsupportedOperationException("Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @Override // p101.C2083
    public void setSingleLine(boolean z) {
        super.setSingleLine(z);
    }

    public void setSingleSelection(boolean z) {
        if (this.f2660 != z) {
            this.f2660 = z;
            m3011();
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m3006(int i, boolean z) {
        this.f2665 = i;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m3007() {
        return this.f2660;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m3008(android.view.View view) {
        if (!(view instanceof com.google.android.material.chip.Chip)) {
            return -1;
        }
        int i = 0;
        for (int i2 = 0; i2 < getChildCount(); i2++) {
            if (getChildAt(i2) instanceof com.google.android.material.chip.Chip) {
                if (((com.google.android.material.chip.Chip) getChildAt(i2)) == view) {
                    return i;
                }
                i++;
            }
        }
        return -1;
    }

    @Override // p101.C2083
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean mo3009() {
        return super.mo3009();
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m3010(int i, boolean z) {
        android.view.View viewFindViewById = findViewById(i);
        if (viewFindViewById instanceof com.google.android.material.chip.Chip) {
            this.f2667 = true;
            ((com.google.android.material.chip.Chip) viewFindViewById).setChecked(z);
            this.f2667 = false;
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m3011() {
        this.f2667 = true;
        for (int i = 0; i < getChildCount(); i++) {
            android.view.View childAt = getChildAt(i);
            if (childAt instanceof com.google.android.material.chip.Chip) {
                ((com.google.android.material.chip.Chip) childAt).setChecked(false);
            }
        }
        this.f2667 = false;
        setCheckedId(-1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ChipGroup(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        int i2 = f2659;
        super(p118.C2517.m9047(context, attributeSet, i, i2), attributeSet, i);
        this.f2666 = new com.google.android.material.chip.ChipGroup.C0600();
        this.f2664 = new com.google.android.material.chip.ChipGroup.ViewGroupOnHierarchyChangeListenerC0604();
        this.f2665 = -1;
        this.f2667 = false;
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(getContext(), attributeSet, p012.C0874.f4009, i, i2, new int[0]);
        int dimensionPixelOffset = typedArrayM7487.getDimensionPixelOffset(p012.C0874.f3938, 0);
        setChipSpacingHorizontal(typedArrayM7487.getDimensionPixelOffset(p012.C0874.f4060, dimensionPixelOffset));
        setChipSpacingVertical(typedArrayM7487.getDimensionPixelOffset(p012.C0874.f4139, dimensionPixelOffset));
        setSingleLine(typedArrayM7487.getBoolean(p012.C0874.f4135, false));
        setSingleSelection(typedArrayM7487.getBoolean(p012.C0874.f4133, false));
        setSelectionRequired(typedArrayM7487.getBoolean(p012.C0874.f4169, false));
        int resourceId = typedArrayM7487.getResourceId(p012.C0874.f3985, -1);
        if (resourceId != -1) {
            this.f2665 = resourceId;
        }
        typedArrayM7487.recycle();
        super.setOnHierarchyChangeListener(this.f2664);
        p116.C2415.m8654(this, 1);
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return new com.google.android.material.chip.ChipGroup.C0601(layoutParams);
    }

    public void setSingleLine(int i) {
        setSingleLine(getResources().getBoolean(i));
    }

    public void setSingleSelection(int i) {
        setSingleSelection(getResources().getBoolean(i));
    }
}
