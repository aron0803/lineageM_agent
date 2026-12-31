package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0645<S> extends com.google.android.material.datepicker.AbstractC0621<S> {

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0636 f2844;

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public com.google.android.material.datepicker.InterfaceC0647<S> f2845;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.㭈$Ⲩ, reason: contains not printable characters */
    public class C0646 extends com.google.android.material.datepicker.AbstractC0623<S> {
        public C0646() {
        }

        @Override // com.google.android.material.datepicker.AbstractC0623
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3180(S s) {
            java.util.Iterator<com.google.android.material.datepicker.AbstractC0623<S>> it = com.google.android.material.datepicker.C0645.this.f2772.iterator();
            while (it.hasNext()) {
                it.next().mo3180(s);
            }
        }
    }

    /* JADX INFO: renamed from: Ϥ, reason: contains not printable characters */
    public static <T> com.google.android.material.datepicker.C0645<T> m3252(com.google.android.material.datepicker.InterfaceC0647<T> interfaceC0647, com.google.android.material.datepicker.C0636 c0636) {
        com.google.android.material.datepicker.C0645<T> c0645 = new com.google.android.material.datepicker.C0645<>();
        android.os.Bundle bundle = new android.os.Bundle();
        bundle.putParcelable("DATE_SELECTOR_KEY", interfaceC0647);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", c0636);
        c0645.m1048(bundle);
        return c0645;
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: Ⲵ */
    public android.view.View mo1031(android.view.LayoutInflater layoutInflater, android.view.ViewGroup viewGroup, android.os.Bundle bundle) {
        return this.f2845.m3255(layoutInflater, viewGroup, bundle, this.f2844, new com.google.android.material.datepicker.C0645.C0646());
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㵑 */
    public void mo1066(android.os.Bundle bundle) {
        super.mo1066(bundle);
        if (bundle == null) {
            bundle = m997();
        }
        this.f2845 = (com.google.android.material.datepicker.InterfaceC0647) bundle.getParcelable("DATE_SELECTOR_KEY");
        this.f2844 = (com.google.android.material.datepicker.C0636) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㾙 */
    public void mo1070(android.os.Bundle bundle) {
        super.mo1070(bundle);
        bundle.putParcelable("DATE_SELECTOR_KEY", this.f2845);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", this.f2844);
    }
}
