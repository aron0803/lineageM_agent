package p099;

/* JADX INFO: renamed from: 㚠.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2064 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static byte[] m7444(java.lang.String str) throws java.io.IOException {
        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream(str.length());
        java.util.zip.GZIPOutputStream gZIPOutputStream = new java.util.zip.GZIPOutputStream(byteArrayOutputStream);
        gZIPOutputStream.write(str.getBytes());
        gZIPOutputStream.close();
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        byteArrayOutputStream.close();
        return byteArray;
    }
}
