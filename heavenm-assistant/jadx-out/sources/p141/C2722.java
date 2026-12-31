package p141;

/* JADX INFO: renamed from: 䆛.㡅, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2722 extends android.content.ContextWrapper {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.Object f11700 = new java.lang.Object();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.util.ArrayList<java.lang.ref.WeakReference<p141.C2722>> f11701;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.content.res.Resources.Theme f11702;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.res.Resources f11703;

    public C2722(android.content.Context context) {
        super(context);
        if (!p141.C2659.m9486()) {
            this.f11703 = new p141.C2732(this, context.getResources());
            this.f11702 = null;
            return;
        }
        p141.C2659 c2659 = new p141.C2659(this, context.getResources());
        this.f11703 = c2659;
        android.content.res.Resources.Theme themeNewTheme = c2659.newTheme();
        this.f11702 = themeNewTheme;
        themeNewTheme.setTo(context.getTheme());
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.Context m9690(android.content.Context context) {
        if (!m9691(context)) {
            return context;
        }
        synchronized (f11700) {
            try {
                java.util.ArrayList<java.lang.ref.WeakReference<p141.C2722>> arrayList = f11701;
                if (arrayList == null) {
                    f11701 = new java.util.ArrayList<>();
                } else {
                    for (int size = arrayList.size() - 1; size >= 0; size--) {
                        java.lang.ref.WeakReference<p141.C2722> weakReference = f11701.get(size);
                        if (weakReference == null || weakReference.get() == null) {
                            f11701.remove(size);
                        }
                    }
                    for (int size2 = f11701.size() - 1; size2 >= 0; size2--) {
                        java.lang.ref.WeakReference<p141.C2722> weakReference2 = f11701.get(size2);
                        p141.C2722 c2722 = weakReference2 != null ? weakReference2.get() : null;
                        if (c2722 != null && c2722.getBaseContext() == context) {
                            return c2722;
                        }
                    }
                }
                p141.C2722 c2723 = new p141.C2722(context);
                f11701.add(new java.lang.ref.WeakReference<>(c2723));
                return c2723;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9691(android.content.Context context) {
        return ((context instanceof p141.C2722) || (context.getResources() instanceof p141.C2732) || (context.getResources() instanceof p141.C2659) || !p141.C2659.m9486()) ? false : true;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public android.content.res.AssetManager getAssets() {
        return this.f11703.getAssets();
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public android.content.res.Resources getResources() {
        return this.f11703;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public android.content.res.Resources.Theme getTheme() {
        android.content.res.Resources.Theme theme = this.f11702;
        return theme == null ? super.getTheme() : theme;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public void setTheme(int i) {
        android.content.res.Resources.Theme theme = this.f11702;
        if (theme == null) {
            super.setTheme(i);
        } else {
            theme.applyStyle(i, true);
        }
    }
}
