package p128;

/* JADX INFO: renamed from: 㾪.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2569 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.String f11220 = java.io.File.separator;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9271(java.lang.String str) {
        java.lang.String str2 = java.io.File.separator;
        if (!str.endsWith(str2)) {
            str = str + str2;
        }
        java.io.File file = new java.io.File(str);
        if (file.exists() && file.isDirectory()) {
            java.io.File[] fileArrListFiles = file.listFiles();
            boolean zM9271 = true;
            for (int i = 0; i < fileArrListFiles.length; i++) {
                if (!fileArrListFiles[i].isFile()) {
                    if (fileArrListFiles[i].isDirectory() && !(zM9271 = m9271(fileArrListFiles[i].getAbsolutePath()))) {
                        break;
                    }
                } else {
                    zM9271 = m9272(fileArrListFiles[i].getAbsolutePath());
                    if (!zM9271) {
                        break;
                    }
                }
            }
            if (zM9271 && file.delete()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m9272(java.lang.String str) {
        java.io.File file = new java.io.File(str);
        return file.exists() && file.isFile() && file.delete();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m9273(android.content.Context context, int i) {
        try {
            java.io.InputStream inputStreamOpenRawResource = context.getResources().openRawResource(i);
            byte[] bArr = new byte[inputStreamOpenRawResource.available()];
            inputStreamOpenRawResource.read(bArr);
            return new java.lang.String(bArr, "utf-8");
        } catch (java.lang.Exception e) {
            e.printStackTrace();
            return "";
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9274(java.lang.String str) {
        java.io.File file = new java.io.File(str);
        if (file.exists()) {
            return file.isFile() ? m9272(str) : m9271(str);
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m9275(java.io.File file) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        try {
            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.FileReader(file));
            while (true) {
                java.lang.String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                sb.append(java.lang.System.lineSeparator() + line);
            }
            bufferedReader.close();
        } catch (java.lang.Exception e) {
            e.printStackTrace();
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.String m9276(java.lang.String str) {
        java.io.File file = new java.io.File(str);
        if (file.exists()) {
            return m9275(file);
        }
        return null;
    }
}
