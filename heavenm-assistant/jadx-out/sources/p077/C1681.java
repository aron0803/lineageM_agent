package p077;

/* JADX INFO: renamed from: ⰿ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1681 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f8434;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long f8435;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long f8436;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long f8437;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long m6900() {
        return this.f8437;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Long m6901() {
        if (m6900() > 0) {
            return java.lang.Long.valueOf((long) ((m6903().longValue() / m6900()) * 60.0f * 60.0f * 1000.0f));
        }
        return 0L;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m6902(java.lang.Long l) {
        if (l.longValue() > this.f8436) {
            this.f8434 += l.longValue() - this.f8436;
        }
        this.f8437 += java.lang.System.currentTimeMillis() - this.f8435;
        this.f8435 = java.lang.System.currentTimeMillis();
        this.f8436 = l.longValue();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.Long m6903() {
        return java.lang.Long.valueOf(this.f8434);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m6904() {
        this.f8436 = 0L;
        this.f8434 = 0L;
        this.f8435 = 0L;
        this.f8437 = 0L;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m6905(java.lang.Long l) {
        this.f8436 = l.longValue();
        this.f8435 = java.lang.System.currentTimeMillis();
    }
}
