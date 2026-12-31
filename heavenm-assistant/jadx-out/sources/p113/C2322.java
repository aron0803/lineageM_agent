package p113;

/* JADX INFO: renamed from: 㬸.ϖ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2322 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.Object f10793 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.Object f10792 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.os.Bundle m8469(p113.C2340 c2340) {
        new android.os.Bundle();
        throw null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.os.Bundle[] m8470(p113.C2340[] c2340Arr) {
        if (c2340Arr == null) {
            return null;
        }
        android.os.Bundle[] bundleArr = new android.os.Bundle[c2340Arr.length];
        for (int i = 0; i < c2340Arr.length; i++) {
            p113.C2340 c2340 = c2340Arr[i];
            bundleArr[i] = m8469(null);
        }
        return bundleArr;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.os.Bundle m8471(p113.C2353 c2353) {
        android.os.Bundle bundle = new android.os.Bundle();
        androidx.core.graphics.drawable.IconCompat iconCompatM8544 = c2353.m8544();
        bundle.putInt("icon", iconCompatM8544 != null ? iconCompatM8544.m779() : 0);
        bundle.putCharSequence("title", c2353.m8537());
        bundle.putParcelable("actionIntent", c2353.m8542());
        android.os.Bundle bundle2 = c2353.m8540() != null ? new android.os.Bundle(c2353.m8540()) : new android.os.Bundle();
        bundle2.putBoolean("android.support.allowGeneratedReplies", c2353.m8539());
        bundle.putBundle("extras", bundle2);
        bundle.putParcelableArray("remoteInputs", m8470(c2353.m8545()));
        bundle.putBoolean("showsUserInterface", c2353.m8543());
        bundle.putInt("semanticAction", c2353.m8541());
        return bundle;
    }
}
