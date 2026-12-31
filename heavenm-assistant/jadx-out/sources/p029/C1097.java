package p029;

/* JADX INFO: renamed from: ᐂ.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1097 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @android.annotation.SuppressLint({"BanConcurrentHashMap"})
    public java.util.concurrent.ConcurrentHashMap<java.lang.Long, p079.C1708.C1709> f4811 = new java.util.concurrent.ConcurrentHashMap<>();

    /* JADX INFO: renamed from: ᐂ.ᔫ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC1098<T> {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        boolean mo5234(T t);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        int mo5235(T t);
    }

    /* JADX INFO: renamed from: ᐂ.ᔫ$Ⲩ, reason: contains not printable characters */
    public class C1099 implements p029.C1097.InterfaceC1098<p021.C1004.C1005> {
        public C1099() {
        }

        @Override // p029.C1097.InterfaceC1098
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int mo5235(p021.C1004.C1005 c1005) {
            return c1005.m4933();
        }

        @Override // p029.C1097.InterfaceC1098
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo5234(p021.C1004.C1005 c1005) {
            return c1005.m4931();
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static <T> T m5228(T[] tArr, int i, p029.C1097.InterfaceC1098<T> interfaceC1098) {
        int i2 = (i & 1) == 0 ? 400 : 700;
        boolean z = (i & 2) != 0;
        T t = null;
        int i3 = Integer.MAX_VALUE;
        for (T t2 : tArr) {
            int iAbs = (java.lang.Math.abs(interfaceC1098.mo5235(t2) - i2) * 2) + (interfaceC1098.mo5234(t2) == z ? 0 : 1);
            if (t == null || i3 > iAbs) {
                t = t2;
                i3 = iAbs;
            }
        }
        return t;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.graphics.Typeface mo5229(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr, int i) {
        throw null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.graphics.Typeface m5230(android.content.Context context, java.io.InputStream inputStream) {
        java.io.File fileM5227 = p029.C1096.m5227(context);
        if (fileM5227 == null) {
            return null;
        }
        try {
            if (p029.C1096.m5226(fileM5227, inputStream)) {
                return android.graphics.Typeface.createFromFile(fileM5227.getPath());
            }
            return null;
        } catch (java.lang.RuntimeException unused) {
            return null;
        } finally {
            fileM5227.delete();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p021.C1004.C1005 mo5231(p021.C1004.C1005[] c1005Arr, int i) {
        return (p021.C1004.C1005) m5228(c1005Arr, i, new p029.C1097.C1099());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.graphics.Typeface mo5232(android.content.Context context, p079.C1708.C1709 c1709, android.content.res.Resources resources, int i) {
        throw null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.graphics.Typeface mo5233(android.content.Context context, android.content.res.Resources resources, int i, java.lang.String str, int i2) {
        java.io.File fileM5227 = p029.C1096.m5227(context);
        if (fileM5227 == null) {
            return null;
        }
        try {
            if (p029.C1096.m5222(fileM5227, resources, i)) {
                return android.graphics.Typeface.createFromFile(fileM5227.getPath());
            }
            return null;
        } catch (java.lang.RuntimeException unused) {
            return null;
        } finally {
            fileM5227.delete();
        }
    }
}
