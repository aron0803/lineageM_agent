package p029;

/* JADX INFO: renamed from: ᐂ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1096 {
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.util.Map<android.net.Uri, java.nio.ByteBuffer> m5220(android.content.Context context, p021.C1004.C1005[] c1005Arr, android.os.CancellationSignal cancellationSignal) {
        java.util.HashMap map = new java.util.HashMap();
        for (p021.C1004.C1005 c1005 : c1005Arr) {
            if (c1005.m4929() == 0) {
                android.net.Uri uriM4932 = c1005.m4932();
                if (!map.containsKey(uriM4932)) {
                    map.put(uriM4932, m5223(context, cancellationSignal, uriM4932));
                }
            }
        }
        return java.util.Collections.unmodifiableMap(map);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.nio.ByteBuffer m5221(android.content.Context context, android.content.res.Resources resources, int i) {
        java.io.File fileM5227 = m5227(context);
        if (fileM5227 == null) {
            return null;
        }
        try {
            if (m5222(fileM5227, resources, i)) {
                return m5225(fileM5227);
            }
            return null;
        } finally {
            fileM5227.delete();
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m5222(java.io.File file, android.content.res.Resources resources, int i) throws java.lang.Throwable {
        java.io.InputStream inputStreamOpenRawResource;
        try {
            inputStreamOpenRawResource = resources.openRawResource(i);
            try {
                boolean zM5226 = m5226(file, inputStreamOpenRawResource);
                m5224(inputStreamOpenRawResource);
                return zM5226;
            } catch (java.lang.Throwable th) {
                th = th;
                m5224(inputStreamOpenRawResource);
                throw th;
            }
        } catch (java.lang.Throwable th2) {
            th = th2;
            inputStreamOpenRawResource = null;
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.nio.ByteBuffer m5223(android.content.Context context, android.os.CancellationSignal cancellationSignal, android.net.Uri uri) {
        try {
            android.os.ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = context.getContentResolver().openFileDescriptor(uri, "r", cancellationSignal);
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    parcelFileDescriptorOpenFileDescriptor.close();
                }
                return null;
            }
            try {
                java.io.FileInputStream fileInputStream = new java.io.FileInputStream(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor());
                try {
                    java.nio.channels.FileChannel channel = fileInputStream.getChannel();
                    java.nio.MappedByteBuffer map = channel.map(java.nio.channels.FileChannel.MapMode.READ_ONLY, 0L, channel.size());
                    fileInputStream.close();
                    parcelFileDescriptorOpenFileDescriptor.close();
                    return map;
                } catch (java.lang.Throwable th) {
                    try {
                        fileInputStream.close();
                        throw th;
                    } catch (java.lang.Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                }
            } catch (java.lang.Throwable th3) {
                try {
                    parcelFileDescriptorOpenFileDescriptor.close();
                    throw th3;
                } catch (java.lang.Throwable th4) {
                    th3.addSuppressed(th4);
                    throw th3;
                }
            }
        } catch (java.io.IOException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m5224(java.io.Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (java.io.IOException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.nio.ByteBuffer m5225(java.io.File file) {
        try {
            java.io.FileInputStream fileInputStream = new java.io.FileInputStream(file);
            try {
                java.nio.channels.FileChannel channel = fileInputStream.getChannel();
                java.nio.MappedByteBuffer map = channel.map(java.nio.channels.FileChannel.MapMode.READ_ONLY, 0L, channel.size());
                fileInputStream.close();
                return map;
            } catch (java.lang.Throwable th) {
                try {
                    fileInputStream.close();
                    throw th;
                } catch (java.lang.Throwable th2) {
                    th.addSuppressed(th2);
                    throw th;
                }
            }
        } catch (java.io.IOException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m5226(java.io.File file, java.io.InputStream inputStream) throws java.lang.Throwable {
        android.os.StrictMode.ThreadPolicy threadPolicyAllowThreadDiskWrites = android.os.StrictMode.allowThreadDiskWrites();
        java.io.FileOutputStream fileOutputStream = null;
        try {
            try {
                java.io.FileOutputStream fileOutputStream2 = new java.io.FileOutputStream(file, false);
                try {
                    byte[] bArr = new byte[1024];
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i == -1) {
                            m5224(fileOutputStream2);
                            android.os.StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskWrites);
                            return true;
                        }
                        fileOutputStream2.write(bArr, 0, i);
                    }
                } catch (java.io.IOException e) {
                    e = e;
                    fileOutputStream = fileOutputStream2;
                    e.getMessage();
                    m5224(fileOutputStream);
                    android.os.StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskWrites);
                    return false;
                } catch (java.lang.Throwable th) {
                    th = th;
                    fileOutputStream = fileOutputStream2;
                    m5224(fileOutputStream);
                    android.os.StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskWrites);
                    throw th;
                }
            } catch (java.io.IOException e2) {
                e = e2;
            }
        } catch (java.lang.Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.io.File m5227(android.content.Context context) {
        java.io.File cacheDir = context.getCacheDir();
        if (cacheDir == null) {
            return null;
        }
        java.lang.String str = ".font" + android.os.Process.myPid() + "-" + android.os.Process.myTid() + "-";
        for (int i = 0; i < 100; i++) {
            java.io.File file = new java.io.File(cacheDir, str + i);
            try {
                if (file.createNewFile()) {
                    return file;
                }
            } catch (java.io.IOException unused) {
            }
        }
        return null;
    }
}
