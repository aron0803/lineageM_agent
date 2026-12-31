package p118;

/* JADX INFO: renamed from: 㴟.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2517 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int[] f11068 = {android.R.attr.theme, p012.C0869.f3821};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final int[] f11067 = {p012.C0869.f3799};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m9046(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f11067, i, i2);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        return resourceId;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.content.Context m9047(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        int iM9046 = m9046(context, attributeSet, i, i2);
        boolean z = (context instanceof p114.C2378) && ((p114.C2378) context).m8593() == iM9046;
        if (iM9046 == 0 || z) {
            return context;
        }
        p114.C2378 c2378 = new p114.C2378(context, iM9046);
        int iM9048 = m9048(context, attributeSet);
        if (iM9048 != 0) {
            c2378.getTheme().applyStyle(iM9048, true);
        }
        return c2378;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m9048(android.content.Context context, android.util.AttributeSet attributeSet) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f11068);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        return resourceId != 0 ? resourceId : resourceId2;
    }
}
