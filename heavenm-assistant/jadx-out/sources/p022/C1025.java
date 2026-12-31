package p022;

/* JADX INFO: renamed from: Ⴢ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1025 extends p105.AbstractC2162<java.sql.Timestamp> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f4629 = new p022.C1025.C1026();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p105.AbstractC2162<java.util.Date> f4630;

    /* JADX INFO: renamed from: Ⴢ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C1026 implements p105.InterfaceC2207 {
        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            p022.C1025.C1026 c1026 = null;
            if (c1735.m7082() == java.sql.Timestamp.class) {
                return new p022.C1025(c2181.m7917(java.util.Date.class), c1026);
            }
            return null;
        }
    }

    public /* synthetic */ C1025(p105.AbstractC2162 abstractC2162, p022.C1025.C1026 c1026) {
        this(abstractC2162);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo4964(p054.C1324 c1324, java.sql.Timestamp timestamp) {
        this.f4630.mo4964(c1324, timestamp);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.sql.Timestamp mo4962(p054.C1325 c1325) {
        java.util.Date dateMo4962 = this.f4630.mo4962(c1325);
        if (dateMo4962 != null) {
            return new java.sql.Timestamp(dateMo4962.getTime());
        }
        return null;
    }

    public C1025(p105.AbstractC2162<java.util.Date> abstractC2162) {
        this.f4630 = abstractC2162;
    }
}
