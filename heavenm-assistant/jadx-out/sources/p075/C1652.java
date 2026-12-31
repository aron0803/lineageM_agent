package p075;

/* JADX INFO: renamed from: ⰱ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1652<T extends java.util.Date> extends p105.AbstractC2162<T> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f8372 = new p075.C1652.C1655();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.List<java.text.DateFormat> f8373;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p075.C1652.AbstractC1653<T> f8374;

    /* JADX INFO: renamed from: ⰱ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C1655 implements p105.InterfaceC2207 {
        public java.lang.String toString() {
            return "DefaultDateTypeAdapter#DEFAULT_STYLE_FACTORY";
        }

        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            p075.C1652.C1655 c1655 = null;
            if (c1735.m7082() != java.util.Date.class) {
                return null;
            }
            int i = 2;
            return new p075.C1652(p075.C1652.AbstractC1653.f8375, i, i, c1655);
        }
    }

    public /* synthetic */ C1652(p075.C1652.AbstractC1653 abstractC1653, int i, int i2, p075.C1652.C1655 c1655) {
        this(abstractC1653, i, i2);
    }

    public java.lang.String toString() {
        java.text.DateFormat dateFormat = this.f8373.get(0);
        if (dateFormat instanceof java.text.SimpleDateFormat) {
            return "DefaultDateTypeAdapter(" + ((java.text.SimpleDateFormat) dateFormat).toPattern() + ')';
        }
        return "DefaultDateTypeAdapter(" + dateFormat.getClass().getSimpleName() + ')';
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public T mo4962(p054.C1325 c1325) throws java.io.IOException {
        if (c1325.m6109() == p054.EnumC1323.NULL) {
            c1325.m6101();
            return null;
        }
        return (T) this.f8374.mo4972(m6861(c1325));
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo4964(p054.C1324 c1324, java.util.Date date) throws java.io.IOException {
        java.lang.String str;
        if (date == null) {
            c1324.mo6068();
            return;
        }
        java.text.DateFormat dateFormat = this.f8373.get(0);
        synchronized (this.f8373) {
            str = dateFormat.format(date);
        }
        c1324.mo6069(str);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.Date m6861(p054.C1325 c1325) throws java.io.IOException {
        java.lang.String strM6087 = c1325.m6087();
        synchronized (this.f8373) {
            try {
                for (java.text.DateFormat dateFormat : this.f8373) {
                    java.util.TimeZone timeZone = dateFormat.getTimeZone();
                    try {
                        try {
                            java.util.Date date = dateFormat.parse(strM6087);
                            dateFormat.setTimeZone(timeZone);
                            return date;
                        } catch (java.lang.Throwable th) {
                            dateFormat.setTimeZone(timeZone);
                            throw th;
                        }
                    } catch (java.text.ParseException unused) {
                        dateFormat.setTimeZone(timeZone);
                    }
                }
                try {
                    return p072.C1600.m6777(strM6087, new java.text.ParsePosition(0));
                } catch (java.text.ParseException e) {
                    throw new p105.C2194("Failed parsing '" + strM6087 + "' as Date; at path " + c1325.m6111(), e);
                }
            } catch (java.lang.Throwable th2) {
                throw th2;
            }
        }
    }

    public C1652(p075.C1652.AbstractC1653<T> abstractC1653, int i, int i2) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        this.f8373 = arrayList;
        java.util.Objects.requireNonNull(abstractC1653);
        this.f8374 = abstractC1653;
        java.util.Locale locale = java.util.Locale.US;
        arrayList.add(java.text.DateFormat.getDateTimeInstance(i, i2, locale));
        if (!java.util.Locale.getDefault().equals(locale)) {
            arrayList.add(java.text.DateFormat.getDateTimeInstance(i, i2));
        }
        if (p059.C1410.m6272()) {
            arrayList.add(p059.C1400.m6256(i, i2));
        }
    }

    /* JADX INFO: renamed from: ⰱ.ⰼ$ᡋ, reason: contains not printable characters */
    public static abstract class AbstractC1653<T extends java.util.Date> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final p075.C1652.AbstractC1653<java.util.Date> f8375 = new p075.C1652.AbstractC1653.C1654(java.util.Date.class);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.Class<T> f8376;

        public AbstractC1653(java.lang.Class<T> cls) {
            this.f8376 = cls;
        }

        /* JADX INFO: renamed from: Ⲩ */
        public abstract T mo4972(java.util.Date date);

        /* JADX INFO: renamed from: ⰱ.ⰼ$ᡋ$Ⲩ, reason: contains not printable characters */
        public class C1654 extends p075.C1652.AbstractC1653<java.util.Date> {
            public C1654(java.lang.Class cls) {
                super(cls);
            }

            @Override // p075.C1652.AbstractC1653
            /* JADX INFO: renamed from: Ⲩ */
            public java.util.Date mo4972(java.util.Date date) {
                return date;
            }
        }
    }
}
