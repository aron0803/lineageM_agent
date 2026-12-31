package com.lineagem.botv3.model;

/* JADX INFO: renamed from: com.lineagem.botv3.model.ϖ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0725 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @p106.InterfaceC2210("condition")
    private int f3348;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @p106.InterfaceC2210("hour")
    private int f3349;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @p106.InterfaceC2210("dayOfWeek")
    private boolean[] f3350 = {true, true, true, true, true, true, true};

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @p106.InterfaceC2210("enabled")
    private boolean f3351;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @p106.InterfaceC2210("minute")
    private int f3352;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @p106.InterfaceC2210("backupIndex")
    private int f3353;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m3595(int i, boolean z) {
        this.f3350[i] = z;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m3596(int i) {
        this.f3353 = i;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m3597() {
        return this.f3348;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m3598() {
        return this.f3349;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m3599(int i) {
        return this.f3350[i];
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m3600() {
        return this.f3353;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m3601() {
        return this.f3351;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m3602(boolean z) {
        this.f3351 = z;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m3603() {
        return this.f3352;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m3604(java.lang.String str) {
        java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat(p067.C1497.m6528("61+ecm0=\n", "oxekHwCwfD+JBBVLntSpznFCf2rWrt1jx/1BIPX0HvA=\n"), java.util.Locale.TAIWAN);
        simpleDateFormat.setTimeZone(java.util.TimeZone.getTimeZone(p067.C1497.m6528("PsqOWA8=\n", "eYfaczdcJ7JmXoTBiR/6qpdSJ2N4IB4vUOh93ydPZV0=\n")));
        try {
            java.util.Date date = simpleDateFormat.parse(str);
            java.util.Calendar calendar = java.util.Calendar.getInstance(java.util.TimeZone.getTimeZone(p067.C1497.m6528("27RHPoo=\n", "nPkTFbKe+T2izLUWbaecCRb49Er/bgdjvit6ucd5Cr0=\n")));
            calendar.setTime(date);
            this.f3349 = calendar.get(11);
            this.f3352 = calendar.get(12);
        } catch (java.text.ParseException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m3605(int i) {
        this.f3348 = i;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m3606() {
        return java.lang.String.format(java.util.Locale.TAIWAN, p067.C1497.m6528("HeXSmifwfcGc\n", "ONXg/h3VTfP4/8nUhjjc5r/PAXgwzbCgptjXnE6oAfg=\n"), java.lang.Integer.valueOf(this.f3349), java.lang.Integer.valueOf(this.f3352));
    }
}
