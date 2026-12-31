package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0374 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, java.lang.Object> f1477 = new java.util.HashMap();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public volatile boolean f1476 = false;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m1581(java.lang.Object obj) {
        if (obj instanceof java.io.Closeable) {
            try {
                ((java.io.Closeable) obj).close();
            } catch (java.io.IOException e) {
                throw new java.lang.RuntimeException(e);
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public <T> T m1582(java.lang.String str) {
        T t;
        java.util.Map<java.lang.String, java.lang.Object> map = this.f1477;
        if (map == null) {
            return null;
        }
        synchronized (map) {
            t = (T) this.f1477.get(str);
        }
        return t;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m1583() {
        this.f1476 = true;
        java.util.Map<java.lang.String, java.lang.Object> map = this.f1477;
        if (map != null) {
            synchronized (map) {
                try {
                    java.util.Iterator<java.lang.Object> it = this.f1477.values().iterator();
                    while (it.hasNext()) {
                        m1581(it.next());
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }
        mo1473();
    }

    /* JADX INFO: renamed from: 㷘 */
    public void mo1473() {
    }
}
