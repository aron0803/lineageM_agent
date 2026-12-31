package p101;

/* JADX INFO: renamed from: 㛩.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2093 {

    /* JADX INFO: renamed from: 㛩.䅮$ⰼ, reason: contains not printable characters */
    public interface InterfaceC2095 {
        /* JADX INFO: renamed from: Ⲩ */
        p116.C2488 mo2942(android.view.View view, p116.C2488 c2488, p101.C2093.C2097 c2097);
    }

    /* JADX INFO: renamed from: 㛩.䅮$Ⲩ, reason: contains not printable characters */
    public static class C2096 implements p116.InterfaceC2447 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p101.C2093.C2097 f9908;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p101.C2093.InterfaceC2095 f9909;

        public C2096(p101.C2093.InterfaceC2095 interfaceC2095, p101.C2093.C2097 c2097) {
            this.f9909 = interfaceC2095;
            this.f9908 = c2097;
        }

        @Override // p116.InterfaceC2447
        /* JADX INFO: renamed from: Ⲩ */
        public p116.C2488 mo759(android.view.View view, p116.C2488 c2488) {
            return this.f9909.mo2942(view, c2488, new p101.C2093.C2097(this.f9908));
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static float m7566(android.content.Context context, int i) {
        return android.util.TypedValue.applyDimension(1, i, context.getResources().getDisplayMetrics());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static float m7567(android.view.View view) {
        float fM8703 = 0.0f;
        for (android.view.ViewParent parent = view.getParent(); parent instanceof android.view.View; parent = parent.getParent()) {
            fM8703 += p116.C2415.m8703((android.view.View) parent);
        }
        return fM8703;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m7568(android.view.View view) {
        if (p116.C2415.m8685(view)) {
            p116.C2415.m8720(view);
        } else {
            view.addOnAttachStateChangeListener(new p101.C2093.ViewOnAttachStateChangeListenerC2094());
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m7569(android.view.View view, p101.C2093.InterfaceC2095 interfaceC2095) {
        p116.C2415.m8677(view, new p101.C2093.C2096(interfaceC2095, new p101.C2093.C2097(p116.C2415.m8695(view), view.getPaddingTop(), p116.C2415.m8660(view), view.getPaddingBottom())));
        m7568(view);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m7570(android.view.View view) {
        return p116.C2415.m8647(view) == 1;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.graphics.PorterDuff.Mode m7571(int i, android.graphics.PorterDuff.Mode mode) {
        if (i == 3) {
            return android.graphics.PorterDuff.Mode.SRC_OVER;
        }
        if (i == 5) {
            return android.graphics.PorterDuff.Mode.SRC_IN;
        }
        if (i == 9) {
            return android.graphics.PorterDuff.Mode.SRC_ATOP;
        }
        switch (i) {
            case 14:
                return android.graphics.PorterDuff.Mode.MULTIPLY;
            case 15:
                return android.graphics.PorterDuff.Mode.SCREEN;
            case 16:
                return android.graphics.PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }

    /* JADX INFO: renamed from: 㛩.䅮$㷘, reason: contains not printable characters */
    public static class C2097 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f9910;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f9911;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f9912;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f9913;

        public C2097(int i, int i2, int i3, int i4) {
            this.f9912 = i;
            this.f9910 = i2;
            this.f9911 = i3;
            this.f9913 = i4;
        }

        public C2097(p101.C2093.C2097 c2097) {
            this.f9912 = c2097.f9912;
            this.f9910 = c2097.f9910;
            this.f9911 = c2097.f9911;
            this.f9913 = c2097.f9913;
        }
    }

    /* JADX INFO: renamed from: 㛩.䅮$ᡋ, reason: contains not printable characters */
    public static class ViewOnAttachStateChangeListenerC2094 implements android.view.View.OnAttachStateChangeListener {
        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
            view.removeOnAttachStateChangeListener(this);
            p116.C2415.m8720(view);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
        }
    }
}
