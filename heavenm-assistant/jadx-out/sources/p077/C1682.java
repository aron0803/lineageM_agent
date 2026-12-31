package p077;

/* JADX INFO: renamed from: ⰿ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1682 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public float f8438;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long f8439;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float f8440;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long f8441;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public long f8442;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long m6906() {
        return this.f8441;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Float m6907() {
        return m6906() > 0 ? java.lang.Float.valueOf((m6909().floatValue() / m6906()) * 60.0f * 60.0f * 1000.0f) : java.lang.Float.valueOf(0.0f);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m6908(java.lang.Float f) {
        this.f8440 = f.floatValue();
        this.f8439 = java.lang.System.currentTimeMillis();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.Float m6909() {
        return java.lang.Float.valueOf(this.f8438);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m6910(java.lang.Float f) {
        if (f.floatValue() > this.f8440) {
            this.f8438 += f.floatValue() - this.f8440;
        }
        this.f8441 += java.lang.System.currentTimeMillis() - this.f8439;
        this.f8442 += java.lang.System.currentTimeMillis() - this.f8439;
        this.f8439 = java.lang.System.currentTimeMillis();
        this.f8440 = f.floatValue();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long m6911() {
        return this.f8442;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m6912() {
        this.f8440 = 0.0f;
        this.f8438 = 0.0f;
        this.f8439 = 0L;
        this.f8441 = 0L;
    }
}
