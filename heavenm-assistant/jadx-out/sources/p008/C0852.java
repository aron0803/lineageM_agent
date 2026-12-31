package p008;

/* JADX INFO: renamed from: ܓ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0852 implements p008.InterfaceC0856 {
    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public float mo4405(p008.InterfaceC0853 interfaceC0853) {
        return m4408(interfaceC0853).m4434();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m4406(p008.InterfaceC0853 interfaceC0853) {
        if (!interfaceC0853.m4423()) {
            interfaceC0853.m4422(0, 0, 0, 0);
            return;
        }
        float fMo4412 = mo4412(interfaceC0853);
        float fMo4405 = mo4405(interfaceC0853);
        int iCeil = (int) java.lang.Math.ceil(p008.C0854.m4426(fMo4412, fMo4405, interfaceC0853.m4421()));
        int iCeil2 = (int) java.lang.Math.ceil(p008.C0854.m4425(fMo4412, fMo4405, interfaceC0853.m4421()));
        interfaceC0853.m4422(iCeil, iCeil2, iCeil, iCeil2);
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public float mo4407(p008.InterfaceC0853 interfaceC0853) {
        return mo4405(interfaceC0853) * 2.0f;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final p008.C0857 m4408(p008.InterfaceC0853 interfaceC0853) {
        return (p008.C0857) interfaceC0853.m4424();
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.res.ColorStateList mo4409(p008.InterfaceC0853 interfaceC0853) {
        return m4408(interfaceC0853).m4429();
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float mo4410(p008.InterfaceC0853 interfaceC0853) {
        return interfaceC0853.m4420().getElevation();
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float mo4412(p008.InterfaceC0853 interfaceC0853) {
        return m4408(interfaceC0853).m4430();
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo4413(p008.InterfaceC0853 interfaceC0853, android.content.res.ColorStateList colorStateList) {
        m4408(interfaceC0853).m4431(colorStateList);
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public float mo4414(p008.InterfaceC0853 interfaceC0853) {
        return mo4405(interfaceC0853) * 2.0f;
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo4415(p008.InterfaceC0853 interfaceC0853, float f) {
        m4408(interfaceC0853).m4433(f, interfaceC0853.m4423(), interfaceC0853.m4421());
        m4406(interfaceC0853);
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void mo4416(p008.InterfaceC0853 interfaceC0853) {
        mo4415(interfaceC0853, mo4412(interfaceC0853));
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void mo4417(p008.InterfaceC0853 interfaceC0853, float f) {
        m4408(interfaceC0853).m4427(f);
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void mo4418(p008.InterfaceC0853 interfaceC0853, float f) {
        interfaceC0853.m4420().setElevation(f);
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void mo4419(p008.InterfaceC0853 interfaceC0853) {
        mo4415(interfaceC0853, mo4412(interfaceC0853));
    }

    @Override // p008.InterfaceC0856
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo4411() {
    }
}
