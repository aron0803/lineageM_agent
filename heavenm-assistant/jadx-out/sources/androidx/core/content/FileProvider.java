package androidx.core.content;

/* JADX INFO: loaded from: classes.dex */
public class FileProvider extends android.content.ContentProvider {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.String[] f827 = {"_display_name", "_size"};

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.io.File f828 = new java.io.File("/");

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.util.HashMap<java.lang.String, androidx.core.content.FileProvider.InterfaceC0173> f829 = new java.util.HashMap<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.core.content.FileProvider.InterfaceC0173 f830;

    /* JADX INFO: renamed from: androidx.core.content.FileProvider$ᡋ, reason: contains not printable characters */
    public static class C0172 implements androidx.core.content.FileProvider.InterfaceC0173 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.HashMap<java.lang.String, java.io.File> f831 = new java.util.HashMap<>();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.String f832;

        public C0172(java.lang.String str) {
            this.f832 = str;
        }

        @Override // androidx.core.content.FileProvider.InterfaceC0173
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.net.Uri mo769(java.io.File file) {
            try {
                java.lang.String canonicalPath = file.getCanonicalPath();
                java.util.Map.Entry<java.lang.String, java.io.File> entry = null;
                for (java.util.Map.Entry<java.lang.String, java.io.File> entry2 : this.f831.entrySet()) {
                    java.lang.String path = entry2.getValue().getPath();
                    if (canonicalPath.startsWith(path) && (entry == null || path.length() > entry.getValue().getPath().length())) {
                        entry = entry2;
                    }
                }
                if (entry == null) {
                    throw new java.lang.IllegalArgumentException("Failed to find configured root that contains " + canonicalPath);
                }
                java.lang.String path2 = entry.getValue().getPath();
                return new android.net.Uri.Builder().scheme("content").authority(this.f832).encodedPath(android.net.Uri.encode(entry.getKey()) + '/' + android.net.Uri.encode(path2.endsWith("/") ? canonicalPath.substring(path2.length()) : canonicalPath.substring(path2.length() + 1), "/")).build();
            } catch (java.io.IOException unused) {
                throw new java.lang.IllegalArgumentException("Failed to resolve canonical path for " + file);
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m770(java.lang.String str, java.io.File file) {
            if (android.text.TextUtils.isEmpty(str)) {
                throw new java.lang.IllegalArgumentException("Name must not be empty");
            }
            try {
                this.f831.put(str, file.getCanonicalFile());
            } catch (java.io.IOException e) {
                throw new java.lang.IllegalArgumentException("Failed to resolve canonical path for " + file, e);
            }
        }

        @Override // androidx.core.content.FileProvider.InterfaceC0173
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.io.File mo771(android.net.Uri uri) {
            java.lang.String encodedPath = uri.getEncodedPath();
            int iIndexOf = encodedPath.indexOf(47, 1);
            java.lang.String strDecode = android.net.Uri.decode(encodedPath.substring(1, iIndexOf));
            java.lang.String strDecode2 = android.net.Uri.decode(encodedPath.substring(iIndexOf + 1));
            java.io.File file = this.f831.get(strDecode);
            if (file == null) {
                throw new java.lang.IllegalArgumentException("Unable to find configured root for " + uri);
            }
            java.io.File file2 = new java.io.File(file, strDecode2);
            try {
                java.io.File canonicalFile = file2.getCanonicalFile();
                if (canonicalFile.getPath().startsWith(file.getPath())) {
                    return canonicalFile;
                }
                throw new java.lang.SecurityException("Resolved path jumped beyond configured root");
            } catch (java.io.IOException unused) {
                throw new java.lang.IllegalArgumentException("Failed to resolve canonical path for " + file2);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.core.content.FileProvider$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0173 {
        /* JADX INFO: renamed from: ᡋ */
        android.net.Uri mo769(java.io.File file);

        /* JADX INFO: renamed from: Ⲩ */
        java.io.File mo771(android.net.Uri uri);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.Object[] m762(java.lang.Object[] objArr, int i) {
        java.lang.Object[] objArr2 = new java.lang.Object[i];
        java.lang.System.arraycopy(objArr, 0, objArr2, 0, i);
        return objArr2;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String[] m763(java.lang.String[] strArr, int i) {
        java.lang.String[] strArr2 = new java.lang.String[i];
        java.lang.System.arraycopy(strArr, 0, strArr2, 0, i);
        return strArr2;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m764(java.lang.String str) {
        if ("r".equals(str)) {
            return 268435456;
        }
        if ("w".equals(str) || "wt".equals(str)) {
            return 738197504;
        }
        if ("wa".equals(str)) {
            return 704643072;
        }
        if ("rw".equals(str)) {
            return 939524096;
        }
        if ("rwt".equals(str)) {
            return 1006632960;
        }
        throw new java.lang.IllegalArgumentException("Invalid mode: " + str);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.io.File m765(java.io.File file, java.lang.String... strArr) {
        for (java.lang.String str : strArr) {
            if (str != null) {
                file = new java.io.File(file, str);
            }
        }
        return file;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static androidx.core.content.FileProvider.InterfaceC0173 m766(android.content.Context context, java.lang.String str) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        androidx.core.content.FileProvider.C0172 c0172 = new androidx.core.content.FileProvider.C0172(str);
        android.content.pm.ProviderInfo providerInfoResolveContentProvider = context.getPackageManager().resolveContentProvider(str, 128);
        if (providerInfoResolveContentProvider == null) {
            throw new java.lang.IllegalArgumentException("Couldn't find meta-data for provider with authority " + str);
        }
        android.content.res.XmlResourceParser xmlResourceParserLoadXmlMetaData = providerInfoResolveContentProvider.loadXmlMetaData(context.getPackageManager(), "android.support.FILE_PROVIDER_PATHS");
        if (xmlResourceParserLoadXmlMetaData == null) {
            throw new java.lang.IllegalArgumentException("Missing android.support.FILE_PROVIDER_PATHS meta-data");
        }
        while (true) {
            int next = xmlResourceParserLoadXmlMetaData.next();
            if (next == 1) {
                return c0172;
            }
            if (next == 2) {
                java.lang.String name = xmlResourceParserLoadXmlMetaData.getName();
                java.io.File externalStorageDirectory = null;
                java.lang.String attributeValue = xmlResourceParserLoadXmlMetaData.getAttributeValue(null, "name");
                java.lang.String attributeValue2 = xmlResourceParserLoadXmlMetaData.getAttributeValue(null, "path");
                if ("root-path".equals(name)) {
                    externalStorageDirectory = f828;
                } else if ("files-path".equals(name)) {
                    externalStorageDirectory = context.getFilesDir();
                } else if ("cache-path".equals(name)) {
                    externalStorageDirectory = context.getCacheDir();
                } else if ("external-path".equals(name)) {
                    externalStorageDirectory = android.os.Environment.getExternalStorageDirectory();
                } else if ("external-files-path".equals(name)) {
                    java.io.File[] fileArrM6515 = p066.C1488.m6515(context, null);
                    if (fileArrM6515.length > 0) {
                        externalStorageDirectory = fileArrM6515[0];
                    }
                } else if ("external-cache-path".equals(name)) {
                    java.io.File[] fileArrM6514 = p066.C1488.m6514(context);
                    if (fileArrM6514.length > 0) {
                        externalStorageDirectory = fileArrM6514[0];
                    }
                } else if ("external-media-path".equals(name)) {
                    java.io.File[] externalMediaDirs = context.getExternalMediaDirs();
                    if (externalMediaDirs.length > 0) {
                        externalStorageDirectory = externalMediaDirs[0];
                    }
                }
                if (externalStorageDirectory != null) {
                    c0172.m770(attributeValue, m765(externalStorageDirectory, attributeValue2));
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static androidx.core.content.FileProvider.InterfaceC0173 m767(android.content.Context context, java.lang.String str) {
        androidx.core.content.FileProvider.InterfaceC0173 interfaceC0173M766;
        synchronized (f829) {
            try {
                interfaceC0173M766 = f829.get(str);
                if (interfaceC0173M766 == null) {
                    try {
                        interfaceC0173M766 = m766(context, str);
                        f829.put(str, interfaceC0173M766);
                    } catch (java.io.IOException e) {
                        throw new java.lang.IllegalArgumentException("Failed to parse android.support.FILE_PROVIDER_PATHS meta-data", e);
                    } catch (org.xmlpull.v1.XmlPullParserException e2) {
                        throw new java.lang.IllegalArgumentException("Failed to parse android.support.FILE_PROVIDER_PATHS meta-data", e2);
                    }
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        return interfaceC0173M766;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.net.Uri m768(android.content.Context context, java.lang.String str, java.io.File file) {
        return m767(context, str).mo769(file);
    }

    @Override // android.content.ContentProvider
    public void attachInfo(android.content.Context context, android.content.pm.ProviderInfo providerInfo) {
        super.attachInfo(context, providerInfo);
        if (providerInfo.exported) {
            throw new java.lang.SecurityException("Provider must not be exported");
        }
        if (!providerInfo.grantUriPermissions) {
            throw new java.lang.SecurityException("Provider must grant uri permissions");
        }
        this.f830 = m767(context, providerInfo.authority.split(";")[0]);
    }

    @Override // android.content.ContentProvider
    public int delete(android.net.Uri uri, java.lang.String str, java.lang.String[] strArr) {
        return this.f830.mo771(uri).delete() ? 1 : 0;
    }

    @Override // android.content.ContentProvider
    public java.lang.String getType(android.net.Uri uri) {
        java.io.File fileMo771 = this.f830.mo771(uri);
        int iLastIndexOf = fileMo771.getName().lastIndexOf(46);
        if (iLastIndexOf < 0) {
            return "application/octet-stream";
        }
        java.lang.String mimeTypeFromExtension = android.webkit.MimeTypeMap.getSingleton().getMimeTypeFromExtension(fileMo771.getName().substring(iLastIndexOf + 1));
        return mimeTypeFromExtension != null ? mimeTypeFromExtension : "application/octet-stream";
    }

    @Override // android.content.ContentProvider
    public android.net.Uri insert(android.net.Uri uri, android.content.ContentValues contentValues) {
        throw new java.lang.UnsupportedOperationException("No external inserts");
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.os.ParcelFileDescriptor openFile(android.net.Uri uri, java.lang.String str) {
        return android.os.ParcelFileDescriptor.open(this.f830.mo771(uri), m764(str));
    }

    @Override // android.content.ContentProvider
    public android.database.Cursor query(android.net.Uri uri, java.lang.String[] strArr, java.lang.String str, java.lang.String[] strArr2, java.lang.String str2) {
        int i;
        java.io.File fileMo771 = this.f830.mo771(uri);
        java.lang.String queryParameter = uri.getQueryParameter("displayName");
        if (strArr == null) {
            strArr = f827;
        }
        java.lang.String[] strArr3 = new java.lang.String[strArr.length];
        java.lang.Object[] objArr = new java.lang.Object[strArr.length];
        int i2 = 0;
        for (java.lang.String str3 : strArr) {
            if ("_display_name".equals(str3)) {
                strArr3[i2] = "_display_name";
                i = i2 + 1;
                objArr[i2] = queryParameter == null ? fileMo771.getName() : queryParameter;
            } else {
                if ("_size".equals(str3)) {
                    strArr3[i2] = "_size";
                    i = i2 + 1;
                    objArr[i2] = java.lang.Long.valueOf(fileMo771.length());
                }
            }
            i2 = i;
        }
        java.lang.String[] strArrM763 = m763(strArr3, i2);
        java.lang.Object[] objArrM762 = m762(objArr, i2);
        android.database.MatrixCursor matrixCursor = new android.database.MatrixCursor(strArrM763, 1);
        matrixCursor.addRow(objArrM762);
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public int update(android.net.Uri uri, android.content.ContentValues contentValues, java.lang.String str, java.lang.String[] strArr) {
        throw new java.lang.UnsupportedOperationException("No external updates");
    }
}
