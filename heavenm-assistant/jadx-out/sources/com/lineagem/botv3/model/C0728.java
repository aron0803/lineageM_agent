package com.lineagem.botv3.model;

/* JADX INFO: renamed from: com.lineagem.botv3.model.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0728 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @p106.InterfaceC2210("enableDuration")
    private boolean f3363;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    @p106.InterfaceC2210("resumeSchedule")
    private boolean f3364;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @p106.InterfaceC2210("durationMinutes")
    private int f3367;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    @p106.InterfaceC2210("forceMap")
    private boolean f3368;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @p106.InterfaceC2210("mapType")
    private int f3369;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @p106.InterfaceC2210("mapName")
    private java.lang.String f3370;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @p106.InterfaceC2210("finishHour")
    private int f3371;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @p106.InterfaceC2210("enabled")
    private boolean f3372;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @p106.InterfaceC2210("finishMinute")
    private int f3373;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    @p106.InterfaceC2210("finished")
    private boolean f3374;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @p106.InterfaceC2210("startHour")
    private int f3375;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    @p106.InterfaceC2210("escapeTime")
    private long f3376;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @p106.InterfaceC2210("startMinute")
    private int f3380;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @p106.InterfaceC2210("settings")
    private com.lineagem.botv3.model.ScheduleSetting f3378 = new com.lineagem.botv3.model.ScheduleSetting();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    @p106.InterfaceC2210("dayOfWeek")
    private boolean[] f3379 = {true, true, true, true, true, true, true};

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    @p106.InterfaceC2210("entryCount")
    private int f3366 = 0;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    @p106.InterfaceC2210("entryTime")
    private long f3377 = 0;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    @p106.InterfaceC2210("duration")
    private long f3365 = 0;

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean m3629() {
        return this.f3376 == -1 || java.lang.System.currentTimeMillis() < this.f3376;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m3630() {
        return this.f3373;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean m3631() {
        return this.f3372;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public boolean m3632() {
        return this.f3369 == 1;
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public void m3633(java.lang.String str) {
        java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat(p067.C1497.m6528("1gdDB+Q=\n", "nk95aokbudgpT6VkZkU5hqgj6tF8FKTz+pCIuzUNwIU=\n"), java.util.Locale.TAIWAN);
        simpleDateFormat.setTimeZone(java.util.TimeZone.getTimeZone(p067.C1497.m6528("NgC9gAg=\n", "cU3pqzBvM4ljkmDlZ3rvcI+wxHCSaQ/oesKSn4qz/2E=\n")));
        try {
            java.util.Date date = simpleDateFormat.parse(str);
            java.util.Calendar calendar = java.util.Calendar.getInstance(java.util.TimeZone.getTimeZone(p067.C1497.m6528("aXHQl4E=\n", "LjyEvLmV++HcR5mv57RR2NsHifCy3R2wSQli4PPDNwI=\n")));
            calendar.setTime(date);
            this.f3371 = calendar.get(11);
            this.f3373 = calendar.get(12);
        } catch (java.text.ParseException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m3634() {
        if (!m3653()) {
            return false;
        }
        return p062.C1473.f7893.equals(p062.C1459.m6447(this.f3370));
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public boolean m3635() {
        return this.f3364;
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public void m3636(int i) {
        this.f3367 = i;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public boolean m3637() {
        p062.C1459.C1460 c1460M6445;
        return m3645() && (c1460M6445 = p062.C1459.m6445(this.f3370)) != null && p099.C2069.m7450(p062.C1459.f7376, c1460M6445);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m3638() {
        return this.f3369 == 0;
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public void m3639(int i, boolean z) {
        this.f3379[i] = z;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public boolean m3640() {
        return this.f3369 == 10;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public boolean m3641() {
        if (!m3653()) {
            return false;
        }
        return p062.C1459.f7368.equals(p062.C1459.m6447(this.f3370));
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean m3642() {
        return this.f3363;
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public void m3643() {
        this.f3377 = java.lang.System.currentTimeMillis();
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public boolean m3644() {
        p062.C1459.C1460 c1460M6442;
        return m3659() && (c1460M6442 = p062.C1459.m6442(this.f3370)) != null && p099.C2069.m7450(p062.C1459.f7302, c1460M6442);
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public boolean m3645() {
        return this.f3369 == 4;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.String m3646() {
        return java.lang.String.format(java.util.Locale.TAIWAN, p067.C1497.m6528("iFauwdD2Miq7\n", "rWacperTAhjfVZMJLoZiPcfXA/zb9skZk7ynoD0B2v8=\n"), java.lang.Integer.valueOf(this.f3375), java.lang.Integer.valueOf(this.f3380));
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public boolean m3647() {
        if (!m3653()) {
            return false;
        }
        return p062.C1459.f7409.equals(p062.C1459.m6447(this.f3370));
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.String m3648() {
        return java.lang.String.format(java.util.Locale.TAIWAN, p067.C1497.m6528("DIz/ljPB3sKr\n", "KbzN8gnk7vDPOu5ePDjRQayXh6PE0U9mw/c54NvlBEY=\n"), java.lang.Integer.valueOf(this.f3371), java.lang.Integer.valueOf(this.f3373));
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public boolean m3649() {
        return m3638() || m3632();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m3650() {
        return this.f3380;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m3651() {
        this.f3366++;
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public boolean m3652() {
        p062.C1459.C1460 c1460M6441;
        if (m3674() || m3632() || m3638()) {
            return true;
        }
        if (m3658()) {
            p062.C1461.C1462 c1462M6460 = p062.C1461.m6460(m3689());
            if (c1462M6460 != null) {
                return c1462M6460.m3726();
            }
            return false;
        }
        if (m3669()) {
            p062.C1461.C1462 c1462M6461 = p062.C1461.m6461(m3689());
            if (c1462M6461 != null) {
                return c1462M6461.m3726();
            }
            return false;
        }
        if (m3653()) {
            p062.C1459.C1460 c1460M6447 = p062.C1459.m6447(m3689());
            if (c1460M6447 != null) {
                return c1460M6447.m3726();
            }
            return false;
        }
        if (m3645()) {
            p062.C1459.C1460 c1460M6445 = p062.C1459.m6445(m3689());
            if (c1460M6445 != null) {
                return c1460M6445.m3726();
            }
            return false;
        }
        if (m3659()) {
            p062.C1459.C1460 c1460M6442 = p062.C1459.m6442(m3689());
            if (c1460M6442 != null) {
                return c1460M6442.m3726();
            }
            return false;
        }
        if (m3681()) {
            p062.C1459.C1460 c1460M6443 = p062.C1459.m6443(m3689());
            if (c1460M6443 != null) {
                return c1460M6443.m3726();
            }
            return false;
        }
        if (m3676()) {
            p062.C1459.C1460 c1460M6444 = p062.C1459.m6444(m3689());
            if (c1460M6444 != null) {
                return c1460M6444.m3726();
            }
            return false;
        }
        if (m3686()) {
            p062.C1459.C1460 c1460M6446 = p062.C1459.m6446(m3689());
            if (c1460M6446 != null) {
                return c1460M6446.m3726();
            }
            return false;
        }
        if (!m3640() || (c1460M6441 = p062.C1459.m6441(m3689())) == null) {
            return false;
        }
        return c1460M6441.m3726();
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public boolean m3653() {
        return this.f3369 == 3;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public boolean m3654() {
        if (!m3669()) {
            return false;
        }
        return p062.C1461.f7483.equals(p062.C1461.m6461(this.f3370));
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public void m3655(java.lang.String str) {
        this.f3370 = str;
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public void m3656() {
        this.f3365 = 0L;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean m3657() {
        if (!m3653()) {
            return false;
        }
        return p062.C1459.f7425.equals(p062.C1459.m6447(this.f3370));
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public boolean m3658() {
        return this.f3369 == 8;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean m3659() {
        return this.f3369 == 5;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m3660() {
        this.f3366--;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m3661() {
        return this.f3366;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m3662() {
        return m3658() || m3669() || m3653() || m3645() || m3659() || m3681() || m3676();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m3663(long j) {
        this.f3365 += j;
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public void m3664(java.lang.String str) {
        java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat(p067.C1497.m6528("hUpHPJU=\n", "zQJ9UfhrAwkG/NpvffMwm9J23L5h9sN7RkblAgeFk6U=\n"), java.util.Locale.TAIWAN);
        simpleDateFormat.setTimeZone(java.util.TimeZone.getTimeZone(p067.C1497.m6528("ERSoOlI=\n", "Vln8EWrX5InggPz1BRcJi0oNCQ4vaBjdyroow9hmDT8=\n")));
        try {
            java.util.Date date = simpleDateFormat.parse(str);
            java.util.Calendar calendar = java.util.Calendar.getInstance(java.util.TimeZone.getTimeZone(p067.C1497.m6528("l3xzSMk=\n", "0DEnY/EJzRH4X8kXcjtdcGlp7d/DgaX8ovCBikvDJos=\n")));
            calendar.setTime(date);
            this.f3375 = calendar.get(11);
            this.f3380 = calendar.get(12);
        } catch (java.text.ParseException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public void m3665() {
        this.f3377 = 0L;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m3666() {
        p062.C1459.C1460 c1460M6447;
        return m3653() && (c1460M6447 = p062.C1459.m6447(this.f3370)) != null && p099.C2069.m7450(p062.C1459.f7265, c1460M6447);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean m3667() {
        p062.C1461.C1462 c1462M6461;
        return m3669() && (c1462M6461 = p062.C1461.m6461(this.f3370)) != null && p099.C2069.m7450(p062.C1461.f7505, c1462M6461);
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public boolean m3668() {
        p062.C1461.C1462 c1462M6461;
        return m3669() && (c1462M6461 = p062.C1461.m6461(this.f3370)) != null && p099.C2069.m7450(p062.C1461.f7497, c1462M6461);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public boolean m3669() {
        return this.f3369 == 2;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public boolean m3670() {
        p062.C1461.C1462 c1462M6461;
        return m3669() && (c1462M6461 = p062.C1461.m6461(this.f3370)) != null && p099.C2069.m7450(p062.C1461.f7473, c1462M6461);
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public void m3671() {
        this.f3366 = 0;
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public void m3672(int i) {
        if (i == -1) {
            this.f3376 = -1L;
        } else {
            this.f3376 = java.lang.System.currentTimeMillis() + (((long) i) * 1000);
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m3673(int i) {
        return this.f3379[i];
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public boolean m3674() {
        return this.f3369 == -1;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m3675() {
        return this.f3371;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m3676() {
        return this.f3369 == 7;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m3677() {
        return this.f3369;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean m3678() {
        return (this.f3375 * 60) + this.f3380 == (this.f3371 * 60) + this.f3373;
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public void m3679(boolean z) {
        this.f3374 = z;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long m3680() {
        return this.f3365;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public boolean m3681() {
        return this.f3369 == 6;
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public void m3682(boolean z) {
        this.f3363 = z;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean m3683() {
        return this.f3374;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public com.lineagem.botv3.model.ScheduleSetting m3684() {
        return this.f3378;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean m3685() {
        p062.C1459.C1460 c1460M6445;
        return m3645() && (c1460M6445 = p062.C1459.m6445(this.f3370)) != null && p099.C2069.m7450(p062.C1459.f7282, c1460M6445);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public boolean m3686() {
        return this.f3369 == 9;
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public void m3687(boolean z) {
        this.f3364 = z;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m3688() {
        if (!m3653()) {
            return false;
        }
        return p062.C1459.f7386.equals(p062.C1459.m6447(this.f3370));
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String m3689() {
        return this.f3370;
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public void m3690(boolean z) {
        this.f3372 = z;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int m3691() {
        return this.f3375;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean m3692() {
        p062.C1459.C1460 c1460M6447;
        return m3653() && (c1460M6447 = p062.C1459.m6447(this.f3370)) != null && p099.C2069.m7450(p062.C1459.f7451, c1460M6447);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m3693() {
        if (!m3653()) {
            return false;
        }
        return p062.C1459.f7269.equals(p062.C1459.m6447(this.f3370));
    }

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public void m3694(int i) {
        this.f3369 = i;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m3695() {
        return this.f3367;
    }
}
