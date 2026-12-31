package p111;

/* JADX INFO: renamed from: 㪕.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2274 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.Integer f10594;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.Integer f10595;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final long f10596;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.Locale f10597;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.Integer f10598;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p145.AbstractC2778 f10599;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p145.AbstractC2779 f10600;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f10601;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f10602;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f10603;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p111.C2274.C2276[] f10604;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.Object f10605;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p145.AbstractC2779 f10606;

    /* JADX INFO: renamed from: 㪕.䊌$ᡋ, reason: contains not printable characters */
    public class C2275 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.Integer f10607;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p111.C2274.C2276[] f10608;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p145.AbstractC2779 f10609;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f10610;

        public C2275() {
            this.f10609 = p111.C2274.this.f10600;
            this.f10607 = p111.C2274.this.f10594;
            this.f10608 = p111.C2274.this.f10604;
            this.f10610 = p111.C2274.this.f10601;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m8260(p111.C2274 c2274) {
            if (c2274 != p111.C2274.this) {
                return false;
            }
            c2274.f10600 = this.f10609;
            c2274.f10594 = this.f10607;
            c2274.f10604 = this.f10608;
            if (this.f10610 < c2274.f10601) {
                c2274.f10603 = true;
            }
            c2274.f10601 = this.f10610;
            return true;
        }
    }

    /* JADX INFO: renamed from: 㪕.䊌$Ⲩ, reason: contains not printable characters */
    public static class C2276 implements java.lang.Comparable<p111.C2274.C2276> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p145.AbstractC2774 f10612;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f10613;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.String f10614;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public java.util.Locale f10615;

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int compareTo(p111.C2274.C2276 c2276) {
            p145.AbstractC2774 abstractC2774 = c2276.f10612;
            int iM8245 = p111.C2274.m8245(this.f10612.mo5326(), abstractC2774.mo5326());
            return iM8245 != 0 ? iM8245 : p111.C2274.m8245(this.f10612.mo5447(), abstractC2774.mo5447());
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void m8262(p145.AbstractC2774 abstractC2774, java.lang.String str, java.util.Locale locale) {
            this.f10612 = abstractC2774;
            this.f10613 = 0;
            this.f10614 = str;
            this.f10615 = locale;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public long m8263(long j, boolean z) {
            java.lang.String str = this.f10614;
            long jMo5457 = str == null ? this.f10612.mo5457(j, this.f10613) : this.f10612.mo5429(j, str, this.f10615);
            return z ? this.f10612.mo5328(jMo5457) : jMo5457;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m8264(p145.AbstractC2774 abstractC2774, int i) {
            this.f10612 = abstractC2774;
            this.f10613 = i;
            this.f10614 = null;
            this.f10615 = null;
        }
    }

    public C2274(long j, p145.AbstractC2778 abstractC2778, java.util.Locale locale, java.lang.Integer num, int i) {
        p145.AbstractC2778 abstractC2778M9836 = p145.C2775.m9836(abstractC2778);
        this.f10596 = j;
        p145.AbstractC2779 abstractC2779Mo5349 = abstractC2778M9836.mo5349();
        this.f10606 = abstractC2779Mo5349;
        this.f10599 = abstractC2778M9836.mo5347();
        this.f10597 = locale == null ? java.util.Locale.getDefault() : locale;
        this.f10602 = i;
        this.f10598 = num;
        this.f10600 = abstractC2779Mo5349;
        this.f10595 = num;
        this.f10604 = new p111.C2274.C2276[8];
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static void m8237(p111.C2274.C2276[] c2276Arr, int i) {
        if (i > 10) {
            java.util.Arrays.sort(c2276Arr, 0, i);
            return;
        }
        for (int i2 = 0; i2 < i; i2++) {
            for (int i3 = i2; i3 > 0; i3--) {
                int i4 = i3 - 1;
                if (c2276Arr[i4].compareTo(c2276Arr[i3]) <= 0) {
                    break;
                }
                p111.C2274.C2276 c2276 = c2276Arr[i3];
                c2276Arr[i3] = c2276Arr[i4];
                c2276Arr[i4] = c2276;
            }
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static int m8245(p145.AbstractC2765 abstractC2765, p145.AbstractC2765 abstractC2766) {
        if (abstractC2765 == null || !abstractC2765.mo5729()) {
            return (abstractC2766 == null || !abstractC2766.mo5729()) ? 0 : -1;
        }
        if (abstractC2766 == null || !abstractC2766.mo5729()) {
            return 1;
        }
        return -abstractC2765.compareTo(abstractC2766);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final p111.C2274.C2276 m8247() {
        p111.C2274.C2276[] c2276Arr = this.f10604;
        int i = this.f10601;
        if (i == c2276Arr.length || this.f10603) {
            p111.C2274.C2276[] c2276Arr2 = new p111.C2274.C2276[i == c2276Arr.length ? i * 2 : c2276Arr.length];
            java.lang.System.arraycopy(c2276Arr, 0, c2276Arr2, 0, i);
            this.f10604 = c2276Arr2;
            this.f10603 = false;
            c2276Arr = c2276Arr2;
        }
        this.f10605 = null;
        p111.C2274.C2276 c2276 = c2276Arr[i];
        if (c2276 == null) {
            c2276 = new p111.C2274.C2276();
            c2276Arr[i] = c2276;
        }
        this.f10601 = i + 1;
        return c2276;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m8248(p145.AbstractC2774 abstractC2774, int i) {
        m8247().m8264(abstractC2774, i);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.Integer m8249() {
        return this.f10595;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.util.Locale m8250() {
        return this.f10597;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m8251(java.lang.Integer num) {
        this.f10605 = null;
        this.f10594 = num;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m8252(p145.AbstractC2779 abstractC2779) {
        this.f10605 = null;
        this.f10600 = abstractC2779;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m8253(p145.AbstractC2783 abstractC2783, int i) {
        m8247().m8264(abstractC2783.mo9893(this.f10599), i);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m8254(p145.AbstractC2783 abstractC2783, java.lang.String str, java.util.Locale locale) {
        m8247().m8262(abstractC2783.mo9893(this.f10599), str, locale);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public java.lang.Object m8255() {
        if (this.f10605 == null) {
            this.f10605 = new p111.C2274.C2275();
        }
        return this.f10605;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public long m8256(boolean z, java.lang.CharSequence charSequence) {
        p111.C2274.C2276[] c2276Arr = this.f10604;
        int i = this.f10601;
        if (this.f10603) {
            c2276Arr = (p111.C2274.C2276[]) c2276Arr.clone();
            this.f10604 = c2276Arr;
            this.f10603 = false;
        }
        m8237(c2276Arr, i);
        if (i > 0) {
            p145.AbstractC2765 abstractC2765Mo9822 = p145.AbstractC2770.m9820().mo9822(this.f10599);
            p145.AbstractC2765 abstractC2765Mo9823 = p145.AbstractC2770.m9813().mo9822(this.f10599);
            p145.AbstractC2765 abstractC2765Mo5447 = c2276Arr[0].f10612.mo5447();
            if (m8245(abstractC2765Mo5447, abstractC2765Mo9822) >= 0 && m8245(abstractC2765Mo5447, abstractC2765Mo9823) <= 0) {
                m8253(p145.AbstractC2783.m9870(), this.f10602);
                return m8256(z, charSequence);
            }
        }
        long jM8263 = this.f10596;
        for (int i2 = 0; i2 < i; i2++) {
            try {
                jM8263 = c2276Arr[i2].m8263(jM8263, z);
            } catch (p145.C2787 e) {
                if (charSequence != null) {
                    e.m9898("Cannot parse \"" + ((java.lang.Object) charSequence) + '\"');
                }
                throw e;
            }
        }
        if (z) {
            int i3 = 0;
            while (i3 < i) {
                if (!c2276Arr[i3].f10612.mo5353()) {
                    jM8263 = c2276Arr[i3].m8263(jM8263, i3 == i + (-1));
                }
                i3++;
            }
        }
        java.lang.Integer num = this.f10594;
        if (num != null) {
            return jM8263 - ((long) num.intValue());
        }
        p145.AbstractC2779 abstractC2779 = this.f10600;
        if (abstractC2779 != null) {
            int iMo5809 = abstractC2779.mo5809(jM8263);
            jM8263 -= (long) iMo5809;
            if (iMo5809 != this.f10600.mo5786(jM8263)) {
                java.lang.String str = "Illegal instant due to time zone offset transition (" + this.f10600 + ')';
                if (charSequence != null) {
                    str = "Cannot parse \"" + ((java.lang.Object) charSequence) + "\": " + str;
                }
                throw new p145.C2782(str);
            }
        }
        return jM8263;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public long m8257(p111.InterfaceC2268 interfaceC2268, java.lang.CharSequence charSequence) {
        int iMo8144 = interfaceC2268.mo8144(this, charSequence, 0);
        if (iMo8144 < 0) {
            iMo8144 = ~iMo8144;
        } else if (iMo8144 >= charSequence.length()) {
            return m8256(true, charSequence);
        }
        throw new java.lang.IllegalArgumentException(p111.C2248.m8071(charSequence.toString(), iMo8144));
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m8258(java.lang.Object obj) {
        if (!(obj instanceof p111.C2274.C2275) || !((p111.C2274.C2275) obj).m8260(this)) {
            return false;
        }
        this.f10605 = obj;
        return true;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p145.AbstractC2778 m8259() {
        return this.f10599;
    }
}
