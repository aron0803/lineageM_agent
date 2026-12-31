package p062;

/* JADX INFO: renamed from: ᱽ.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1442 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.List<p062.C1442.C1443> f6614 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᱽ.ᔫ$Ⲩ, reason: contains not printable characters */
    public static class C1443 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @p106.InterfaceC2210("Type")
        private int f6615;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @p106.InterfaceC2210("TitleDesc")
        private java.lang.String f6616;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        @p106.InterfaceC2210("TeleportCount")
        private int f6617;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @p106.InterfaceC2210("ID")
        private int f6618;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        @p106.InterfaceC2210("IsLucky")
        private boolean f6619;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @p106.InterfaceC2210("ScenarioDesc")
        private java.lang.String f6620;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        @p106.InterfaceC2210("TeleportTerritoriesID")
        private int f6621;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String m6374() {
            return this.f6620;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m6375() {
            return this.f6617;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean m6376() {
            return this.f6619;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m6377() {
            return this.f6618;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean m6378() {
            java.lang.String[] strArr = {p067.C1497.m6528("dwxM3wTKSG76\n", "kbn7N7dArd1MvEgbjdYy5TmNx1T4meAqA2DGfqfmftY=\n"), p067.C1497.m6528("nkRFpRZrwGOcmt08\n", "ePHyTaXhJcEvf3+v2HmUmS4Nf159MkHmMwYtYsZ09wo=\n"), p067.C1497.m6528("B68lfzs4Xv6CM0iN\n", "7i6fmoSgukcJ1vs7uVnoJODovLv5G9A9lRqXEZ/rR7c=\n"), p067.C1497.m6528("eRnMgdKB1L485GUq\n", "naZtZG00MAe3AcS+IeAInwU2Op0DtgmXYs+l65uBbkg=\n"), p067.C1497.m6528("BeonhW3u6WPywHu2\n", "4GiVY+hMDdp5Jdoi3JC6oTIcL0H/R5gt2UKBSvn4YSE=\n"), p067.C1497.m6528("3CP8jPOAvsFHiuEA1ay2\n", "Obx/amUvW0zmbFWbMzoZiD20JynmoWyeVs9QXFHxIV0=\n"), p067.C1497.m6528("E0XB2FLXi5mKCR9/+uZr\n", "+u5ZPeZObDke7rbJHG/rOE/0X1NXxK4LJHrsVhsMnHo=\n"), ""};
            for (int i = 0; i < 8; i++) {
                if (this.f6620.contains(strArr[i])) {
                    return true;
                }
            }
            return false;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m6379() {
            return this.f6621;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean m6380() {
            return this.f6615 == 3;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6372(android.content.Context context, java.util.List<p062.C1442.C1443> list) {
        android.content.res.AssetManager assets = context.getAssets();
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.io.InputStream inputStreamOpen = assets.open(p067.C1497.m6528("7y+dkYwq/x2blNNzKsGlLQ==\n", "vUDo5eVEmkvy8aRdQLLKQ5Kp1zq1ub6c5bVA5yOzF6Q=\n"));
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
                list.addAll(java.util.Arrays.asList((p062.C1442.C1443[]) p086.C1742.m7105(sb.toString(), p062.C1442.C1443[].class)));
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
    public static p062.C1442.C1443 m6373(int i) {
        for (p062.C1442.C1443 c1443 : f6614) {
            if (c1443.m6377() == i) {
                return c1443;
            }
        }
        return null;
    }
}
