package p099;

/* JADX INFO: renamed from: 㚠.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2076 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p103.C2100 f9814;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m7468(java.lang.String str, java.lang.String str2, java.lang.String str3) {
        if (p099.C2074.m7465(str)) {
            return;
        }
        try {
            m7469().m7581(new p103.C2108.C2109().m7655(str).m7657(new p103.C2127.C2128().m7757(p067.C1497.m6528("jKphfPKPAQ==\n", "78UPCJfhdY0b7irW9WLKuqlLcJ7mAxA4CafDhhF01d0=\n"), p067.C1497.m6528("0FHX\n", "M9FHIWGMtvHmzzMsKaRu63MD1JZGd7BjKlJlozVO/aM=\n") + str2 + p067.C1497.m6528("8rpje4EO\n", "ETrylD2Ui4LXKLOHaF7Wy3mQyY4XDNRkLyMz4/EBleE=\n") + str3).m7756()).m7654()).mo7822();
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p103.C2100 m7469() {
        if (f9814 == null) {
            p103.C2100.C2101 c2101 = new p103.C2100.C2101();
            java.util.concurrent.TimeUnit timeUnit = java.util.concurrent.TimeUnit.SECONDS;
            f9814 = c2101.m7605(15L, timeUnit).m7609(15L, timeUnit).m7606(60L, timeUnit).m7608(false).m7607();
        }
        return f9814;
    }
}
