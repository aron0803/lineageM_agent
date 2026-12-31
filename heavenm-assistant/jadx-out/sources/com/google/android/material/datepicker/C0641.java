package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0641 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<com.google.android.material.datepicker.C0641.C0642> {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0608<?> f2836;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.㧷$ᡋ, reason: contains not printable characters */
    public static class C0642 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public final android.widget.TextView f2837;

        public C0642(android.widget.TextView textView) {
            super(textView);
            this.f2837 = textView;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.㧷$Ⲩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0643 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f2838;

        public ViewOnClickListenerC0643(int i) {
            this.f2838 = i;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            com.google.android.material.datepicker.C0641.this.f2836.m3164(com.google.android.material.datepicker.C0641.this.f2836.m3172().m3222(com.google.android.material.datepicker.C0648.m3262(this.f2838, com.google.android.material.datepicker.C0641.this.f2836.m3168().f2852)));
            com.google.android.material.datepicker.C0641.this.f2836.m3165(com.google.android.material.datepicker.C0608.EnumC0616.DAY);
        }
    }

    public C0641(com.google.android.material.datepicker.C0608<?> c0608) {
        this.f2836 = c0608;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final android.view.View.OnClickListener m3245(int i) {
        return new com.google.android.material.datepicker.C0641.ViewOnClickListenerC0643(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f2836.m3172().m3219();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public int m3246(int i) {
        return i - this.f2836.m3172().m3221().f2853;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.material.datepicker.C0641.C0642 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new com.google.android.material.datepicker.C0641.C0642((android.widget.TextView) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(p012.C0867.f3770, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(com.google.android.material.datepicker.C0641.C0642 c0642, int i) {
        int iM3249 = m3249(i);
        java.lang.String string = c0642.f2837.getContext().getString(p012.C0868.f3792);
        c0642.f2837.setText(java.lang.String.format(java.util.Locale.getDefault(), "%d", java.lang.Integer.valueOf(iM3249)));
        c0642.f2837.setContentDescription(java.lang.String.format(string, java.lang.Integer.valueOf(iM3249)));
        com.google.android.material.datepicker.C0633 c0633M3173 = this.f2836.m3173();
        java.util.Calendar calendarM3230 = com.google.android.material.datepicker.C0640.m3230();
        com.google.android.material.datepicker.C0632 c0632 = calendarM3230.get(1) == iM3249 ? c0633M3173.f2817 : c0633M3173.f2820;
        java.util.Iterator<java.lang.Long> it = this.f2836.m3163().m3253().iterator();
        while (it.hasNext()) {
            calendarM3230.setTimeInMillis(it.next().longValue());
            if (calendarM3230.get(1) == iM3249) {
                c0632 = c0633M3173.f2821;
            }
        }
        c0632.m3210(c0642.f2837);
        c0642.f2837.setOnClickListener(m3245(iM3249));
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public int m3249(int i) {
        return this.f2836.m3172().m3221().f2853 + i;
    }
}
