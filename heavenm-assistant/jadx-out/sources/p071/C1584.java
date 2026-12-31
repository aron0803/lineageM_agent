package p071;

/* JADX INFO: renamed from: ₪.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1584 extends android.text.Editable.Factory {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static volatile android.text.Editable.Factory f8244;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.Class<?> f8245;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.Object f8246 = new java.lang.Object();

    @android.annotation.SuppressLint({"PrivateApi"})
    public C1584() {
        try {
            f8245 = java.lang.Class.forName("android.text.DynamicLayout$ChangeWatcher", false, p071.C1584.class.getClassLoader());
        } catch (java.lang.Throwable unused) {
        }
    }

    public static android.text.Editable.Factory getInstance() {
        if (f8244 == null) {
            synchronized (f8246) {
                try {
                    if (f8244 == null) {
                        f8244 = new p071.C1584();
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }
        return f8244;
    }

    @Override // android.text.Editable.Factory
    public android.text.Editable newEditable(java.lang.CharSequence charSequence) {
        java.lang.Class<?> cls = f8245;
        return cls != null ? androidx.emoji2.text.C0218.m950(cls, charSequence) : super.newEditable(charSequence);
    }
}
