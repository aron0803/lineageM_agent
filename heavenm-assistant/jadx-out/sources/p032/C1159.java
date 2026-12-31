package p032;

/* JADX INFO: renamed from: ᑥ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1159 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final byte[] f5031 = new byte[0];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final char f5029 = java.io.File.separatorChar;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.lang.String f5030 = java.lang.System.lineSeparator();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final byte[] f5032 = new byte[8192];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m5485(java.io.InputStream inputStream, java.io.Writer writer, java.nio.charset.Charset charset) {
        m5488(new java.io.InputStreamReader(inputStream, p032.C1160.m5492(charset)), writer);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static long m5486(java.io.Reader reader, java.io.Writer writer) {
        return m5490(reader, writer, new char[8192]);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m5487(java.io.InputStream inputStream, java.nio.charset.Charset charset) {
        p084.C1736 c1736 = new p084.C1736();
        try {
            m5485(inputStream, c1736, charset);
            java.lang.String string = c1736.toString();
            c1736.close();
            return string;
        } catch (java.lang.Throwable th) {
            try {
                throw th;
            } catch (java.lang.Throwable th2) {
                try {
                    c1736.close();
                } catch (java.lang.Throwable th3) {
                    th.addSuppressed(th3);
                }
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m5488(java.io.Reader reader, java.io.Writer writer) {
        long jM5486 = m5486(reader, writer);
        if (jM5486 > 2147483647L) {
            return -1;
        }
        return (int) jM5486;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m5489(java.lang.String str, java.io.OutputStream outputStream, java.nio.charset.Charset charset) throws java.io.IOException {
        if (str != null) {
            outputStream.write(str.getBytes(p032.C1160.m5492(charset)));
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static long m5490(java.io.Reader reader, java.io.Writer writer, char[] cArr) throws java.io.IOException {
        long j = 0;
        while (true) {
            int i = reader.read(cArr);
            if (-1 == i) {
                return j;
            }
            writer.write(cArr, 0, i);
            j += (long) i;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static byte[] m5491(java.io.InputStream inputStream, int i) throws java.io.IOException {
        if (i < 0) {
            throw new java.lang.IllegalArgumentException("Size must be equal or greater than zero: " + i);
        }
        if (i == 0) {
            return f5031;
        }
        byte[] bArr = new byte[i];
        int i2 = 0;
        while (i2 < i) {
            int i3 = inputStream.read(bArr, i2, i - i2);
            if (i3 == -1) {
                break;
            }
            i2 += i3;
        }
        if (i2 == i) {
            return bArr;
        }
        throw new java.io.IOException("Unexpected read size. current: " + i2 + ", expected: " + i);
    }
}
