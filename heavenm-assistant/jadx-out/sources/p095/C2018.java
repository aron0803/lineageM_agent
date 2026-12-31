package p095;

/* JADX INFO: renamed from: 㗇.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2018 extends p095.C2012 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @p106.InterfaceC2210("teamID")
    private int f9728;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @p106.InterfaceC2210("event")
    private java.util.List<p095.C2008.C2009> f9729;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @p106.InterfaceC2210("buffCardID")
    @java.lang.Deprecated
    private int f9730;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @p106.InterfaceC2210("spotID")
    private int f9731;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @p106.InterfaceC2210("restTime")
    private long f9732;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @p106.InterfaceC2210("buffCardIDs")
    private java.util.List<java.lang.Integer> f9733;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @p106.InterfaceC2210("buffs")
    private java.util.List<java.lang.Integer> f9734;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @p106.InterfaceC2210("startTime")
    private long f9735;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m7294() {
        return this.f9728;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean m7295(int i) {
        if (i == 1) {
            return this.f9734.contains(64);
        }
        if (i == 2) {
            return this.f9734.contains(1);
        }
        if (i != 98) {
            return false;
        }
        return this.f9734.contains(32);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<java.lang.Integer> m7296() {
        return this.f9733;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m7297() {
        return this.f9731;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public long m7298() {
        return this.f9735;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m7299() {
        java.util.List<p095.C2008.C2009> list = this.f9729;
        if (list != null && list.size() > 0) {
            java.util.List<p095.C2008.C2009> list2 = this.f9729;
            if (list2.get(list2.size() - 1).m7251() == 0) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<p095.C2008.C2009> m7300() {
        return this.f9729;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m7301(int i) {
        if (i == 1) {
            return this.f9734.contains(74);
        }
        if (i == 2) {
            return this.f9734.contains(11);
        }
        if (i != 98) {
            return false;
        }
        return this.f9734.contains(42);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m7302() {
        p062.C1447.C1448 c1448M6390;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        int i = 0;
        for (p095.C2008.C2009 c2009 : this.f9729) {
            if (c2009.m7249() > 0 && (c1448M6390 = p062.C1447.m6390(c2009.m7249())) != null && !arrayList.contains(c1448M6390.m6392())) {
                i++;
                arrayList.add(c1448M6390.m6392());
            }
        }
        return m7299() ? i / 2 : i + 1;
    }
}
