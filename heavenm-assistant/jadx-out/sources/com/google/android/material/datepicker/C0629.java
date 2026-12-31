package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0629 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<com.google.android.material.datepicker.C0629.C0630> {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0608.InterfaceC0618 f2800;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f2801;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0636 f2802;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final com.google.android.material.datepicker.InterfaceC0647<?> f2803;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ᠰ$ᡋ, reason: contains not printable characters */
    public static class C0630 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public final com.google.android.material.datepicker.MaterialCalendarGridView f2804;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public final android.widget.TextView f2805;

        public C0630(android.widget.LinearLayout linearLayout, boolean z) {
            super(linearLayout);
            android.widget.TextView textView = (android.widget.TextView) linearLayout.findViewById(p012.C0871.f3836);
            this.f2805 = textView;
            p116.C2415.m8709(textView, true);
            this.f2804 = (com.google.android.material.datepicker.MaterialCalendarGridView) linearLayout.findViewById(p012.C0871.f3856);
            if (z) {
                return;
            }
            textView.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ᠰ$Ⲩ, reason: contains not printable characters */
    public class C0631 implements android.widget.AdapterView.OnItemClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.google.android.material.datepicker.MaterialCalendarGridView f2806;

        public C0631(com.google.android.material.datepicker.MaterialCalendarGridView materialCalendarGridView) {
            this.f2806 = materialCalendarGridView;
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            if (this.f2806.getAdapter().m3282(i)) {
                com.google.android.material.datepicker.C0629.this.f2800.mo3174(this.f2806.getAdapter().getItem(i).longValue());
            }
        }
    }

    public C0629(android.content.Context context, com.google.android.material.datepicker.InterfaceC0647<?> interfaceC0647, com.google.android.material.datepicker.C0636 c0636, com.google.android.material.datepicker.C0608.InterfaceC0618 interfaceC0618) {
        com.google.android.material.datepicker.C0648 c0648M3221 = c0636.m3221();
        com.google.android.material.datepicker.C0648 c0648M3223 = c0636.m3223();
        com.google.android.material.datepicker.C0648 c0648M3224 = c0636.m3224();
        if (c0648M3221.compareTo(c0648M3224) > 0) {
            throw new java.lang.IllegalArgumentException("firstPage cannot be after currentPage");
        }
        if (c0648M3224.compareTo(c0648M3223) > 0) {
            throw new java.lang.IllegalArgumentException("currentPage cannot be after lastPage");
        }
        this.f2801 = (com.google.android.material.datepicker.C0653.f2855 * com.google.android.material.datepicker.C0608.m3159(context)) + (com.google.android.material.datepicker.C0624.m3188(context) ? com.google.android.material.datepicker.C0608.m3159(context) : 0);
        this.f2802 = c0636;
        this.f2803 = interfaceC0647;
        this.f2800 = interfaceC0618;
        m1836(true);
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3202(int i) {
        return this.f2802.m3221().m3268(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f2802.m3220();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public java.lang.CharSequence m3203(int i) {
        return m3202(i).m3266();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.material.datepicker.C0629.C0630 mo1850(android.view.ViewGroup viewGroup, int i) {
        android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(p012.C0867.f3775, viewGroup, false);
        if (!com.google.android.material.datepicker.C0624.m3188(viewGroup.getContext())) {
            return new com.google.android.material.datepicker.C0629.C0630(linearLayout, false);
        }
        linearLayout.setLayoutParams(new androidx.recyclerview.widget.RecyclerView.C0426(-1, this.f2801));
        return new com.google.android.material.datepicker.C0629.C0630(linearLayout, true);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㫗 */
    public long mo1852(int i) {
        return this.f2802.m3221().m3268(i).m3269();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(com.google.android.material.datepicker.C0629.C0630 c0630, int i) {
        com.google.android.material.datepicker.C0648 c0648M3268 = this.f2802.m3221().m3268(i);
        c0630.f2805.setText(c0648M3268.m3266());
        com.google.android.material.datepicker.MaterialCalendarGridView materialCalendarGridView = (com.google.android.material.datepicker.MaterialCalendarGridView) c0630.f2804.findViewById(p012.C0871.f3856);
        if (materialCalendarGridView.getAdapter() == null || !c0648M3268.equals(materialCalendarGridView.getAdapter().f2856)) {
            com.google.android.material.datepicker.C0653 c0653 = new com.google.android.material.datepicker.C0653(c0648M3268, this.f2803, this.f2802);
            materialCalendarGridView.setNumColumns(c0648M3268.f2850);
            materialCalendarGridView.setAdapter((android.widget.ListAdapter) c0653);
        } else {
            materialCalendarGridView.getAdapter().notifyDataSetChanged();
        }
        materialCalendarGridView.setOnItemClickListener(new com.google.android.material.datepicker.C0629.C0631(materialCalendarGridView));
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public int m3206(com.google.android.material.datepicker.C0648 c0648) {
        return this.f2802.m3221().m3264(c0648);
    }
}
