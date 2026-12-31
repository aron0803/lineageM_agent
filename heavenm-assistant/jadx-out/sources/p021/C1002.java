package p021;

/* JADX INFO: renamed from: ཝ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1002 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.Comparator<byte[]> f4580 = new p021.C1002.C1003();

    /* JADX INFO: renamed from: ཝ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C1003 implements java.util.Comparator<byte[]> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int compare(byte[] bArr, byte[] bArr2) {
            if (bArr.length != bArr2.length) {
                return bArr.length - bArr2.length;
            }
            for (int i = 0; i < bArr.length; i++) {
                byte b = bArr[i];
                byte b2 = bArr2[i];
                if (b != b2) {
                    return b - b2;
                }
            }
            return 0;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m4918(java.util.List<byte[]> list, java.util.List<byte[]> list2) {
        if (list.size() != list2.size()) {
            return false;
        }
        for (int i = 0; i < list.size(); i++) {
            if (!java.util.Arrays.equals(list.get(i), list2.get(i))) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.List<java.util.List<byte[]>> m4919(p021.C1016 c1016, android.content.res.Resources resources) {
        return c1016.m4945() != null ? c1016.m4945() : p079.C1708.m6978(resources, c1016.m4946());
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00c9  */
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p021.C1004.C1005[] m4920(android.content.Context context, p021.C1016 c1016, java.lang.String str, android.os.CancellationSignal cancellationSignal) {
        boolean z;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        android.net.Uri uriBuild = new android.net.Uri.Builder().scheme("content").authority(str).build();
        android.net.Uri uriBuild2 = new android.net.Uri.Builder().scheme("content").authority(str).appendPath("file").build();
        android.database.Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(uriBuild, new java.lang.String[]{"_id", "file_id", "font_ttc_index", "font_variation_settings", "font_weight", "font_italic", "result_code"}, "query = ?", new java.lang.String[]{c1016.m4949()}, null, cancellationSignal);
            if (cursorQuery != null && cursorQuery.getCount() > 0) {
                int columnIndex = cursorQuery.getColumnIndex("result_code");
                java.util.ArrayList arrayList2 = new java.util.ArrayList();
                int columnIndex2 = cursorQuery.getColumnIndex("_id");
                int columnIndex3 = cursorQuery.getColumnIndex("file_id");
                int columnIndex4 = cursorQuery.getColumnIndex("font_ttc_index");
                int columnIndex5 = cursorQuery.getColumnIndex("font_weight");
                int columnIndex6 = cursorQuery.getColumnIndex("font_italic");
                while (cursorQuery.moveToNext()) {
                    int i = columnIndex != -1 ? cursorQuery.getInt(columnIndex) : 0;
                    int i2 = columnIndex4 != -1 ? cursorQuery.getInt(columnIndex4) : 0;
                    android.net.Uri uriWithAppendedId = columnIndex3 == -1 ? android.content.ContentUris.withAppendedId(uriBuild, cursorQuery.getLong(columnIndex2)) : android.content.ContentUris.withAppendedId(uriBuild2, cursorQuery.getLong(columnIndex3));
                    int i3 = columnIndex5 != -1 ? cursorQuery.getInt(columnIndex5) : 400;
                    if (columnIndex6 != -1) {
                        z = true;
                        if (cursorQuery.getInt(columnIndex6) != 1) {
                            z = false;
                        }
                    } else {
                        z = false;
                    }
                    arrayList2.add(p021.C1004.C1005.m4928(uriWithAppendedId, i2, i3, z, i));
                }
                arrayList = arrayList2;
            }
            return (p021.C1004.C1005[]) arrayList.toArray(new p021.C1004.C1005[0]);
        } finally {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.List<byte[]> m4921(android.content.pm.Signature[] signatureArr) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (android.content.pm.Signature signature : signatureArr) {
            arrayList.add(signature.toByteArray());
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p021.C1004.C1007 m4922(android.content.Context context, p021.C1016 c1016, android.os.CancellationSignal cancellationSignal) throws android.content.pm.PackageManager.NameNotFoundException {
        android.content.pm.ProviderInfo providerInfoM4923 = m4923(context.getPackageManager(), c1016, context.getResources());
        return providerInfoM4923 == null ? p021.C1004.C1007.m4936(1, null) : p021.C1004.C1007.m4936(0, m4920(context, c1016, providerInfoM4923.authority, cancellationSignal));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.content.pm.ProviderInfo m4923(android.content.pm.PackageManager packageManager, p021.C1016 c1016, android.content.res.Resources resources) throws android.content.pm.PackageManager.NameNotFoundException {
        java.lang.String strM4951 = c1016.m4951();
        android.content.pm.ProviderInfo providerInfoResolveContentProvider = packageManager.resolveContentProvider(strM4951, 0);
        if (providerInfoResolveContentProvider == null) {
            throw new android.content.pm.PackageManager.NameNotFoundException("No package found for authority: " + strM4951);
        }
        if (!providerInfoResolveContentProvider.packageName.equals(c1016.m4947())) {
            throw new android.content.pm.PackageManager.NameNotFoundException("Found content provider " + strM4951 + ", but package was not " + c1016.m4947());
        }
        java.util.List<byte[]> listM4921 = m4921(packageManager.getPackageInfo(providerInfoResolveContentProvider.packageName, 64).signatures);
        java.util.Collections.sort(listM4921, f4580);
        java.util.List<java.util.List<byte[]>> listM4919 = m4919(c1016, resources);
        for (int i = 0; i < listM4919.size(); i++) {
            java.util.ArrayList arrayList = new java.util.ArrayList(listM4919.get(i));
            java.util.Collections.sort(arrayList, f4580);
            if (m4918(listM4921, arrayList)) {
                return providerInfoResolveContentProvider;
            }
        }
        return null;
    }
}
