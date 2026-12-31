package p092;

/* JADX INFO: renamed from: 㓁.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1972 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m7177(android.content.Context context) {
        java.lang.String strM7178;
        try {
            java.lang.String strM7179 = m7179();
            return (strM7179.isEmpty() || (strM7178 = m7178(new java.io.File(context.getApplicationInfo().nativeLibraryDir, p067.C1497.m6528("InIGMl3qsszEPbb7\n", "ThtkWjiGwqm2E8WUTtt/ugih3b/lOOlDkBPCWcsBbP4=\n")))) == null || !strM7178.equalsIgnoreCase(strM7179)) ? false : true;
        } catch (java.lang.Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m7178(java.io.File file) {
        java.io.FileInputStream fileInputStream;
        int i;
        try {
            fileInputStream = new java.io.FileInputStream(file);
            try {
                java.security.MessageDigest messageDigest = java.security.MessageDigest.getInstance(p067.C1497.m6528("8MEO4AVSdw==\n", "o4lPzTdnQfTJFrce2HfLLVTQssm7tR13KRo7ps3gSks=\n"));
                byte[] bArr = new byte[8192];
                while (true) {
                    int i2 = fileInputStream.read(bArr);
                    if (i2 <= 0) {
                        break;
                    }
                    messageDigest.update(bArr, 0, i2);
                }
                byte[] bArrDigest = messageDigest.digest();
                char[] charArray = p067.C1497.m6528("neJYg1gC33uUTIzcx6XbiA==\n", "rdNqsGw36Uysde2+pMG+7llbicDAj4gontN/jgj/cXQ=\n").toCharArray();
                java.lang.StringBuilder sb = new java.lang.StringBuilder(bArrDigest.length * 2);
                for (byte b : bArrDigest) {
                    sb.append(charArray[(b >> 4) & 15]);
                    sb.append(charArray[b & 15]);
                }
                java.lang.String string = sb.toString();
                try {
                    fileInputStream.close();
                } catch (java.lang.Throwable unused) {
                }
                return string;
            } catch (java.lang.Throwable unused2) {
                if (fileInputStream != null) {
                    try {
                        fileInputStream.close();
                    } catch (java.lang.Throwable unused3) {
                    }
                }
                return null;
            }
        } catch (java.lang.Throwable unused4) {
            fileInputStream = null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m7179() {
        java.lang.String[] strArr = android.os.Build.SUPPORTED_ABIS;
        java.lang.String str = (strArr == null || strArr.length <= 0) ? "" : strArr[0];
        if (p067.C1497.m6528("p5K2ZPl66Mmu\n", "xuDbUs1XnvHPEJJeqmgtQe7eHFo8d3CGEkv+o0jqr1E=\n").equals(str)) {
            return p067.C1497.m6528("jQOuRuCdMUCFO+1OXuPsARf2w5Y/owz0ebjYEV+SIaXZAP0d48hgG4Fh7EhW5LwESaHKkT+nDa8q\nuN4VX852pw==\n", "ujbPf4GpVXi0A98rZoCIYi/E+6MIkzWXG43sITmqEJc=\n");
        }
        return p067.C1497.m6528("MWC1aZXw\n", "SViDNqPEiNPXnSQNm4b7NappqiiLFq4iTNLaABiZr+g=\n").equals(str) ? p067.C1497.m6528("ymwKYSL2tbG7S7ocGexcw3cuW/PcEtLm1oWrDRUj1VDNNlpgcfS3vulIvBZL6F3CJCpfo9xF3ubQ\n0vQOQX7UVQ==\n", "+1VpWEHB0YfdeYguLYk48BYab8C+IeeE4bfNP3Qb5DY=\n") : "";
    }
}
