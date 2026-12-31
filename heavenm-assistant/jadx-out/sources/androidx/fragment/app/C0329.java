package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0329 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p137.C2615<java.lang.ClassLoader, p137.C2615<java.lang.String, java.lang.Class<?>>> f1397 = new p137.C2615<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m1479(java.lang.ClassLoader classLoader, java.lang.String str) {
        try {
            return androidx.fragment.app.Fragment.class.isAssignableFrom(m1480(classLoader, str));
        } catch (java.lang.ClassNotFoundException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.Class<?> m1480(java.lang.ClassLoader classLoader, java.lang.String str) throws java.lang.ClassNotFoundException {
        p137.C2615<java.lang.ClassLoader, p137.C2615<java.lang.String, java.lang.Class<?>>> c2615 = f1397;
        p137.C2615<java.lang.String, java.lang.Class<?>> c2616 = c2615.get(classLoader);
        if (c2616 == null) {
            c2616 = new p137.C2615<>();
            c2615.put(classLoader, c2616);
        }
        java.lang.Class<?> cls = c2616.get(str);
        if (cls != null) {
            return cls;
        }
        java.lang.Class<?> cls2 = java.lang.Class.forName(str, false, classLoader);
        c2616.put(str, cls2);
        return cls2;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.Class<? extends androidx.fragment.app.Fragment> m1481(java.lang.ClassLoader classLoader, java.lang.String str) {
        try {
            return m1480(classLoader, str);
        } catch (java.lang.ClassCastException e) {
            throw new androidx.fragment.app.Fragment.C0224("Unable to instantiate fragment " + str + ": make sure class is a valid subclass of Fragment", e);
        } catch (java.lang.ClassNotFoundException e2) {
            throw new androidx.fragment.app.Fragment.C0224("Unable to instantiate fragment " + str + ": make sure class name exists", e2);
        }
    }

    /* JADX INFO: renamed from: Ⲩ */
    public androidx.fragment.app.Fragment mo1313(java.lang.ClassLoader classLoader, java.lang.String str) {
        throw null;
    }
}
