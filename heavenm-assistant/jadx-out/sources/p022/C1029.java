package p022;

/* JADX INFO: renamed from: Ⴢ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1029 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p075.C1652.AbstractC1653<? extends java.util.Date> f4633;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p075.C1652.AbstractC1653<? extends java.util.Date> f4634;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f4635;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final boolean f4636;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f4637;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f4638;

    /* JADX INFO: renamed from: Ⴢ.㷘$ᡋ, reason: contains not printable characters */
    public class C1030 extends p075.C1652.AbstractC1653<java.sql.Timestamp> {
        public C1030(java.lang.Class cls) {
            super(cls);
        }

        @Override // p075.C1652.AbstractC1653
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.sql.Timestamp mo4972(java.util.Date date) {
            return new java.sql.Timestamp(date.getTime());
        }
    }

    /* JADX INFO: renamed from: Ⴢ.㷘$Ⲩ, reason: contains not printable characters */
    public class C1031 extends p075.C1652.AbstractC1653<java.sql.Date> {
        public C1031(java.lang.Class cls) {
            super(cls);
        }

        @Override // p075.C1652.AbstractC1653
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.sql.Date mo4972(java.util.Date date) {
            return new java.sql.Date(date.getTime());
        }
    }

    static {
        boolean z;
        try {
            java.lang.Class.forName("java.sql.Date");
            z = true;
        } catch (java.lang.ClassNotFoundException unused) {
            z = false;
        }
        f4636 = z;
        if (z) {
            f4633 = new p022.C1029.C1031(java.sql.Date.class);
            f4634 = new p022.C1029.C1030(java.sql.Timestamp.class);
            f4637 = p022.C1027.f4631;
            f4638 = p022.C1023.f4627;
            f4635 = p022.C1025.f4629;
            return;
        }
        f4633 = null;
        f4634 = null;
        f4637 = null;
        f4638 = null;
        f4635 = null;
    }
}
