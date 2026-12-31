package p110;

/* JADX INFO: renamed from: 㨒.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2245 {

    /* JADX INFO: renamed from: 㨒.䊌$Ⲩ, reason: contains not printable characters */
    public static class C2246 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static float m8061(android.widget.EdgeEffect edgeEffect) {
            try {
                return edgeEffect.getDistance();
            } catch (java.lang.Throwable unused) {
                return 0.0f;
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static float m8062(android.widget.EdgeEffect edgeEffect, float f, float f2) {
            try {
                return edgeEffect.onPullDistance(f, f2);
            } catch (java.lang.Throwable unused) {
                edgeEffect.onPull(f, f2);
                return 0.0f;
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.widget.EdgeEffect m8063(android.content.Context context, android.util.AttributeSet attributeSet) {
            try {
                return new android.widget.EdgeEffect(context, attributeSet);
            } catch (java.lang.Throwable unused) {
                return new android.widget.EdgeEffect(context);
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static float m8057(android.widget.EdgeEffect edgeEffect) {
        if (p129.C2574.m9285()) {
            return p110.C2245.C2246.m8061(edgeEffect);
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8058(android.widget.EdgeEffect edgeEffect, float f, float f2) {
        edgeEffect.onPull(f, f2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.widget.EdgeEffect m8059(android.content.Context context, android.util.AttributeSet attributeSet) {
        return p129.C2574.m9285() ? p110.C2245.C2246.m8063(context, attributeSet) : new android.widget.EdgeEffect(context);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static float m8060(android.widget.EdgeEffect edgeEffect, float f, float f2) {
        if (p129.C2574.m9285()) {
            return p110.C2245.C2246.m8062(edgeEffect, f, f2);
        }
        m8058(edgeEffect, f, f2);
        return f;
    }
}
