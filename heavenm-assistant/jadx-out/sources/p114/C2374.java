package p114;

/* JADX INFO: renamed from: 㭈.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2374 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.content.Context f10905;

    public C2374(android.content.Context context) {
        this.f10905 = context;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p114.C2374 m8572(android.content.Context context) {
        return new p114.C2374(context);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m8573() {
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m8574() {
        return this.f10905.getResources().getDisplayMetrics().widthPixels / 2;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m8575() {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = this.f10905.obtainStyledAttributes(null, p078.C1691.f8707, p078.C1688.f8527, 0);
        int layoutDimension = typedArrayObtainStyledAttributes.getLayoutDimension(p078.C1691.f8811, 0);
        android.content.res.Resources resources = this.f10905.getResources();
        if (!m8577()) {
            layoutDimension = java.lang.Math.min(layoutDimension, resources.getDimensionPixelSize(p078.C1690.f8577));
        }
        typedArrayObtainStyledAttributes.recycle();
        return layoutDimension;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m8576() {
        return this.f10905.getApplicationInfo().targetSdkVersion < 14;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m8577() {
        return this.f10905.getResources().getBoolean(p078.C1685.f8459);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m8578() {
        android.content.res.Configuration configuration = this.f10905.getResources().getConfiguration();
        int i = configuration.screenWidthDp;
        int i2 = configuration.screenHeightDp;
        if (configuration.smallestScreenWidthDp > 600 || i > 600) {
            return 5;
        }
        if (i > 960 && i2 > 720) {
            return 5;
        }
        if (i > 720 && i2 > 960) {
            return 5;
        }
        if (i >= 500) {
            return 4;
        }
        if (i > 640 && i2 > 480) {
            return 4;
        }
        if (i <= 480 || i2 <= 640) {
            return i >= 360 ? 3 : 2;
        }
        return 4;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m8579() {
        return this.f10905.getResources().getDimensionPixelSize(p078.C1690.f8574);
    }
}
