package p075;

/* JADX INFO: renamed from: ⰱ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1606 extends p105.AbstractC2162<java.lang.Number> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f8292 = m6784(p105.EnumC2188.f10349);

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p105.InterfaceC2167 f8293;

    /* JADX INFO: renamed from: ⰱ.Խ$ᡋ, reason: contains not printable characters */
    public static /* synthetic */ class C1607 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f8294;

        static {
            int[] iArr = new int[p054.EnumC1323.values().length];
            f8294 = iArr;
            try {
                iArr[p054.EnumC1323.NULL.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f8294[p054.EnumC1323.NUMBER.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f8294[p054.EnumC1323.STRING.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: renamed from: ⰱ.Խ$Ⲩ, reason: contains not printable characters */
    public class C1608 implements p105.InterfaceC2207 {
        public C1608() {
        }

        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            if (c1735.m7082() == java.lang.Number.class) {
                return p075.C1606.this;
            }
            return null;
        }
    }

    public C1606(p105.InterfaceC2167 interfaceC2167) {
        this.f8293 = interfaceC2167;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p105.InterfaceC2207 m6784(p105.InterfaceC2167 interfaceC2167) {
        return new p075.C1606(interfaceC2167).new C1608();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p105.InterfaceC2207 m6785(p105.InterfaceC2167 interfaceC2167) {
        return interfaceC2167 == p105.EnumC2188.f10349 ? f8292 : m6784(interfaceC2167);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo4964(p054.C1324 c1324, java.lang.Number number) throws java.io.IOException {
        c1324.mo6073(number);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Number mo4962(p054.C1325 c1325) throws java.io.IOException {
        p054.EnumC1323 enumC1323M6109 = c1325.m6109();
        int i = p075.C1606.C1607.f8294[enumC1323M6109.ordinal()];
        if (i == 1) {
            c1325.m6101();
            return null;
        }
        if (i == 2 || i == 3) {
            return this.f8293.mo7892(c1325);
        }
        throw new p105.C2194("Expecting number, got: " + enumC1323M6109 + "; at path " + c1325.m6118());
    }
}
