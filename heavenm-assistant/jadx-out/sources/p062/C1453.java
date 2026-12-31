package p062;

/* JADX INFO: renamed from: ᱽ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1453 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.List<p062.C1453.C1454> f7249 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.util.List<p062.C1453.C1454> f7246 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.util.List<p062.C1453.C1454> f7247 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final int[] f7250 = {52982, 53212, 53222, 53232, 53242, 53252, 53412, 54382, 58101, 61211, 64407, 64417, 64427, 64437, 64447, 64457, 64467, 64477, 64487, 64497, 66244, 69851, 78573, 79412};

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int[] f7251 = {65788, 72911, 72932, 72952, 84461};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final int[] f7248 = {90624, 90634, 90644, 90654, 90664};

    /* JADX INFO: renamed from: ᱽ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C1454 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @p106.InterfaceC2210("BuffClassID")
        private int f7252;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @p106.InterfaceC2210("GradeID")
        private int f7253;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @p106.InterfaceC2210("ID")
        private int f7254;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @p106.InterfaceC2210("BuffCardDeckID")
        private int f7255;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        @p106.InterfaceC2210("Name")
        private java.lang.String f7256;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m6427() {
            return this.f7254;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m6428() {
            return this.f7252;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean m6429() {
            return this.f7255 == 98;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m6430() {
            return this.f7255;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean m6431() {
            return this.f7255 == 2;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m6432() {
            return this.f7253;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public java.lang.String m6433() {
            return this.f7256;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p062.C1453.C1454 m6421(int i) {
        for (p062.C1453.C1454 c1454 : f7247) {
            if (i == c1454.m6427()) {
                return c1454;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p062.C1453.C1454 m6422(java.lang.String str) {
        for (p062.C1453.C1454 c1454 : f7247) {
            if (str.equals(c1454.m6433())) {
                return c1454;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m6423(android.content.Context context, int i, java.util.List<p062.C1453.C1454> list) {
        android.content.res.AssetManager assets = context.getAssets();
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.io.InputStream inputStreamOpen = assets.open(p067.C1497.m6528("s9AnOFQMnMVZfiLDhw==\n", "8aVBXhdt7qF3FFGs6R2X31kOWkOcXhigTScE8qjz9Zc=\n"));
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
                for (p062.C1453.C1454 c1454 : (p062.C1453.C1454[]) p086.C1742.m7105(sb.toString(), p062.C1453.C1454[].class)) {
                    if (c1454.m6430() == i && c1454.m6432() >= 3) {
                        list.add(c1454);
                    }
                }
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
    public static p062.C1453.C1454 m6424(int i) {
        for (p062.C1453.C1454 c1454 : f7249) {
            if (i == c1454.m6427()) {
                return c1454;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p062.C1453.C1454 m6425(int i) {
        for (p062.C1453.C1454 c1454 : f7246) {
            if (i == c1454.m6427()) {
                return c1454;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p062.C1453.C1454 m6426(java.lang.String str) {
        for (p062.C1453.C1454 c1454 : f7246) {
            if (str.equals(c1454.m6433())) {
                return c1454;
            }
        }
        return null;
    }
}
