package com.google.android.flexbox;

/* JADX INFO: renamed from: com.google.android.flexbox.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC0556 {
    int getAlignContent();

    int getAlignItems();

    int getChildHeightMeasureSpec(int i, int i2, int i3);

    int getChildWidthMeasureSpec(int i, int i2, int i3);

    int getDecorationLengthCrossAxis(android.view.View view);

    int getDecorationLengthMainAxis(android.view.View view, int i, int i2);

    int getFlexDirection();

    android.view.View getFlexItemAt(int i);

    int getFlexItemCount();

    java.util.List<com.google.android.flexbox.C0555> getFlexLinesInternal();

    int getFlexWrap();

    int getLargestMainSize();

    int getMaxLine();

    int getPaddingBottom();

    int getPaddingEnd();

    int getPaddingLeft();

    int getPaddingRight();

    int getPaddingStart();

    int getPaddingTop();

    android.view.View getReorderedFlexItemAt(int i);

    int getSumOfCrossSize();

    boolean isMainAxisDirectionHorizontal();

    void onNewFlexItemAdded(android.view.View view, int i, int i2, com.google.android.flexbox.C0555 c0555);

    void onNewFlexLineAdded(com.google.android.flexbox.C0555 c0555);

    void setFlexLines(java.util.List<com.google.android.flexbox.C0555> list);

    void updateViewCache(int i, android.view.View view);
}
