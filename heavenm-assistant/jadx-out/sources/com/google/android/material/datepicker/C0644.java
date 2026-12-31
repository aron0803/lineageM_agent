package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0644 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int f2840;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Calendar f2841;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f2842;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f2843;

    static {
        f2840 = android.os.Build.VERSION.SDK_INT >= 26 ? 4 : 1;
    }

    public C0644() {
        java.util.Calendar calendarM3241 = com.google.android.material.datepicker.C0640.m3241();
        this.f2841 = calendarM3241;
        this.f2842 = calendarM3241.getMaximum(7);
        this.f2843 = calendarM3241.getFirstDayOfWeek();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f2842;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return 0L;
    }

    @Override // android.widget.Adapter
    @android.annotation.SuppressLint({"WrongConstant"})
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.widget.TextView textView = (android.widget.TextView) view;
        if (view == null) {
            textView = (android.widget.TextView) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(p012.C0867.f3779, viewGroup, false);
        }
        this.f2841.set(7, m3250(i));
        textView.setText(this.f2841.getDisplayName(7, f2840, java.util.Locale.getDefault()));
        textView.setContentDescription(java.lang.String.format(viewGroup.getContext().getString(p012.C0868.f3782), this.f2841.getDisplayName(7, 2, java.util.Locale.getDefault())));
        return textView;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int m3250(int i) {
        int i2 = i + this.f2843;
        int i3 = this.f2842;
        return i2 > i3 ? i2 - i3 : i2;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Integer getItem(int i) {
        if (i >= this.f2842) {
            return null;
        }
        return java.lang.Integer.valueOf(m3250(i));
    }
}
