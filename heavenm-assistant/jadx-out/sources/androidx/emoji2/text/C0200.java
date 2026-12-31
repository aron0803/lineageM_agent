package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0200 {

    /* JADX INFO: renamed from: androidx.emoji2.text.㭈$ᡋ, reason: contains not printable characters */
    public static class C0201 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final long f917;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final long f918;

        public C0201(long j, long j2) {
            this.f918 = j;
            this.f917 = j2;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public long m905() {
            return this.f918;
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.㭈$ⰼ, reason: contains not printable characters */
    public interface InterfaceC0202 {
        long getPosition();

        int readUnsignedShort();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        long mo906();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        int mo907();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo908(int i);
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.㭈$Ⲩ, reason: contains not printable characters */
    public static class C0203 implements androidx.emoji2.text.C0200.InterfaceC0202 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.nio.ByteBuffer f919;

        public C0203(java.nio.ByteBuffer byteBuffer) {
            this.f919 = byteBuffer;
            byteBuffer.order(java.nio.ByteOrder.BIG_ENDIAN);
        }

        @Override // androidx.emoji2.text.C0200.InterfaceC0202
        public long getPosition() {
            return this.f919.position();
        }

        @Override // androidx.emoji2.text.C0200.InterfaceC0202
        public int readUnsignedShort() {
            return androidx.emoji2.text.C0200.m904(this.f919.getShort());
        }

        @Override // androidx.emoji2.text.C0200.InterfaceC0202
        /* JADX INFO: renamed from: ᡋ */
        public long mo906() {
            return androidx.emoji2.text.C0200.m902(this.f919.getInt());
        }

        @Override // androidx.emoji2.text.C0200.InterfaceC0202
        /* JADX INFO: renamed from: ⰼ */
        public int mo907() {
            return this.f919.getInt();
        }

        @Override // androidx.emoji2.text.C0200.InterfaceC0202
        /* JADX INFO: renamed from: Ⲩ */
        public void mo908(int i) {
            java.nio.ByteBuffer byteBuffer = this.f919;
            byteBuffer.position(byteBuffer.position() + i);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p097.C2020 m901(java.nio.ByteBuffer byteBuffer) {
        java.nio.ByteBuffer byteBufferDuplicate = byteBuffer.duplicate();
        byteBufferDuplicate.position((int) m903(new androidx.emoji2.text.C0200.C0203(byteBufferDuplicate)).m905());
        return p097.C2020.m7313(byteBufferDuplicate);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static long m902(int i) {
        return ((long) i) & 4294967295L;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static androidx.emoji2.text.C0200.C0201 m903(androidx.emoji2.text.C0200.InterfaceC0202 interfaceC0202) throws java.io.IOException {
        long jMo906;
        interfaceC0202.mo908(4);
        int unsignedShort = interfaceC0202.readUnsignedShort();
        if (unsignedShort > 100) {
            throw new java.io.IOException("Cannot read metadata.");
        }
        interfaceC0202.mo908(6);
        int i = 0;
        while (true) {
            if (i >= unsignedShort) {
                jMo906 = -1;
                break;
            }
            int iMo907 = interfaceC0202.mo907();
            interfaceC0202.mo908(4);
            jMo906 = interfaceC0202.mo906();
            interfaceC0202.mo908(4);
            if (1835365473 == iMo907) {
                break;
            }
            i++;
        }
        if (jMo906 != -1) {
            interfaceC0202.mo908((int) (jMo906 - interfaceC0202.getPosition()));
            interfaceC0202.mo908(12);
            long jMo907 = interfaceC0202.mo906();
            for (int i2 = 0; i2 < jMo907; i2++) {
                int iMo908 = interfaceC0202.mo907();
                long jMo908 = interfaceC0202.mo906();
                long jMo909 = interfaceC0202.mo906();
                if (1164798569 == iMo908 || 1701669481 == iMo908) {
                    return new androidx.emoji2.text.C0200.C0201(jMo908 + jMo906, jMo909);
                }
            }
        }
        throw new java.io.IOException("Cannot read metadata.");
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m904(short s) {
        return s & 65535;
    }
}
