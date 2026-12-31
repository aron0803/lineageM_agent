package p141;

/* JADX INFO: renamed from: 䆛.ⲻ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2704 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f11630 = 0;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f11627 = 0;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f11628 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f11632 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11633 = 0;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f11629 = 0;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f11631 = false;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f11626 = false;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m9634() {
        return this.f11630;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m9635() {
        return this.f11627;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m9636(boolean z) {
        if (z == this.f11631) {
            return;
        }
        this.f11631 = z;
        if (!this.f11626) {
            this.f11630 = this.f11633;
            this.f11627 = this.f11629;
            return;
        }
        if (z) {
            int i = this.f11632;
            if (i == Integer.MIN_VALUE) {
                i = this.f11633;
            }
            this.f11630 = i;
            int i2 = this.f11628;
            if (i2 == Integer.MIN_VALUE) {
                i2 = this.f11629;
            }
            this.f11627 = i2;
            return;
        }
        int i3 = this.f11628;
        if (i3 == Integer.MIN_VALUE) {
            i3 = this.f11633;
        }
        this.f11630 = i3;
        int i4 = this.f11632;
        if (i4 == Integer.MIN_VALUE) {
            i4 = this.f11629;
        }
        this.f11627 = i4;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m9637() {
        return this.f11631 ? this.f11630 : this.f11627;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9638(int i, int i2) {
        this.f11628 = i;
        this.f11632 = i2;
        this.f11626 = true;
        if (this.f11631) {
            if (i2 != Integer.MIN_VALUE) {
                this.f11630 = i2;
            }
            if (i != Integer.MIN_VALUE) {
                this.f11627 = i;
                return;
            }
            return;
        }
        if (i != Integer.MIN_VALUE) {
            this.f11630 = i;
        }
        if (i2 != Integer.MIN_VALUE) {
            this.f11627 = i2;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m9639() {
        return this.f11631 ? this.f11627 : this.f11630;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9640(int i, int i2) {
        this.f11626 = false;
        if (i != Integer.MIN_VALUE) {
            this.f11633 = i;
            this.f11630 = i;
        }
        if (i2 != Integer.MIN_VALUE) {
            this.f11629 = i2;
            this.f11627 = i2;
        }
    }
}
