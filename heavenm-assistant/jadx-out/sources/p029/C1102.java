package p029;

/* JADX INFO: renamed from: ᐂ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1102 extends p029.C1097 {
    @Override // p029.C1097
    /* JADX INFO: renamed from: ᡋ */
    public android.graphics.Typeface mo5229(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr, int i) {
        android.content.ContentResolver contentResolver = context.getContentResolver();
        try {
            android.graphics.fonts.FontFamily.Builder builder = null;
            for (p021.C1004.C1005 c1005 : c1005Arr) {
                try {
                    android.os.ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = contentResolver.openFileDescriptor(c1005.m4932(), "r", cancellationSignal);
                    if (parcelFileDescriptorOpenFileDescriptor == null) {
                        if (parcelFileDescriptorOpenFileDescriptor != null) {
                        }
                    } else {
                        try {
                            android.graphics.fonts.Font fontBuild = new android.graphics.fonts.Font.Builder(parcelFileDescriptorOpenFileDescriptor).setWeight(c1005.m4933()).setSlant(c1005.m4931() ? 1 : 0).setTtcIndex(c1005.m4930()).build();
                            if (builder == null) {
                                builder = new android.graphics.fonts.FontFamily.Builder(fontBuild);
                            } else {
                                builder.addFont(fontBuild);
                            }
                        } catch (java.lang.Throwable th) {
                            try {
                                parcelFileDescriptorOpenFileDescriptor.close();
                            } catch (java.lang.Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                    parcelFileDescriptorOpenFileDescriptor.close();
                } catch (java.io.IOException unused) {
                }
            }
            if (builder == null) {
                return null;
            }
            return new android.graphics.Typeface.CustomFallbackBuilder(builder.build()).setStyle(new android.graphics.fonts.FontStyle((i & 1) != 0 ? 700 : 400, (i & 2) != 0 ? 1 : 0)).build();
        } catch (java.lang.Exception unused2) {
            return null;
        }
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: ⱍ */
    public p021.C1004.C1005 mo5231(p021.C1004.C1005[] c1005Arr, int i) {
        throw new java.lang.RuntimeException("Do not use this function in API 29 or later.");
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: Ⲩ */
    public android.graphics.Typeface mo5232(android.content.Context context, p079.C1708.C1709 c1709, android.content.res.Resources resources, int i) {
        try {
            android.graphics.fonts.FontFamily.Builder builder = null;
            for (p079.C1708.C1710 c1710 : c1709.m6984()) {
                try {
                    android.graphics.fonts.Font fontBuild = new android.graphics.fonts.Font.Builder(resources, c1710.m6985()).setWeight(c1710.m6990()).setSlant(c1710.m6987() ? 1 : 0).setTtcIndex(c1710.m6986()).setFontVariationSettings(c1710.m6989()).build();
                    if (builder == null) {
                        builder = new android.graphics.fonts.FontFamily.Builder(fontBuild);
                    } else {
                        builder.addFont(fontBuild);
                    }
                } catch (java.io.IOException unused) {
                }
            }
            if (builder == null) {
                return null;
            }
            return new android.graphics.Typeface.CustomFallbackBuilder(builder.build()).setStyle(new android.graphics.fonts.FontStyle((i & 1) != 0 ? 700 : 400, (i & 2) != 0 ? 1 : 0)).build();
        } catch (java.lang.Exception unused2) {
            return null;
        }
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: 㷘 */
    public android.graphics.Typeface mo5233(android.content.Context context, android.content.res.Resources resources, int i, java.lang.String str, int i2) {
        try {
            android.graphics.fonts.Font fontBuild = new android.graphics.fonts.Font.Builder(resources, i).build();
            return new android.graphics.Typeface.CustomFallbackBuilder(new android.graphics.fonts.FontFamily.Builder(fontBuild).build()).setStyle(fontBuild.getStyle()).build();
        } catch (java.lang.Exception unused) {
            return null;
        }
    }
}
