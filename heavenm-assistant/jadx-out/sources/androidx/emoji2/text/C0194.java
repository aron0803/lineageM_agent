package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0194 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<p097.C2022> f897 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0215 f898;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public volatile int f899 = 0;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int f900;

    public C0194(androidx.emoji2.text.C0215 c0215, int i) {
        this.f898 = c0215;
        this.f900 = i;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(super.toString());
        sb.append(", id:");
        sb.append(java.lang.Integer.toHexString(m874()));
        sb.append(", codepoints:");
        int iM873 = m873();
        for (int i = 0; i < iM873; i++) {
            sb.append(java.lang.Integer.toHexString(m872(i)));
            sb.append(" ");
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public short m870() {
        return m876().m7333();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public short m871() {
        return m876().m7327();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m872(int i) {
        return m876().m7325(i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m873() {
        return m876().m7326();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m874() {
        return m876().m7331();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m875(android.graphics.Canvas canvas, float f, float f2, android.graphics.Paint paint) {
        android.graphics.Typeface typefaceM944 = this.f898.m944();
        android.graphics.Typeface typeface = paint.getTypeface();
        paint.setTypeface(typefaceM944);
        canvas.drawText(this.f898.m941(), this.f900 * 2, 2, f, f2, paint);
        paint.setTypeface(typeface);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p097.C2022 m876() {
        java.lang.ThreadLocal<p097.C2022> threadLocal = f897;
        p097.C2022 c2022 = threadLocal.get();
        if (c2022 == null) {
            c2022 = new p097.C2022();
            threadLocal.set(c2022);
        }
        this.f898.m945().m7319(c2022, this.f900);
        return c2022;
    }

    @android.annotation.SuppressLint({"KotlinPropertyAccess"})
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m877(boolean z) {
        this.f899 = z ? 2 : 1;
    }

    @android.annotation.SuppressLint({"KotlinPropertyAccess"})
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m878() {
        return this.f899;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m879() {
        return m876().m7332();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public short m880() {
        return m876().m7330();
    }
}
