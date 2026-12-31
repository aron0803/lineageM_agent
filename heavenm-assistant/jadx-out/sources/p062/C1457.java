package p062;

/* JADX INFO: renamed from: ᱽ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1457 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.List<p062.C1457.C1458> f7262 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᱽ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1458 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @p106.InterfaceC2210("Name")
        private java.lang.String f7263;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @p106.InterfaceC2210("ID")
        private int f7264;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String m6437() {
            return this.f7263;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m6438() {
            return this.f7264;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6435(android.content.Context context, java.util.List<p062.C1457.C1458> list) {
        android.content.res.AssetManager assets = context.getAssets();
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.io.InputStream inputStreamOpen = assets.open(p067.C1497.m6528("NA8M3J6h2HVDeoAcfBE7tQ==\n", "dX98ufLNuQEqFe4yFmJU27/Jgz9n01SMx2JH4hC99MY=\n"));
            try {
                java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(inputStreamOpen, java.nio.charset.StandardCharsets.UTF_8));
                while (true) {
                    java.lang.String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    } else {
                        sb.append(line);
                    }
                    e.printStackTrace();
                }
                bufferedReader.close();
                if (inputStreamOpen != null) {
                    inputStreamOpen.close();
                }
                list.addAll(java.util.Arrays.asList((p062.C1457.C1458[]) p086.C1742.m7105(sb.toString(), p062.C1457.C1458[].class)));
            } catch (java.lang.Throwable th) {
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (java.lang.Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p062.C1457.C1458 m6436(int i) {
        for (p062.C1457.C1458 c1458 : f7262) {
            if (c1458.m6438() == i) {
                return c1458;
            }
        }
        return null;
    }
}
