package p027;

/* JADX INFO: renamed from: ኵ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1058 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f4733;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f4734;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p027.C1058 f4735;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final byte[] f4736;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p027.C1058 f4737;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f4738;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f4739;

    public C1058() {
        this.f4736 = new byte[8192];
        this.f4739 = true;
        this.f4738 = false;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.C1058 m5079() {
        p027.C1058 c1058 = this.f4735;
        p027.C1058 c1059 = c1058 != this ? c1058 : null;
        p027.C1058 c10510 = this.f4737;
        c10510.f4735 = c1058;
        this.f4735.f4737 = c10510;
        this.f4735 = null;
        this.f4737 = null;
        return c1059;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p027.C1058 m5080(p027.C1058 c1058) {
        c1058.f4737 = this;
        c1058.f4735 = this.f4735;
        this.f4735.f4737 = c1058;
        this.f4735 = c1058;
        return c1058;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m5081(p027.C1058 c1058, int i) {
        if (!c1058.f4739) {
            throw new java.lang.IllegalArgumentException();
        }
        int i2 = c1058.f4734;
        if (i2 + i > 8192) {
            if (c1058.f4738) {
                throw new java.lang.IllegalArgumentException();
            }
            int i3 = c1058.f4733;
            if ((i2 + i) - i3 > 8192) {
                throw new java.lang.IllegalArgumentException();
            }
            byte[] bArr = c1058.f4736;
            java.lang.System.arraycopy(bArr, i3, bArr, 0, i2 - i3);
            c1058.f4734 -= c1058.f4733;
            c1058.f4733 = 0;
        }
        java.lang.System.arraycopy(this.f4736, this.f4733, c1058.f4736, c1058.f4734, i);
        c1058.f4734 += i;
        this.f4733 += i;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m5082() {
        p027.C1058 c1058 = this.f4737;
        if (c1058 == this) {
            throw new java.lang.IllegalStateException();
        }
        if (c1058.f4739) {
            int i = this.f4734 - this.f4733;
            if (i > (8192 - c1058.f4734) + (c1058.f4738 ? 0 : c1058.f4733)) {
                return;
            }
            m5081(c1058, i);
            m5079();
            p027.C1082.m5198(this);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p027.C1058 m5083() {
        this.f4738 = true;
        return new p027.C1058(this.f4736, this.f4733, this.f4734, true, false);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p027.C1058 m5084(int i) {
        p027.C1058 c1058M5197;
        if (i <= 0 || i > this.f4734 - this.f4733) {
            throw new java.lang.IllegalArgumentException();
        }
        if (i >= 1024) {
            c1058M5197 = m5083();
        } else {
            c1058M5197 = p027.C1082.m5197();
            java.lang.System.arraycopy(this.f4736, this.f4733, c1058M5197.f4736, 0, i);
        }
        c1058M5197.f4734 = c1058M5197.f4733 + i;
        this.f4733 += i;
        this.f4737.m5080(c1058M5197);
        return c1058M5197;
    }

    public C1058(byte[] bArr, int i, int i2, boolean z, boolean z2) {
        this.f4736 = bArr;
        this.f4733 = i;
        this.f4734 = i2;
        this.f4738 = z;
        this.f4739 = z2;
    }
}
