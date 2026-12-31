package p122;

/* JADX INFO: renamed from: 㶮.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2526 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9052(java.lang.String str) {
        return !str.equals("PROPFIND");
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m9053(java.lang.String str) {
        return str.equals("PROPFIND");
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9054(java.lang.String str) {
        return (str.equals("GET") || str.equals("HEAD")) ? false : true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m9055(java.lang.String str) {
        return str.equals("POST") || str.equals("PUT") || str.equals("PATCH") || str.equals("PROPPATCH") || str.equals("REPORT");
    }
}
