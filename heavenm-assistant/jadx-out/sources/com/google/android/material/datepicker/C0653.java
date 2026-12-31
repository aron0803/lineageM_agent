package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0653 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final int f2855 = com.google.android.material.datepicker.C0640.m3241().getMaximum(4);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0648 f2856;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.InterfaceC0647<?> f2857;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0633 f2858;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0636 f2859;

    public C0653(com.google.android.material.datepicker.C0648 c0648, com.google.android.material.datepicker.InterfaceC0647<?> interfaceC0647, com.google.android.material.datepicker.C0636 c0636) {
        this.f2856 = c0648;
        this.f2857 = interfaceC0647;
        this.f2859 = c0636;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f2856.f2851 + m3276();
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i / this.f2856.f2850;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public boolean hasStableIds() {
        return true;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m3274() {
        return (this.f2856.m3267() + this.f2856.f2851) - 1;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m3275(int i) {
        return (i - this.f2856.m3267()) + 1;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m3276() {
        return this.f2856.m3267();
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Long getItem(int i) {
        if (i < this.f2856.m3267() || i > m3274()) {
            return null;
        }
        return java.lang.Long.valueOf(this.f2856.m3265(m3275(i)));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m3278(int i) {
        return i % this.f2856.f2850 == 0;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m3279(int i) {
        return m3276() + (i - 1);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m3280(int i) {
        return (i + 1) % this.f2856.f2850 == 0;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0061  */
    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public android.widget.TextView getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        m3283(viewGroup.getContext());
        android.widget.TextView textView = (android.widget.TextView) view;
        if (view == null) {
            textView = (android.widget.TextView) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(p012.C0867.f3777, viewGroup, false);
        }
        int iM3276 = i - m3276();
        if (iM3276 >= 0) {
            com.google.android.material.datepicker.C0648 c0648 = this.f2856;
            if (iM3276 >= c0648.f2851) {
                textView.setVisibility(8);
                textView.setEnabled(false);
            } else {
                int i2 = iM3276 + 1;
                textView.setTag(c0648);
                textView.setText(java.lang.String.valueOf(i2));
                long jM3265 = this.f2856.m3265(i2);
                if (this.f2856.f2853 == com.google.android.material.datepicker.C0648.m3263().f2853) {
                    textView.setContentDescription(com.google.android.material.datepicker.C0654.m3286(jM3265));
                } else {
                    textView.setContentDescription(com.google.android.material.datepicker.C0654.m3285(jM3265));
                }
                textView.setVisibility(0);
                textView.setEnabled(true);
            }
        } else {
            textView.setVisibility(8);
            textView.setEnabled(false);
        }
        java.lang.Long item = getItem(i);
        if (item == null) {
            return textView;
        }
        if (!this.f2859.m3225().mo3212(item.longValue())) {
            textView.setEnabled(false);
            this.f2858.f2819.m3210(textView);
            return textView;
        }
        textView.setEnabled(true);
        java.util.Iterator<java.lang.Long> it = this.f2857.m3253().iterator();
        while (it.hasNext()) {
            if (com.google.android.material.datepicker.C0640.m3236(item.longValue()) == com.google.android.material.datepicker.C0640.m3236(it.next().longValue())) {
                this.f2858.f2815.m3210(textView);
                return textView;
            }
        }
        if (com.google.android.material.datepicker.C0640.m3230().getTimeInMillis() == item.longValue()) {
            this.f2858.f2816.m3210(textView);
            return textView;
        }
        this.f2858.f2818.m3210(textView);
        return textView;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m3282(int i) {
        return i >= m3276() && i <= m3274();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m3283(android.content.Context context) {
        if (this.f2858 == null) {
            this.f2858 = new com.google.android.material.datepicker.C0633(context);
        }
    }
}
