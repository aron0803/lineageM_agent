package p030;

/* JADX INFO: renamed from: ᐔ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractCallableC1117<T> implements java.util.concurrent.Callable<T> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.List<java.lang.String> f4845;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.io.InputStream f4846;

    /* JADX INFO: renamed from: ᐔ.ᠰ$ᡋ, reason: contains not printable characters */
    public static class C1118 extends p030.AbstractCallableC1117<java.lang.Integer> {
        public C1118(java.io.InputStream inputStream, java.util.List<java.lang.String> list) {
            super(inputStream, list);
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Integer call() {
            int i;
            java.lang.String strM5292 = m5292(true);
            if (strM5292 == null) {
                i = 1;
            } else {
                try {
                    i = java.lang.Integer.parseInt(strM5292);
                } catch (java.lang.NumberFormatException unused) {
                    return 1;
                }
            }
            return java.lang.Integer.valueOf(i);
        }
    }

    /* JADX INFO: renamed from: ᐔ.ᠰ$Ⲩ, reason: contains not printable characters */
    public static class C1119 extends p030.AbstractCallableC1117<java.lang.Void> {
        public C1119(java.io.InputStream inputStream, java.util.List<java.lang.String> list) {
            super(inputStream, list);
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Void call() {
            m5292(false);
            return null;
        }
    }

    public AbstractCallableC1117(java.io.InputStream inputStream, java.util.List<java.lang.String> list) {
        this.f4846 = inputStream;
        this.f4845 = list;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String m5292(boolean z) {
        java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(this.f4846, java.nio.charset.StandardCharsets.UTF_8));
        while (m5293(bufferedReader.readLine())) {
        }
        if (z) {
            return bufferedReader.readLine();
        }
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean m5293(java.lang.String str) {
        if (str == null) {
            return false;
        }
        int length = str.length();
        int i = length - 36;
        boolean zStartsWith = str.startsWith(p030.AbstractC1126.f4859, i);
        if (zStartsWith) {
            if (length == 36) {
                return false;
            }
            str = str.substring(0, i);
        }
        java.util.List<java.lang.String> list = this.f4845;
        if (list != null) {
            list.add(str);
        }
        return !zStartsWith;
    }
}
