package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0650 extends androidx.recyclerview.widget.LinearLayoutManager {

    /* JADX INFO: renamed from: com.google.android.material.datepicker.䅗$Ⲩ, reason: contains not printable characters */
    public class C0651 extends androidx.recyclerview.widget.C0495 {
        public C0651(android.content.Context context) {
            super(context);
        }

        @Override // androidx.recyclerview.widget.C0495
        /* JADX INFO: renamed from: Ṝ */
        public float mo2202(android.util.DisplayMetrics displayMetrics) {
            return 100.0f / displayMetrics.densityDpi;
        }
    }

    public C0650(android.content.Context context, int i, boolean z) {
        super(context, i, z);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        com.google.android.material.datepicker.C0650.C0651 c0651 = new com.google.android.material.datepicker.C0650.C0651(recyclerView.getContext());
        c0651.m2005(i);
        startSmoothScroll(c0651);
    }
}
