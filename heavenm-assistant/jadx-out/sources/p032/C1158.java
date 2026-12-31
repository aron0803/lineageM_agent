package p032;

/* JADX INFO: renamed from: ᑥ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1158 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final java.math.BigInteger f5020;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final java.io.File[] f5021;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.math.BigInteger f5022;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.math.BigInteger f5023;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.math.BigInteger f5024;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.math.BigInteger f5025;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.math.BigInteger f5026;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.math.BigInteger f5027;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.math.BigInteger f5028;

    static {
        java.math.BigInteger bigIntegerValueOf = java.math.BigInteger.valueOf(1024L);
        f5025 = bigIntegerValueOf;
        java.math.BigInteger bigIntegerMultiply = bigIntegerValueOf.multiply(bigIntegerValueOf);
        f5022 = bigIntegerMultiply;
        java.math.BigInteger bigIntegerMultiply2 = bigIntegerValueOf.multiply(bigIntegerMultiply);
        f5023 = bigIntegerMultiply2;
        java.math.BigInteger bigIntegerMultiply3 = bigIntegerValueOf.multiply(bigIntegerMultiply2);
        f5027 = bigIntegerMultiply3;
        java.math.BigInteger bigIntegerMultiply4 = bigIntegerValueOf.multiply(bigIntegerMultiply3);
        f5028 = bigIntegerMultiply4;
        f5024 = bigIntegerValueOf.multiply(bigIntegerMultiply4);
        java.math.BigInteger bigIntegerMultiply5 = java.math.BigInteger.valueOf(1024L).multiply(java.math.BigInteger.valueOf(1152921504606846976L));
        f5026 = bigIntegerMultiply5;
        f5020 = bigIntegerValueOf.multiply(bigIntegerMultiply5);
        f5021 = new java.io.File[0];
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.io.FileOutputStream m5478(java.io.File file, boolean z) throws java.io.IOException {
        if (!file.exists()) {
            java.io.File parentFile = file.getParentFile();
            if (parentFile != null && !parentFile.mkdirs() && !parentFile.isDirectory()) {
                throw new java.io.IOException("Directory '" + parentFile + "' could not be created");
            }
        } else {
            if (file.isDirectory()) {
                throw new java.io.IOException("File '" + file + "' exists but is a directory");
            }
            if (!file.canWrite()) {
                throw new java.io.IOException("File '" + file + "' cannot be written to");
            }
        }
        return new java.io.FileOutputStream(file, z);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m5479(java.io.File file, java.lang.String str) {
        return m5483(file, p032.C1160.m5493(str));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m5480(java.io.File file, java.lang.String str, java.lang.String str2, boolean z) throws java.io.IOException {
        m5482(file, str, p032.C1160.m5493(str2), z);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.io.FileInputStream m5481(java.io.File file) throws java.io.IOException {
        if (!file.exists()) {
            throw new java.io.FileNotFoundException("File '" + file + "' does not exist");
        }
        if (file.isDirectory()) {
            throw new java.io.IOException("File '" + file + "' exists but is a directory");
        }
        if (file.canRead()) {
            return new java.io.FileInputStream(file);
        }
        throw new java.io.IOException("File '" + file + "' cannot be read");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m5482(java.io.File file, java.lang.String str, java.nio.charset.Charset charset, boolean z) throws java.io.IOException {
        java.io.FileOutputStream fileOutputStreamM5478 = m5478(file, z);
        try {
            p032.C1159.m5489(str, fileOutputStreamM5478, charset);
            if (fileOutputStreamM5478 != null) {
                fileOutputStreamM5478.close();
            }
        } catch (java.lang.Throwable th) {
            try {
                throw th;
            } catch (java.lang.Throwable th2) {
                if (fileOutputStreamM5478 != null) {
                    try {
                        fileOutputStreamM5478.close();
                    } catch (java.lang.Throwable th3) {
                        th.addSuppressed(th3);
                    }
                }
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m5483(java.io.File file, java.nio.charset.Charset charset) throws java.io.IOException {
        java.io.FileInputStream fileInputStreamM5481 = m5481(file);
        try {
            java.lang.String strM5487 = p032.C1159.m5487(fileInputStreamM5481, p032.C1160.m5492(charset));
            if (fileInputStreamM5481 != null) {
                fileInputStreamM5481.close();
            }
            return strM5487;
        } catch (java.lang.Throwable th) {
            try {
                throw th;
            } catch (java.lang.Throwable th2) {
                if (fileInputStreamM5481 != null) {
                    try {
                        fileInputStreamM5481.close();
                    } catch (java.lang.Throwable th3) {
                        th.addSuppressed(th3);
                    }
                }
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m5484(java.io.File file, java.lang.String str, java.lang.String str2) throws java.io.IOException {
        m5480(file, str, str2, false);
    }
}
