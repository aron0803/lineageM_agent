package p030;

/* JADX INFO: renamed from: ᐔ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1120 implements p030.InterfaceC1132 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String[] f4847;

    public C1120(java.lang.String[] strArr) {
        this.f4847 = strArr;
    }

    @Override // p030.InterfaceC1132
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void mo5296(java.io.OutputStream outputStream) throws java.io.IOException {
        for (java.lang.String str : this.f4847) {
            outputStream.write(str.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            outputStream.write(10);
        }
    }
}
