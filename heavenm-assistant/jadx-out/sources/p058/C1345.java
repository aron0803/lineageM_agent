package p058;

/* JADX INFO: renamed from: ᬉ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1345 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6174(android.content.Context context, p141.C2689 c2689, int i) {
        int iM9569;
        android.content.res.ColorStateList colorStateListM4339;
        return (!c2689.m9575(i) || (iM9569 = c2689.m9569(i, 0)) == 0 || (colorStateListM4339 = p002.C0824.m4339(context, iM9569)) == null) ? c2689.m9571(i) : colorStateListM4339;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m6175(android.content.Context context, android.content.res.TypedArray typedArray, int i, int i2) {
        android.util.TypedValue typedValue = new android.util.TypedValue();
        if (!typedArray.getValue(i, typedValue) || typedValue.type != 2) {
            return typedArray.getDimensionPixelSize(i, i2);
        }
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(new int[]{typedValue.data});
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, i2);
        typedArrayObtainStyledAttributes.recycle();
        return dimensionPixelSize;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p058.C1349 m6176(android.content.Context context, android.content.res.TypedArray typedArray, int i) {
        int resourceId;
        if (!typedArray.hasValue(i) || (resourceId = typedArray.getResourceId(i, 0)) == 0) {
            return null;
        }
        return new p058.C1349(context, resourceId);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6177(android.content.Context context, android.content.res.TypedArray typedArray, int i) {
        int resourceId;
        android.content.res.ColorStateList colorStateListM4339;
        return (!typedArray.hasValue(i) || (resourceId = typedArray.getResourceId(i, 0)) == 0 || (colorStateListM4339 = p002.C0824.m4339(context, resourceId)) == null) ? typedArray.getColorStateList(i) : colorStateListM4339;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.drawable.Drawable m6178(android.content.Context context, android.content.res.TypedArray typedArray, int i) {
        int resourceId;
        android.graphics.drawable.Drawable drawableM4338;
        return (!typedArray.hasValue(i) || (resourceId = typedArray.getResourceId(i, 0)) == 0 || (drawableM4338 = p002.C0824.m4338(context, resourceId)) == null) ? typedArray.getDrawable(i) : drawableM4338;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m6179(android.content.res.TypedArray typedArray, int i, int i2) {
        return typedArray.hasValue(i) ? i : i2;
    }
}
