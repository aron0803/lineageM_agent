package p032;

/* JADX INFO: renamed from: ᑥ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1160 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.nio.charset.Charset f5033;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.nio.charset.Charset f5034;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.nio.charset.Charset f5035;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.SortedMap<java.lang.String, java.nio.charset.Charset> f5036;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.nio.charset.Charset f5037;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.nio.charset.Charset f5038;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final java.nio.charset.Charset f5039;

    static {
        java.util.TreeMap treeMap = new java.util.TreeMap(java.lang.String.CASE_INSENSITIVE_ORDER);
        java.nio.charset.Charset charset = java.nio.charset.StandardCharsets.ISO_8859_1;
        treeMap.put(charset.name(), charset);
        java.nio.charset.Charset charset2 = java.nio.charset.StandardCharsets.US_ASCII;
        treeMap.put(charset2.name(), charset2);
        java.nio.charset.Charset charset3 = java.nio.charset.StandardCharsets.UTF_16;
        treeMap.put(charset3.name(), charset3);
        java.nio.charset.Charset charset4 = java.nio.charset.StandardCharsets.UTF_16BE;
        treeMap.put(charset4.name(), charset4);
        java.nio.charset.Charset charset5 = java.nio.charset.StandardCharsets.UTF_16LE;
        treeMap.put(charset5.name(), charset5);
        java.nio.charset.Charset charset6 = java.nio.charset.StandardCharsets.UTF_8;
        treeMap.put(charset6.name(), charset6);
        f5036 = java.util.Collections.unmodifiableSortedMap(treeMap);
        f5033 = charset;
        f5034 = charset2;
        f5038 = charset3;
        f5039 = charset4;
        f5035 = charset5;
        f5037 = charset6;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.nio.charset.Charset m5492(java.nio.charset.Charset charset) {
        return charset == null ? java.nio.charset.Charset.defaultCharset() : charset;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.nio.charset.Charset m5493(java.lang.String str) {
        return str == null ? java.nio.charset.Charset.defaultCharset() : java.nio.charset.Charset.forName(str);
    }
}
