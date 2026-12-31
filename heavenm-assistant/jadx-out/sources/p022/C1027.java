package p022;

/* JADX INFO: renamed from: Ⴢ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1027 extends p105.AbstractC2162<java.sql.Date> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f4631 = new p022.C1027.C1028();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.text.DateFormat f4632;

    /* JADX INFO: renamed from: Ⴢ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1028 implements p105.InterfaceC2207 {
        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            p022.C1027.C1028 c1028 = null;
            if (c1735.m7082() == java.sql.Date.class) {
                return new p022.C1027(c1028);
            }
            return null;
        }
    }

    public /* synthetic */ C1027(p022.C1027.C1028 c1028) {
        this();
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo4964(p054.C1324 c1324, java.sql.Date date) throws java.io.IOException {
        java.lang.String str;
        if (date == null) {
            c1324.mo6068();
            return;
        }
        synchronized (this) {
            str = this.f4632.format((java.util.Date) date);
        }
        c1324.mo6069(str);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.sql.Date mo4962(p054.C1325 c1325) throws java.io.IOException {
        java.sql.Date date;
        if (c1325.m6109() == p054.EnumC1323.NULL) {
            c1325.m6101();
            return null;
        }
        java.lang.String strM6087 = c1325.m6087();
        synchronized (this) {
            java.util.TimeZone timeZone = this.f4632.getTimeZone();
            try {
                try {
                    date = new java.sql.Date(this.f4632.parse(strM6087).getTime());
                    this.f4632.setTimeZone(timeZone);
                } catch (java.text.ParseException e) {
                    throw new p105.C2194("Failed parsing '" + strM6087 + "' as SQL Date; at path " + c1325.m6111(), e);
                }
            } catch (java.lang.Throwable th) {
                this.f4632.setTimeZone(timeZone);
                throw th;
            }
        }
        return date;
    }

    private C1027() {
        this.f4632 = new java.text.SimpleDateFormat("MMM d, yyyy");
    }
}
