package p062;

/* JADX INFO: renamed from: ᱽ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1447 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.List<p062.C1447.C1448> f6844 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᱽ.ᠰ$Ⲩ, reason: contains not printable characters */
    public static class C1448 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @p106.InterfaceC2210("ID")
        private int f6845;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @p106.InterfaceC2210("Amount")
        private int f6846;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @p106.InterfaceC2210("Name")
        private java.lang.String f6847;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m6391() {
            return this.f6845;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m6392() {
            return this.f6847;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6389(android.content.Context context, java.util.List<p062.C1447.C1448> list) {
        android.content.res.AssetManager assets = context.getAssets();
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.io.InputStream inputStreamOpen = assets.open(p067.C1497.m6528("nv3XSxZmoyKpXms=\n", "zJigKmQCjUjaMQUTIWDJz154fu6pLx5J8nBWU+n8+SE=\n"));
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
                list.addAll(java.util.Arrays.asList((p062.C1447.C1448[]) p086.C1742.m7105(sb.toString(), p062.C1447.C1448[].class)));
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
    public static p062.C1447.C1448 m6390(int i) {
        for (p062.C1447.C1448 c1448 : f6844) {
            if (c1448.m6391() == i) {
                return c1448;
            }
        }
        return null;
    }
}
