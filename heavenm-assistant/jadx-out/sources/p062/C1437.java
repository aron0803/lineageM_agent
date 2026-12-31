package p062;

/* JADX INFO: renamed from: ᱽ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1437 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.List<p062.C1437.C1438> f6560 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᱽ.ܓ$Ⲩ, reason: contains not printable characters */
    public static class C1438 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @p106.InterfaceC2210("WorldNo")
        private int f6561;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @p106.InterfaceC2210("Name")
        private java.lang.String f6562;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @p106.InterfaceC2210("ID")
        private int f6563;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @p106.InterfaceC2210("NameSuffix")
        private java.lang.String f6564;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m6366() {
            return this.f6561;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m6367() {
            return this.f6564;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p062.C1437.C1438 m6363(java.lang.String str) {
        for (p062.C1437.C1438 c1438 : f6560) {
            if (str.equals(c1438.m6367())) {
                return c1438;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m6364(android.content.Context context, java.util.List<p062.C1437.C1438> list) {
        android.content.res.AssetManager assets = context.getAssets();
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.io.InputStream inputStreamOpen = assets.open(p067.C1497.m6528("Vgj55f1EbBSNbOafciyx\n", "BW2Lk5g2InXgCcj1AUPfMYwMK+BgjdHK4ZNaBknpHQo=\n"));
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
                list.addAll(java.util.Arrays.asList((p062.C1437.C1438[]) p086.C1742.m7105(sb.toString(), p062.C1437.C1438[].class)));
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
    public static p062.C1437.C1438 m6365(int i) {
        for (p062.C1437.C1438 c1438 : f6560) {
            if (c1438.m6366() == i) {
                return c1438;
            }
        }
        return null;
    }
}
