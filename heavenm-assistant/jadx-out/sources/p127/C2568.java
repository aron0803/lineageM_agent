package p127;

/* JADX INFO: renamed from: 㾙.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2568 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f11216;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f11217;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean f11218;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final float f11219;

    public C2568(android.content.Context context) {
        this.f11218 = p058.C1344.m6170(context, p012.C0869.f3803, false);
        this.f11216 = p100.C2077.m7473(context, p012.C0869.f3820, 0);
        this.f11217 = p100.C2077.m7473(context, p012.C0869.f3814, 0);
        this.f11219 = context.getResources().getDisplayMetrics().density;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m9266(int i, float f) {
        float fM9268 = m9268(f);
        return p029.C1106.m5250(p100.C2077.m7472(p029.C1106.m5250(i, 255), this.f11216, fM9268), android.graphics.Color.alpha(i));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m9267(int i, float f) {
        return (this.f11218 && m9270(i)) ? m9266(i, f) : i;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float m9268(float f) {
        float f2 = this.f11219;
        if (f2 <= 0.0f || f <= 0.0f) {
            return 0.0f;
        }
        return java.lang.Math.min(((((float) java.lang.Math.log1p(f / f2)) * 4.5f) + 2.0f) / 100.0f, 1.0f);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m9269() {
        return this.f11218;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m9270(int i) {
        return p029.C1106.m5250(i, 255) == this.f11217;
    }
}
