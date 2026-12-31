package p093;

/* JADX INFO: renamed from: 㔋.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1985 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9645;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9646;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9648;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9649;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9647 = new p093.C1985.C1991(null, false);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9644 = new p093.C1985.C1991(null, true);

    /* JADX INFO: renamed from: 㔋.わ$ᡋ, reason: contains not printable characters */
    public static class C1986 implements p093.C1985.InterfaceC1987 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final p093.C1985.C1986 f9650 = new p093.C1985.C1986();

        @Override // p093.C1985.InterfaceC1987
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int mo7213(java.lang.CharSequence charSequence, int i, int i2) {
            int i3 = i2 + i;
            int iM7211 = 2;
            while (i < i3 && iM7211 == 2) {
                iM7211 = p093.C1985.m7211(java.lang.Character.getDirectionality(charSequence.charAt(i)));
                i++;
            }
            return iM7211;
        }
    }

    /* JADX INFO: renamed from: 㔋.わ$ⰼ, reason: contains not printable characters */
    public interface InterfaceC1987 {
        /* JADX INFO: renamed from: Ⲩ */
        int mo7213(java.lang.CharSequence charSequence, int i, int i2);
    }

    /* JADX INFO: renamed from: 㔋.わ$ⱍ, reason: contains not printable characters */
    public static class C1988 extends p093.C1985.AbstractC1990 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final p093.C1985.C1988 f9651 = new p093.C1985.C1988();

        public C1988() {
            super(null);
        }

        @Override // p093.C1985.AbstractC1990
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean mo7214() {
            return p093.C1992.m7216(java.util.Locale.getDefault()) == 1;
        }
    }

    /* JADX INFO: renamed from: 㔋.わ$Ⲩ, reason: contains not printable characters */
    public static class C1989 implements p093.C1985.InterfaceC1987 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final p093.C1985.C1989 f9652 = new p093.C1985.C1989(true);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final boolean f9653;

        public C1989(boolean z) {
            this.f9653 = z;
        }

        @Override // p093.C1985.InterfaceC1987
        /* JADX INFO: renamed from: Ⲩ */
        public int mo7213(java.lang.CharSequence charSequence, int i, int i2) {
            int i3 = i2 + i;
            boolean z = false;
            while (i < i3) {
                int iM7212 = p093.C1985.m7212(java.lang.Character.getDirectionality(charSequence.charAt(i)));
                if (iM7212 != 0) {
                    if (iM7212 != 1) {
                        continue;
                    } else if (!this.f9653) {
                        return 1;
                    }
                    i++;
                    z = z;
                } else if (this.f9653) {
                    return 0;
                }
                z = true;
                i++;
                z = z;
            }
            if (z) {
                return this.f9653 ? 1 : 0;
            }
            return 2;
        }
    }

    /* JADX INFO: renamed from: 㔋.わ$㷘, reason: contains not printable characters */
    public static abstract class AbstractC1990 implements p093.InterfaceC1975 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p093.C1985.InterfaceC1987 f9654;

        public AbstractC1990(p093.C1985.InterfaceC1987 interfaceC1987) {
            this.f9654 = interfaceC1987;
        }

        @Override // p093.InterfaceC1975
        public boolean isRtl(java.lang.CharSequence charSequence, int i, int i2) {
            if (charSequence == null || i < 0 || i2 < 0 || charSequence.length() - i2 < i) {
                throw new java.lang.IllegalArgumentException();
            }
            return this.f9654 == null ? mo7214() : m7215(charSequence, i, i2);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final boolean m7215(java.lang.CharSequence charSequence, int i, int i2) {
            int iMo7213 = this.f9654.mo7213(charSequence, i, i2);
            if (iMo7213 == 0) {
                return true;
            }
            if (iMo7213 != 1) {
                return mo7214();
            }
            return false;
        }

        /* JADX INFO: renamed from: Ⲩ */
        public abstract boolean mo7214();
    }

    /* JADX INFO: renamed from: 㔋.わ$䊌, reason: contains not printable characters */
    public static class C1991 extends p093.C1985.AbstractC1990 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final boolean f9655;

        public C1991(p093.C1985.InterfaceC1987 interfaceC1987, boolean z) {
            super(interfaceC1987);
            this.f9655 = z;
        }

        @Override // p093.C1985.AbstractC1990
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo7214() {
            return this.f9655;
        }
    }

    static {
        p093.C1985.C1986 c1986 = p093.C1985.C1986.f9650;
        f9645 = new p093.C1985.C1991(c1986, false);
        f9648 = new p093.C1985.C1991(c1986, true);
        f9649 = new p093.C1985.C1991(p093.C1985.C1989.f9652, false);
        f9646 = p093.C1985.C1988.f9651;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m7211(int i) {
        if (i != 0) {
            if (i == 1 || i == 2) {
                return 0;
            }
            switch (i) {
                case 14:
                case 15:
                    break;
                case 16:
                case 17:
                    return 0;
                default:
                    return 2;
            }
        }
        return 1;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m7212(int i) {
        if (i != 0) {
            return (i == 1 || i == 2) ? 0 : 2;
        }
        return 1;
    }
}
