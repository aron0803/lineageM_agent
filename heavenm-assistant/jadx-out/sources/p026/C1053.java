package p026;

/* JADX INFO: renamed from: በ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1053 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p026.C1053.InterfaceC1055 f4726;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView f4728;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p087.AbstractViewOnClickListenerC1756 f4727 = new p026.C1053.C1056();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView.InterfaceC0400 f4729 = new p026.C1053.C1054();

    /* JADX INFO: renamed from: በ.Ⲩ$ⰼ, reason: contains not printable characters */
    public interface InterfaceC1055 {
        /* JADX INFO: renamed from: ᡋ */
        void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view);

        /* JADX INFO: renamed from: Ⲩ */
        void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view);
    }

    /* JADX INFO: renamed from: በ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1056 extends p087.AbstractViewOnClickListenerC1756 {
        public C1056() {
        }

        @Override // p087.AbstractViewOnClickListenerC1756
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo5076(android.view.View view) {
            if (p026.C1053.this.f4726 != null) {
                p026.C1053.this.f4726.mo4264(p026.C1053.this.f4728, p026.C1053.this.f4728.m1798(view).m1989(), view);
            }
        }

        @Override // p087.AbstractViewOnClickListenerC1756
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo5077(android.view.View view) {
            if (p026.C1053.this.f4726 != null) {
                p026.C1053.this.f4726.mo4265(p026.C1053.this.f4728, p026.C1053.this.f4728.m1798(view).m1989(), view);
            }
        }
    }

    public C1053(androidx.recyclerview.widget.RecyclerView recyclerView) {
        this.f4728 = recyclerView;
        recyclerView.setTag(com.lineagem.botv3.R.id.item_click_support, this);
        recyclerView.m1801(this.f4729);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p026.C1053 m5074(androidx.recyclerview.widget.RecyclerView recyclerView) {
        p026.C1053 c1053 = (p026.C1053) recyclerView.getTag(com.lineagem.botv3.R.id.item_click_support);
        return c1053 == null ? new p026.C1053(recyclerView) : c1053;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p026.C1053 m5075(p026.C1053.InterfaceC1055 interfaceC1055) {
        this.f4726 = interfaceC1055;
        return this;
    }

    /* JADX INFO: renamed from: በ.Ⲩ$ᡋ, reason: contains not printable characters */
    public class C1054 implements androidx.recyclerview.widget.RecyclerView.InterfaceC0400 {
        public C1054() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.InterfaceC0400
        /* JADX INFO: renamed from: ᡋ */
        public void mo1868(android.view.View view) {
            if (p026.C1053.this.f4726 != null) {
                view.setOnClickListener(p026.C1053.this.f4727);
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.InterfaceC0400
        /* JADX INFO: renamed from: 㷘 */
        public void mo1869(android.view.View view) {
        }
    }
}
