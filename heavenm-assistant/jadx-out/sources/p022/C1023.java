package p022;

/* JADX INFO: renamed from: Ⴢ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1023 extends p105.AbstractC2162<java.sql.Time> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f4627 = new p022.C1023.C1024();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.text.DateFormat f4628;

    /* JADX INFO: renamed from: Ⴢ.ᡋ$Ⲩ, reason: contains not printable characters */
    public class C1024 implements p105.InterfaceC2207 {
        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            p022.C1023.C1024 c1024 = null;
            if (c1735.m7082() == java.sql.Time.class) {
                return new p022.C1023(c1024);
            }
            return null;
        }
    }

    public /* synthetic */ C1023(p022.C1023.C1024 c1024) {
        this();
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo4964(p054.C1324 c1324, java.sql.Time time) throws java.io.IOException {
        java.lang.String str;
        if (time == null) {
            c1324.mo6068();
            return;
        }
        synchronized (this) {
            str = this.f4628.format((java.util.Date) time);
        }
        c1324.mo6069(str);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.sql.Time mo4962(p054.C1325 c1325) throws java.io.IOException {
        java.sql.Time time;
        if (c1325.m6109() == p054.EnumC1323.NULL) {
            c1325.m6101();
            return null;
        }
        java.lang.String strM6087 = c1325.m6087();
        synchronized (this) {
            java.util.TimeZone timeZone = this.f4628.getTimeZone();
            try {
                try {
                    time = new java.sql.Time(this.f4628.parse(strM6087).getTime());
                    this.f4628.setTimeZone(timeZone);
                } catch (java.text.ParseException e) {
                    throw new p105.C2194("Failed parsing '" + strM6087 + "' as SQL Time; at path " + c1325.m6111(), e);
                }
            } catch (java.lang.Throwable th) {
                this.f4628.setTimeZone(timeZone);
                throw th;
            }
        }
        return time;
    }

    private C1023() {
        this.f4628 = new java.text.SimpleDateFormat("hh:mm:ss a");
    }
}
