package p029;

/* JADX INFO: renamed from: ᐂ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1100 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p137.C2617<java.lang.String, android.graphics.Typeface> f4813;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p029.C1097 f4814;

    /* JADX INFO: renamed from: ᐂ.ᜩ$Ⲩ, reason: contains not printable characters */
    public static class C1101 extends p021.C1004.C1006 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p079.C1696.AbstractC1700 f4815;

        public C1101(p079.C1696.AbstractC1700 abstractC1700) {
            this.f4815 = abstractC1700;
        }

        @Override // p021.C1004.C1006
        /* JADX INFO: renamed from: ᡋ */
        public void mo4934(android.graphics.Typeface typeface) {
            p079.C1696.AbstractC1700 abstractC1700 = this.f4815;
            if (abstractC1700 != null) {
                abstractC1700.mo6195(typeface);
            }
        }

        @Override // p021.C1004.C1006
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4935(int i) {
            p079.C1696.AbstractC1700 abstractC1700 = this.f4815;
            if (abstractC1700 != null) {
                abstractC1700.mo6194(i);
            }
        }
    }

    static {
        int i = android.os.Build.VERSION.SDK_INT;
        if (i >= 29) {
            f4814 = new p029.C1102();
        } else if (i >= 28) {
            f4814 = new p029.C1112();
        } else if (i >= 26) {
            f4814 = new p029.C1110();
        } else if (p029.C1108.m5260()) {
            f4814 = new p029.C1108();
        } else {
            f4814 = new p029.C1111();
        }
        f4813 = new p137.C2617<>(16);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.graphics.Typeface m5238(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr, int i) {
        return f4814.mo5229(context, cancellationSignal, c1005Arr, i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.graphics.Typeface m5239(android.content.Context context, p079.C1708.InterfaceC1711 interfaceC1711, android.content.res.Resources resources, int i, int i2, p079.C1696.AbstractC1700 abstractC1700, android.os.Handler handler, boolean z) {
        android.graphics.Typeface typefaceMo5232;
        if (interfaceC1711 instanceof p079.C1708.C1712) {
            p079.C1708.C1712 c1712 = (p079.C1708.C1712) interfaceC1711;
            android.graphics.Typeface typefaceM5242 = m5242(c1712.m6992());
            if (typefaceM5242 != null) {
                if (abstractC1700 != null) {
                    abstractC1700.m6954(typefaceM5242, handler);
                }
                return typefaceM5242;
            }
            typefaceMo5232 = p021.C1004.m4926(context, c1712.m6991(), i2, !z ? abstractC1700 != null : c1712.m6993() != 0, z ? c1712.m6994() : -1, p079.C1696.AbstractC1700.m6953(handler), new p029.C1100.C1101(abstractC1700));
        } else {
            typefaceMo5232 = f4814.mo5232(context, (p079.C1708.C1709) interfaceC1711, resources, i2);
            if (abstractC1700 != null) {
                if (typefaceMo5232 != null) {
                    abstractC1700.m6954(typefaceMo5232, handler);
                } else {
                    abstractC1700.m6955(-3, handler);
                }
            }
        }
        if (typefaceMo5232 != null) {
            f4813.m9417(m5244(resources, i, i2), typefaceMo5232);
        }
        return typefaceMo5232;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.graphics.Typeface m5240(android.content.res.Resources resources, int i, int i2) {
        return f4813.m9413(m5244(resources, i, i2));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.graphics.Typeface m5241(android.content.Context context, android.graphics.Typeface typeface, int i) {
        if (context != null) {
            return android.graphics.Typeface.create(typeface, i);
        }
        throw new java.lang.IllegalArgumentException("Context cannot be null");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static android.graphics.Typeface m5242(java.lang.String str) {
        if (str != null && !str.isEmpty()) {
            android.graphics.Typeface typefaceCreate = android.graphics.Typeface.create(str, 0);
            android.graphics.Typeface typefaceCreate2 = android.graphics.Typeface.create(android.graphics.Typeface.DEFAULT, 0);
            if (typefaceCreate != null && !typefaceCreate.equals(typefaceCreate2)) {
                return typefaceCreate;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.Typeface m5243(android.content.Context context, android.content.res.Resources resources, int i, java.lang.String str, int i2) {
        android.graphics.Typeface typefaceMo5233 = f4814.mo5233(context, resources, i, str, i2);
        if (typefaceMo5233 != null) {
            f4813.m9417(m5244(resources, i, i2), typefaceMo5233);
        }
        return typefaceMo5233;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.String m5244(android.content.res.Resources resources, int i, int i2) {
        return resources.getResourcePackageName(i) + "-" + i + "-" + i2;
    }
}
