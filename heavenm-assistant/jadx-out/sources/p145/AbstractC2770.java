package p145;

/* JADX INFO: renamed from: 䊋.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2770 implements java.io.Serializable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f11837;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11828 = new p145.AbstractC2770.C2771("eras", (byte) 1);

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11832 = new p145.AbstractC2770.C2771("centuries", (byte) 2);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11836 = new p145.AbstractC2770.C2771("weekyears", (byte) 3);

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11829 = new p145.AbstractC2770.C2771("years", (byte) 4);

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11830 = new p145.AbstractC2770.C2771("months", (byte) 5);

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11825 = new p145.AbstractC2770.C2771("weeks", (byte) 6);

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11826 = new p145.AbstractC2770.C2771("days", (byte) 7);

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11834 = new p145.AbstractC2770.C2771("halfdays", (byte) 8);

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11831 = new p145.AbstractC2770.C2771("hours", (byte) 9);

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11833 = new p145.AbstractC2770.C2771("minutes", (byte) 10);

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11835 = new p145.AbstractC2770.C2771("seconds", (byte) 11);

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static final p145.AbstractC2770 f11827 = new p145.AbstractC2770.C2771("millis", (byte) 12);

    /* JADX INFO: renamed from: 䊋.ᜩ$Ⲩ, reason: contains not printable characters */
    public static class C2771 extends p145.AbstractC2770 {

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public final byte f11838;

        public C2771(java.lang.String str, byte b) {
            super(str);
            this.f11838 = b;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof p145.AbstractC2770.C2771) && this.f11838 == ((p145.AbstractC2770.C2771) obj).f11838;
        }

        public int hashCode() {
            return 1 << this.f11838;
        }

        @Override // p145.AbstractC2770
        /* JADX INFO: renamed from: 㷘 */
        public p145.AbstractC2765 mo9822(p145.AbstractC2778 abstractC2778) {
            p145.AbstractC2778 abstractC2778M9836 = p145.C2775.m9836(abstractC2778);
            switch (this.f11838) {
                case 1:
                    return abstractC2778M9836.mo5394();
                case 2:
                    return abstractC2778M9836.mo5380();
                case 3:
                    return abstractC2778M9836.mo5371();
                case 4:
                    return abstractC2778M9836.mo5376();
                case 5:
                    return abstractC2778M9836.mo5363();
                case 6:
                    return abstractC2778M9836.mo5392();
                case 7:
                    return abstractC2778M9836.mo5362();
                case 8:
                    return abstractC2778M9836.mo5373();
                case 9:
                    return abstractC2778M9836.mo5393();
                case 10:
                    return abstractC2778M9836.mo5379();
                case 11:
                    return abstractC2778M9836.mo5391();
                case 12:
                    return abstractC2778M9836.mo5365();
                default:
                    throw new java.lang.InternalError();
            }
        }
    }

    public AbstractC2770(java.lang.String str) {
        this.f11837 = str;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9810() {
        return f11827;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9811() {
        return f11833;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9812() {
        return f11829;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9813() {
        return f11826;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9814() {
        return f11828;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9815() {
        return f11834;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p145.AbstractC2770 m9816() {
        return f11832;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p145.AbstractC2770 m9817() {
        return f11831;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p145.AbstractC2770 m9818() {
        return f11835;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static p145.AbstractC2770 m9819() {
        return f11825;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static p145.AbstractC2770 m9820() {
        return f11830;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static p145.AbstractC2770 m9821() {
        return f11836;
    }

    public java.lang.String toString() {
        return m9823();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public abstract p145.AbstractC2765 mo9822(p145.AbstractC2778 abstractC2778);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m9823() {
        return this.f11837;
    }
}
