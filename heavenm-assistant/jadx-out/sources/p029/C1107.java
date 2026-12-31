package p029;

/* JADX INFO: renamed from: ᐂ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1107 {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p029.C1107 f4817 = new p029.C1107(0, 0, 0, 0);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f4818;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f4819;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int f4820;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f4821;

    public C1107(int i, int i2, int i3, int i4) {
        this.f4820 = i;
        this.f4818 = i2;
        this.f4819 = i3;
        this.f4821 = i4;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p029.C1107 m5254(int i, int i2, int i3, int i4) {
        return (i == 0 && i2 == 0 && i3 == 0 && i4 == 0) ? f4817 : new p029.C1107(i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p029.C1107 m5255(android.graphics.Rect rect) {
        return m5254(rect.left, rect.top, rect.right, rect.bottom);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p029.C1107 m5256(p029.C1107 c1107, p029.C1107 c1108) {
        return m5254(java.lang.Math.max(c1107.f4820, c1108.f4820), java.lang.Math.max(c1107.f4818, c1108.f4818), java.lang.Math.max(c1107.f4819, c1108.f4819), java.lang.Math.max(c1107.f4821, c1108.f4821));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p029.C1107 m5257(android.graphics.Insets insets) {
        return m5254(insets.left, insets.top, insets.right, insets.bottom);
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || p029.C1107.class != obj.getClass()) {
            return false;
        }
        p029.C1107 c1107 = (p029.C1107) obj;
        return this.f4821 == c1107.f4821 && this.f4820 == c1107.f4820 && this.f4819 == c1107.f4819 && this.f4818 == c1107.f4818;
    }

    public int hashCode() {
        return (((((this.f4820 * 31) + this.f4818) * 31) + this.f4819) * 31) + this.f4821;
    }

    public java.lang.String toString() {
        return "Insets{left=" + this.f4820 + ", top=" + this.f4818 + ", right=" + this.f4819 + ", bottom=" + this.f4821 + '}';
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.graphics.Insets m5258() {
        return android.graphics.Insets.of(this.f4820, this.f4818, this.f4819, this.f4821);
    }
}
