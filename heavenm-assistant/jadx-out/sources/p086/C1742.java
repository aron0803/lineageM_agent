package p086;

/* JADX INFO: renamed from: ⷞ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1742 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p105.C2181 f8999;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p105.C2181 m7103() {
        if (f8999 == null) {
            f8999 = new p105.C2181();
        }
        return f8999;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m7104(java.lang.String str) {
        try {
            try {
                new org.json.JSONObject(str);
                return true;
            } catch (org.json.JSONException unused) {
                new org.json.JSONArray(str);
                return true;
            }
        } catch (org.json.JSONException unused2) {
            return false;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static <T> T m7105(java.lang.String str, java.lang.reflect.Type type) {
        if (m7104(str)) {
            try {
                return (T) m7103().m7907(str, type);
            } catch (java.lang.IllegalStateException | p105.C2194 e) {
                e.printStackTrace();
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m7106(java.lang.Object obj) {
        return m7103().m7905(obj);
    }
}
