package p101;

/* JADX INFO: renamed from: 㛩.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2078 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float f9816;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p058.C1349 f9817;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.text.TextPaint f9818 = new android.text.TextPaint(1);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p058.AbstractC1346 f9815 = new p101.C2078.C2080();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f9819 = true;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.ref.WeakReference<p101.C2078.InterfaceC2079> f9820 = new java.lang.ref.WeakReference<>(null);

    /* JADX INFO: renamed from: 㛩.Խ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC2079 {
        int[] getState();

        boolean onStateChange(int[] iArr);

        /* JADX INFO: renamed from: Ⲩ */
        void mo3085();
    }

    /* JADX INFO: renamed from: 㛩.Խ$Ⲩ, reason: contains not printable characters */
    public class C2080 extends p058.AbstractC1346 {
        public C2080() {
        }

        @Override // p058.AbstractC1346
        /* JADX INFO: renamed from: ᡋ */
        public void mo2996(android.graphics.Typeface typeface, boolean z) {
            if (z) {
                return;
            }
            p101.C2078.this.f9819 = true;
            p101.C2078.InterfaceC2079 interfaceC2079 = (p101.C2078.InterfaceC2079) p101.C2078.this.f9820.get();
            if (interfaceC2079 != null) {
                interfaceC2079.mo3085();
            }
        }

        @Override // p058.AbstractC1346
        /* JADX INFO: renamed from: Ⲩ */
        public void mo2997(int i) {
            p101.C2078.this.f9819 = true;
            p101.C2078.InterfaceC2079 interfaceC2079 = (p101.C2078.InterfaceC2079) p101.C2078.this.f9820.get();
            if (interfaceC2079 != null) {
                interfaceC2079.mo3085();
            }
        }
    }

    public C2078(p101.C2078.InterfaceC2079 interfaceC2079) {
        m7483(interfaceC2079);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m7479(p058.C1349 c1349, android.content.Context context) {
        if (this.f9817 != c1349) {
            this.f9817 = c1349;
            if (c1349 != null) {
                c1349.m6192(context, this.f9818, this.f9815);
                p101.C2078.InterfaceC2079 interfaceC2079 = this.f9820.get();
                if (interfaceC2079 != null) {
                    this.f9818.drawableState = interfaceC2079.getState();
                }
                c1349.m6187(context, this.f9818, this.f9815);
                this.f9819 = true;
            }
            p101.C2078.InterfaceC2079 interfaceC20710 = this.f9820.get();
            if (interfaceC20710 != null) {
                interfaceC20710.mo3085();
                interfaceC20710.onStateChange(interfaceC20710.getState());
            }
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m7480(boolean z) {
        this.f9819 = z;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final float m7481(java.lang.CharSequence charSequence) {
        if (charSequence == null) {
            return 0.0f;
        }
        return this.f9818.measureText(charSequence, 0, charSequence.length());
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float m7482(java.lang.String str) {
        if (!this.f9819) {
            return this.f9816;
        }
        float fM7481 = m7481(str);
        this.f9816 = fM7481;
        this.f9819 = false;
        return fM7481;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m7483(p101.C2078.InterfaceC2079 interfaceC2079) {
        this.f9820 = new java.lang.ref.WeakReference<>(interfaceC2079);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p058.C1349 m7484() {
        return this.f9817;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m7485(android.content.Context context) {
        this.f9817.m6187(context, this.f9818, this.f9815);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.text.TextPaint m7486() {
        return this.f9818;
    }
}
