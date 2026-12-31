package p123;

/* JADX INFO: renamed from: 㷘.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2534 extends p123.AbstractC2536<java.lang.String[], java.util.Map<java.lang.String, java.lang.Boolean>> {
    @Override // p123.AbstractC2536
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.util.Map<java.lang.String, java.lang.Boolean> mo1307(int i, android.content.Intent intent) {
        if (i != -1) {
            return java.util.Collections.EMPTY_MAP;
        }
        if (intent == null) {
            return java.util.Collections.EMPTY_MAP;
        }
        java.lang.String[] stringArrayExtra = intent.getStringArrayExtra("androidx.activity.result.contract.extra.PERMISSIONS");
        int[] intArrayExtra = intent.getIntArrayExtra("androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS");
        if (intArrayExtra == null || stringArrayExtra == null) {
            return java.util.Collections.EMPTY_MAP;
        }
        java.util.HashMap map = new java.util.HashMap();
        int length = stringArrayExtra.length;
        for (int i2 = 0; i2 < length; i2++) {
            map.put(stringArrayExtra[i2], java.lang.Boolean.valueOf(intArrayExtra[i2] == 0));
        }
        return map;
    }
}
