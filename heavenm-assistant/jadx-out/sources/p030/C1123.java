package p030;

/* JADX INFO: renamed from: ᐔ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1123 extends p005.AbstractC0836.AbstractC0840 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p005.AbstractC0836.C0837[] f4852;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.String[] f4854;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long f4853 = 20;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f4851 = 0;

    /* JADX WARN: Code duplicated, block: B:9:0x0021  */
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final p030.C1127 m5297() {
        p030.C1127 c1127M5298;
        if (m5299(1) || !m5299(2)) {
            c1127M5298 = null;
        } else {
            try {
                c1127M5298 = m5298("su", "--mount-master");
                try {
                    if (!c1127M5298.m4367()) {
                        c1127M5298 = null;
                    }
                } catch (p005.C0844 unused) {
                }
            } catch (p005.C0844 unused2) {
            }
        }
        if (c1127M5298 == null && !m5299(1)) {
            try {
                c1127M5298 = m5298("su");
                c1127M5298 = c1127M5298.m4367() ? c1127M5298 : null;
            } catch (p005.C0844 unused3) {
            }
        }
        if (c1127M5298 != null) {
            return c1127M5298;
        }
        if (!m5299(1)) {
            p030.C1115.m5289(false);
        }
        return m5298("sh");
    }

    @Override // p005.AbstractC0836.AbstractC0840
    /* JADX INFO: renamed from: ᡋ */
    public p005.AbstractC0836.AbstractC0840 mo4373(int i) {
        this.f4851 = i;
        return this;
    }

    @Override // p005.AbstractC0836.AbstractC0840
    /* JADX INFO: renamed from: ⰼ */
    public p005.AbstractC0836.AbstractC0840 mo4374(long j) {
        this.f4853 = j;
        return this;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p030.C1127 m5298(java.lang.String... strArr) {
        try {
            android.text.TextUtils.join(" ", strArr);
            return m5301(java.lang.Runtime.getRuntime().exec(strArr));
        } catch (java.io.IOException e) {
            throw new p005.C0844("Unable to create a shell!", e);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m5299(int i) {
        return (this.f4851 & i) == i;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p030.C1127 m5300() {
        java.lang.String[] strArr = this.f4854;
        return strArr != null ? m5298(strArr) : m5297();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p030.C1127 m5301(java.lang.Process process) {
        try {
            p030.C1127 c1127 = new p030.C1127(this, process);
            if (m5299(8)) {
                p005.AbstractC0836.f3689 = true;
            }
            p030.C1133.m5325(c1127);
            if (this.f4852 != null) {
                p030.C1115.m5286();
                for (p005.AbstractC0836.C0837 c0837 : this.f4852) {
                }
            }
            return c1127;
        } catch (java.io.IOException e) {
            throw new p005.C0844("Unable to create a shell!", e);
        }
    }
}
