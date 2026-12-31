package p073;

/* JADX INFO: renamed from: ℬ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1601 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final boolean f8278 = true;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final int[] f8275 = {android.R.attr.state_pressed};

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final int[] f8276 = {android.R.attr.state_hovered, android.R.attr.state_focused};

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final int[] f8281 = {android.R.attr.state_focused};

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int[] f8284 = {android.R.attr.state_hovered};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final int[] f8277 = {android.R.attr.state_selected, android.R.attr.state_pressed};

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final int[] f8279 = {android.R.attr.state_selected, android.R.attr.state_hovered, android.R.attr.state_focused};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final int[] f8273 = {android.R.attr.state_selected, android.R.attr.state_focused};

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final int[] f8274 = {android.R.attr.state_selected, android.R.attr.state_hovered};

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final int[] f8283 = {android.R.attr.state_selected};

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final int[] f8280 = {android.R.attr.state_enabled, android.R.attr.state_pressed};

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final java.lang.String f8282 = p073.C1601.class.getSimpleName();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m6780(int[] iArr) {
        boolean z = false;
        boolean z2 = false;
        for (int i : iArr) {
            if (i == 16842910) {
                z = true;
            } else if (i == 16842908 || i == 16842919 || i == 16843623) {
                z2 = true;
            }
        }
        return z && z2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6781(android.content.res.ColorStateList colorStateList) {
        if (colorStateList == null) {
            return android.content.res.ColorStateList.valueOf(0);
        }
        if (android.os.Build.VERSION.SDK_INT <= 27 && android.graphics.Color.alpha(colorStateList.getDefaultColor()) == 0) {
            android.graphics.Color.alpha(colorStateList.getColorForState(f8280, 0));
        }
        return colorStateList;
    }
}
