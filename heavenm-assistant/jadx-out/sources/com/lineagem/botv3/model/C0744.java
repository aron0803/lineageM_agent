package com.lineagem.botv3.model;

/* JADX INFO: renamed from: com.lineagem.botv3.model.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0744 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @p106.InterfaceC2210("hostile")
    private boolean f3449;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    @p106.InterfaceC2210("attackSkillID")
    private int f3450;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    @p106.InterfaceC2210("attackID")
    private int f3451;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @p106.InterfaceC2210("clanQuestTarget")
    private boolean f3452;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    @p106.InterfaceC2210("effect")
    private int[] f3453;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @p106.InterfaceC2210("clanName")
    private java.lang.String f3454;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @p106.InterfaceC2210("x")
    private int f3455;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @p106.InterfaceC2210("objectKey")
    private long f3456;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @p106.InterfaceC2210("name")
    private java.lang.String f3457;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @p106.InterfaceC2210("attackMe")
    private boolean f3458;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    @p106.InterfaceC2210("earthObjectID")
    private int f3459;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @p106.InterfaceC2210("y")
    private int f3460;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    @p106.InterfaceC2210("isMine")
    private boolean f3461;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @p106.InterfaceC2210("serverID")
    private int f3462;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    @p106.InterfaceC2210("buff")
    private java.util.List<com.lineagem.botv3.model.C0744.C0745> f3463;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @p106.InterfaceC2210("type")
    private int f3464;

    /* JADX INFO: renamed from: com.lineagem.botv3.model.㭈$Ⲩ, reason: contains not printable characters */
    public static class C0745 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @p106.InterfaceC2210("remainTime")
        private long f3465;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @p106.InterfaceC2210("skillID")
        private int f3466;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m3803() {
            return this.f3466;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public long m3804() {
            return this.f3465;
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m3783() {
        return this.f3455;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m3784() {
        return this.f3461;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m3785() {
        return this.f3464 == 22;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m3786() {
        return this.f3464 == 3;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m3787() {
        return this.f3460;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m3788() {
        return this.f3449;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String m3789() {
        return this.f3454;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m3790() {
        return this.f3459;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m3791() {
        return this.f3462;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m3792() {
        return this.f3451;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m3793() {
        return p099.C2069.m7451(p062.C1469.f7738, this.f3457);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m3794() {
        return this.f3464 == 2;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m3795() {
        return this.f3464;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m3796(int i, long j) {
        java.util.List<com.lineagem.botv3.model.C0744.C0745> list = this.f3463;
        if (list == null) {
            return false;
        }
        for (com.lineagem.botv3.model.C0744.C0745 c0745 : list) {
            if (c0745.m3803() == i && c0745.m3804() >= j) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.String m3797() {
        return this.f3457;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m3798() {
        return this.f3458;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m3799() {
        return this.f3464 == 6;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m3800(int i) {
        java.util.List<com.lineagem.botv3.model.C0744.C0745> list = this.f3463;
        if (list == null) {
            return false;
        }
        java.util.Iterator<com.lineagem.botv3.model.C0744.C0745> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().m3803() == i) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m3801() {
        return this.f3452;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public long m3802() {
        return this.f3456;
    }
}
