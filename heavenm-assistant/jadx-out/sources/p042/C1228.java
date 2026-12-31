package p042;

/* JADX INFO: renamed from: ᕎ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1228 extends p042.AbstractC1218 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p145.AbstractC2765 f5188;

    public C1228(p145.AbstractC2765 abstractC2765, p145.AbstractC2770 abstractC2770) {
        super(abstractC2770);
        if (abstractC2765 == null) {
            throw new java.lang.IllegalArgumentException("The field must not be null");
        }
        if (!abstractC2765.mo5729()) {
            throw new java.lang.IllegalArgumentException("The field must be supported");
        }
        this.f5188 = abstractC2765;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: Խ */
    public boolean mo5441() {
        return this.f5188.mo5441();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final p145.AbstractC2765 m5762() {
        return this.f5188;
    }
}
