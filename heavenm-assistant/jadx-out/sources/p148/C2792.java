package p148;

/* JADX INFO: renamed from: 䌁.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2792 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.graphics.PorterDuffColorFilter m9903(android.graphics.drawable.Drawable drawable, android.content.res.ColorStateList colorStateList, android.graphics.PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new android.graphics.PorterDuffColorFilter(colorStateList.getColorForState(drawable.getState(), 0), mode);
    }
}
