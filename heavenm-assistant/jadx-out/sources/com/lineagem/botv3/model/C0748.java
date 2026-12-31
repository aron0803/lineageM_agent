package com.lineagem.botv3.model;

/* JADX INFO: renamed from: com.lineagem.botv3.model.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0748 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @p106.InterfaceC2210("y")
    private int f3473;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    @p106.InterfaceC2210("buff")
    private int[] f3474;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    @p106.InterfaceC2210("isMe")
    private boolean f3475;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @p106.InterfaceC2210("name")
    private java.lang.String f3476;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    @p106.InterfaceC2210("isLeader")
    private boolean f3477;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @p106.InterfaceC2210("index")
    private int f3478;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @p106.InterfaceC2210("playerID")
    private int f3479;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @p106.InterfaceC2210("zoneID")
    private int f3480;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @p106.InterfaceC2210("objectKey")
    private long f3481;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @p106.InterfaceC2210("x")
    private int f3482;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    @p106.InterfaceC2210("maxHP")
    private int f3483;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @p106.InterfaceC2210("mapName")
    private java.lang.String f3484;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    @p106.InterfaceC2210("curMP")
    private int f3485;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @p106.InterfaceC2210("curHP")
    private int f3486;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    @p106.InterfaceC2210("maxMP")
    private int f3487;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @p106.InterfaceC2210("worldID")
    private int f3488;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m3814() {
        return this.f3473;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean m3815(int... iArr) {
        int[] iArr2 = this.f3474;
        if (iArr2 != null) {
            for (int i : iArr2) {
                if (p099.C2069.m7453(iArr, i)) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m3816() {
        return this.f3478;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.String m3817() {
        return this.f3476;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m3818() {
        return this.f3488;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float m3819() {
        return (this.f3486 / this.f3483) * 100.0f;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m3820() {
        return this.f3482;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m3821() {
        return this.f3477;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long m3822() {
        return this.f3481;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m3823() {
        return this.f3475;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m3824(p062.C1467.C1468... c1468Arr) {
        if (this.f3474 != null && c1468Arr != null) {
            for (p062.C1467.C1468 c1468 : c1468Arr) {
                if (p099.C2069.m7453(this.f3474, c1468.m6478())) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m3825() {
        return this.f3479;
    }
}
