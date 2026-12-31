package p112;

/* JADX INFO: renamed from: 㫗.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2313 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p112.C2313 f10734;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.location.LocationManager f10735;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p112.C2313.C2314 f10736 = new p112.C2313.C2314();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f10737;

    /* JADX INFO: renamed from: 㫗.㿊$Ⲩ, reason: contains not printable characters */
    public static class C2314 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public long f10738;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public long f10739;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public long f10740;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f10741;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public long f10742;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public long f10743;
    }

    public C2313(android.content.Context context, android.location.LocationManager locationManager) {
        this.f10737 = context;
        this.f10735 = locationManager;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p112.C2313 m8425(android.content.Context context) {
        if (f10734 == null) {
            android.content.Context applicationContext = context.getApplicationContext();
            f10734 = new p112.C2313(applicationContext, (android.location.LocationManager) applicationContext.getSystemService("location"));
        }
        return f10734;
    }

    @android.annotation.SuppressLint({"MissingPermission"})
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.location.Location m8426() {
        android.location.Location locationM8427 = p066.C1487.m6508(this.f10737, "android.permission.ACCESS_COARSE_LOCATION") == 0 ? m8427("network") : null;
        android.location.Location locationM8428 = p066.C1487.m6508(this.f10737, "android.permission.ACCESS_FINE_LOCATION") == 0 ? m8427("gps") : null;
        if (locationM8428 == null || locationM8427 == null) {
            return locationM8428 != null ? locationM8428 : locationM8427;
        }
        return locationM8428.getTime() > locationM8427.getTime() ? locationM8428 : locationM8427;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.location.Location m8427(java.lang.String str) {
        try {
            if (this.f10735.isProviderEnabled(str)) {
                return this.f10735.getLastKnownLocation(str);
            }
            return null;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m8428(android.location.Location location) {
        long j;
        long j2;
        p112.C2313.C2314 c2314 = this.f10736;
        long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
        p112.C2289 c2289M8342 = p112.C2289.m8342();
        c2289M8342.m8343(jCurrentTimeMillis - 86400000, location.getLatitude(), location.getLongitude());
        long j3 = c2289M8342.f10639;
        c2289M8342.m8343(jCurrentTimeMillis, location.getLatitude(), location.getLongitude());
        boolean z = c2289M8342.f10638 == 1;
        long j4 = c2289M8342.f10637;
        long j5 = c2289M8342.f10639;
        c2289M8342.m8343(jCurrentTimeMillis + 86400000, location.getLatitude(), location.getLongitude());
        long j6 = c2289M8342.f10637;
        if (j4 == -1 || j5 == -1) {
            j = jCurrentTimeMillis + 43200000;
        } else {
            if (jCurrentTimeMillis > j5) {
                j2 = j6;
            } else {
                j2 = jCurrentTimeMillis > j4 ? j5 : j4;
            }
            j = j2 + 60000;
        }
        c2314.f10741 = z;
        c2314.f10738 = j3;
        c2314.f10739 = j4;
        c2314.f10742 = j5;
        c2314.f10743 = j6;
        c2314.f10740 = j;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m8429() {
        p112.C2313.C2314 c2314 = this.f10736;
        if (m8430()) {
            return c2314.f10741;
        }
        android.location.Location locationM8426 = m8426();
        if (locationM8426 != null) {
            m8428(locationM8426);
            return c2314.f10741;
        }
        int i = java.util.Calendar.getInstance().get(11);
        return i < 6 || i >= 22;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m8430() {
        return this.f10736.f10740 > java.lang.System.currentTimeMillis();
    }
}
