package androidx.core.graphics.drawable;

/* JADX INFO: loaded from: classes.dex */
public class IconCompatParcelizer {
    public static androidx.core.graphics.drawable.IconCompat read(p039.AbstractC1197 abstractC1197) {
        androidx.core.graphics.drawable.IconCompat iconCompat = new androidx.core.graphics.drawable.IconCompat();
        iconCompat.f839 = abstractC1197.m5682(iconCompat.f839, 1);
        iconCompat.f837 = abstractC1197.m5702(iconCompat.f837, 2);
        iconCompat.f841 = abstractC1197.m5683(iconCompat.f841, 3);
        iconCompat.f843 = abstractC1197.m5682(iconCompat.f843, 4);
        iconCompat.f838 = abstractC1197.m5682(iconCompat.f838, 5);
        iconCompat.f840 = (android.content.res.ColorStateList) abstractC1197.m5683(iconCompat.f840, 6);
        iconCompat.f835 = abstractC1197.m5696(iconCompat.f835, 7);
        iconCompat.f842 = abstractC1197.m5696(iconCompat.f842, 8);
        iconCompat.m783();
        return iconCompat;
    }

    public static void write(androidx.core.graphics.drawable.IconCompat iconCompat, p039.AbstractC1197 abstractC1197) {
        abstractC1197.m5685(true, true);
        iconCompat.m781(abstractC1197.m5693());
        int i = iconCompat.f839;
        if (-1 != i) {
            abstractC1197.m5698(i, 1);
        }
        byte[] bArr = iconCompat.f837;
        if (bArr != null) {
            abstractC1197.m5700(bArr, 2);
        }
        android.os.Parcelable parcelable = iconCompat.f841;
        if (parcelable != null) {
            abstractC1197.m5687(parcelable, 3);
        }
        int i2 = iconCompat.f843;
        if (i2 != 0) {
            abstractC1197.m5698(i2, 4);
        }
        int i3 = iconCompat.f838;
        if (i3 != 0) {
            abstractC1197.m5698(i3, 5);
        }
        android.content.res.ColorStateList colorStateList = iconCompat.f840;
        if (colorStateList != null) {
            abstractC1197.m5687(colorStateList, 6);
        }
        java.lang.String str = iconCompat.f835;
        if (str != null) {
            abstractC1197.m5689(str, 7);
        }
        java.lang.String str2 = iconCompat.f842;
        if (str2 != null) {
            abstractC1197.m5689(str2, 8);
        }
    }
}
