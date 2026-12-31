package p024;

/* JADX INFO: renamed from: ᆃ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1035 extends java.lang.RuntimeException {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.io.IOException f4640;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.io.IOException f4641;

    public C1035(java.io.IOException iOException) {
        super(iOException);
        this.f4640 = iOException;
        this.f4641 = iOException;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.io.IOException m4977() {
        return this.f4640;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.io.IOException m4978() {
        return this.f4641;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m4979(java.io.IOException iOException) {
        p011.C0866.m4463(this.f4640, iOException);
        this.f4641 = iOException;
    }
}
