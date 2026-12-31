package p112;

/* JADX INFO: renamed from: 㫗.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2281 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int f10629 = -100;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p137.C2604<java.lang.ref.WeakReference<p112.AbstractC2281>> f10630 = new p137.C2604<>();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.lang.Object f10631 = new java.lang.Object();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p112.AbstractC2281 m8287(android.app.Dialog dialog, p112.InterfaceC2280 interfaceC2280) {
        return new p112.LayoutInflaterFactory2C2290(dialog, interfaceC2280);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static void m8288(p112.AbstractC2281 abstractC2281) {
        synchronized (f10631) {
            try {
                java.util.Iterator<java.lang.ref.WeakReference<p112.AbstractC2281>> it = f10630.iterator();
                while (it.hasNext()) {
                    p112.AbstractC2281 abstractC2282 = it.next().get();
                    if (abstractC2282 == abstractC2281 || abstractC2282 == null) {
                        it.remove();
                    }
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static void m8289(p112.AbstractC2281 abstractC2281) {
        synchronized (f10631) {
            m8288(abstractC2281);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8290(p112.AbstractC2281 abstractC2281) {
        synchronized (f10631) {
            m8288(abstractC2281);
            f10630.add(new java.lang.ref.WeakReference<>(abstractC2281));
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p112.AbstractC2281 m8291(android.app.Activity activity, p112.InterfaceC2280 interfaceC2280) {
        return new p112.LayoutInflaterFactory2C2290(activity, interfaceC2280);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static int m8292() {
        return f10629;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public abstract boolean mo8293(int i);

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public abstract void mo8294(android.content.res.Configuration configuration);

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public abstract void mo8295();

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public abstract void mo8296(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams);

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public abstract void mo8297();

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public abstract <T extends android.view.View> T mo8298(int i);

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public abstract void mo8299();

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public abstract void mo8300();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.content.Context mo8301(android.content.Context context) {
        m8315(context);
        return context;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public abstract void mo8302();

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public abstract void mo8303(android.os.Bundle bundle);

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public abstract void mo8305();

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public abstract void mo8306(android.os.Bundle bundle);

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int mo8307() {
        return -100;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public abstract void mo8308(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams);

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public abstract void mo8309(android.view.View view);

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public abstract android.view.MenuInflater mo8310();

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public abstract void mo8311(java.lang.CharSequence charSequence);

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public abstract void mo8312(android.os.Bundle bundle);

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public abstract p112.AbstractC2283 mo8313();

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public abstract void mo8314(int i);

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void mo8304(int i) {
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m8315(android.content.Context context) {
    }
}
