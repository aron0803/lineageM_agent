package p090;

/* JADX INFO: renamed from: ㄪ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1784 extends p090.C1801 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @p106.InterfaceC2210("buffRecover")
    private boolean f9080;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @p106.InterfaceC2210("teamID")
    private int f9081;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @p106.InterfaceC2210("spotID")
    private int f9082;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @p106.InterfaceC2210("buffHP")
    private boolean f9083;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @p106.InterfaceC2210("deckID")
    private int f9084;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @p106.InterfaceC2210("buffCardIDs")
    private java.util.List<java.lang.Integer> f9085;

    public C1784(int i, int i2, int i3, int... iArr) {
        super(i);
        this.f9085 = new java.util.ArrayList();
        this.f9084 = i2;
        this.f9082 = i3;
        m7166(iArr);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m7166(int[] iArr) {
        this.f9085.clear();
        for (int i : iArr) {
            this.f9085.add(java.lang.Integer.valueOf(i));
        }
    }

    public C1784(int i, int i2, int i3, int i4, boolean z, boolean z2, int... iArr) {
        super(i);
        this.f9085 = new java.util.ArrayList();
        this.f9084 = i2;
        this.f9082 = i3;
        this.f9083 = z;
        this.f9080 = z2;
        this.f9081 = i4;
        m7166(iArr);
    }
}
