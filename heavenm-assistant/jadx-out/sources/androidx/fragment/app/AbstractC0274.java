package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.Ṝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0274 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f1200;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f1201;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.CharSequence f1203;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f1204;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f1205;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.ClassLoader f1206;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f1208;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.fragment.app.C0329 f1209;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Runnable> f1210;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f1211;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String f1212;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f1213;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f1214;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f1215;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.CharSequence f1217;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f1218;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.fragment.app.AbstractC0274.C0275> f1207 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f1216 = true;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f1202 = false;

    /* JADX INFO: renamed from: androidx.fragment.app.Ṝ$Ⲩ, reason: contains not printable characters */
    public static final class C0275 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public androidx.lifecycle.AbstractC0360.EnumC0362 f1219;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.fragment.app.Fragment f1220;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1221;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f1222;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1223;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public androidx.lifecycle.AbstractC0360.EnumC0362 f1224;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1225;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1226;

        public C0275() {
        }

        public C0275(int i, androidx.fragment.app.Fragment fragment) {
            this.f1223 = i;
            this.f1220 = fragment;
            androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362 = androidx.lifecycle.AbstractC0360.EnumC0362.RESUMED;
            this.f1224 = enumC0362;
            this.f1219 = enumC0362;
        }
    }

    public AbstractC0274(androidx.fragment.app.C0329 c0329, java.lang.ClassLoader classLoader) {
        this.f1209 = c0329;
        this.f1206 = classLoader;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public abstract void mo1317();

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 m1318() {
        if (this.f1204) {
            throw new java.lang.IllegalStateException("This transaction is already being added to the back stack");
        }
        this.f1216 = false;
        return this;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 m1319(boolean z) {
        this.f1202 = z;
        return this;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 m1320(int i, androidx.fragment.app.Fragment fragment, java.lang.String str) {
        mo1327(i, fragment, str, 1);
        return this;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 m1321(android.view.ViewGroup viewGroup, androidx.fragment.app.Fragment fragment, java.lang.String str) {
        fragment.f981 = viewGroup;
        return m1320(viewGroup.getId(), fragment, str);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public abstract int mo1322();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public abstract void mo1323();

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 mo1324(androidx.fragment.app.Fragment fragment) {
        m1325(new androidx.fragment.app.AbstractC0274.C0275(3, fragment));
        return this;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m1325(androidx.fragment.app.AbstractC0274.C0275 c0275) {
        this.f1207.add(c0275);
        c0275.f1221 = this.f1213;
        c0275.f1225 = this.f1218;
        c0275.f1226 = this.f1208;
        c0275.f1222 = this.f1211;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 m1326(int i, androidx.fragment.app.Fragment fragment) {
        return m1328(i, fragment, null);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void mo1327(int i, androidx.fragment.app.Fragment fragment, java.lang.String str, int i2) {
        java.lang.Class<?> cls = fragment.getClass();
        int modifiers = cls.getModifiers();
        if (cls.isAnonymousClass() || !java.lang.reflect.Modifier.isPublic(modifiers) || (cls.isMemberClass() && !java.lang.reflect.Modifier.isStatic(modifiers))) {
            throw new java.lang.IllegalStateException("Fragment " + cls.getCanonicalName() + " must be a public static class to be  properly recreated from instance state.");
        }
        if (str != null) {
            java.lang.String str2 = fragment.f967;
            if (str2 != null && !str.equals(str2)) {
                throw new java.lang.IllegalStateException("Can't change tag of fragment " + fragment + ": was " + fragment.f967 + " now " + str);
            }
            fragment.f967 = str;
        }
        if (i != 0) {
            if (i == -1) {
                throw new java.lang.IllegalArgumentException("Can't add fragment " + fragment + " with tag " + str + " to container view with no id");
            }
            int i3 = fragment.f977;
            if (i3 != 0 && i3 != i) {
                throw new java.lang.IllegalStateException("Can't change container ID of fragment " + fragment + ": was " + fragment.f977 + " now " + i);
            }
            fragment.f977 = i;
            fragment.f969 = i;
        }
        m1325(new androidx.fragment.app.AbstractC0274.C0275(i2, fragment));
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0274 m1328(int i, androidx.fragment.app.Fragment fragment, java.lang.String str) {
        if (i == 0) {
            throw new java.lang.IllegalArgumentException("Must use non-zero containerViewId");
        }
        mo1327(i, fragment, str, 2);
        return this;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public abstract int mo1329();
}
