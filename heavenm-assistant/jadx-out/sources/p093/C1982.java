package p093;

/* JADX INFO: renamed from: 㔋.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1982 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p093.C1982 f9627;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.String f9628;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final p093.C1982 f9629;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p093.InterfaceC1975 f9630;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.String f9631;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f9632;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p093.InterfaceC1975 f9633;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean f9634;

    /* JADX INFO: renamed from: 㔋.Ⲩ$ᡋ, reason: contains not printable characters */
    public static class C1983 {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static final byte[] f9635 = new byte[1792];

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final boolean f9636;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f9637;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.CharSequence f9638;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f9639;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public char f9640;

        static {
            for (int i = 0; i < 1792; i++) {
                f9635[i] = java.lang.Character.getDirectionality(i);
            }
        }

        public C1983(java.lang.CharSequence charSequence, boolean z) {
            this.f9638 = charSequence;
            this.f9636 = z;
            this.f9637 = charSequence.length();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static byte m7199(char c) {
            return c < 1792 ? f9635[c] : java.lang.Character.getDirectionality(c);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final byte m7200() {
            char cCharAt;
            int i = this.f9639;
            while (true) {
                int i2 = this.f9639;
                if (i2 <= 0) {
                    break;
                }
                java.lang.CharSequence charSequence = this.f9638;
                int i3 = i2 - 1;
                this.f9639 = i3;
                char cCharAt2 = charSequence.charAt(i3);
                this.f9640 = cCharAt2;
                if (cCharAt2 == '<') {
                    return (byte) 12;
                }
                if (cCharAt2 == '>') {
                    break;
                }
                if (cCharAt2 == '\"' || cCharAt2 == '\'') {
                    do {
                        int i4 = this.f9639;
                        if (i4 <= 0) {
                            break;
                        }
                        java.lang.CharSequence charSequence2 = this.f9638;
                        int i5 = i4 - 1;
                        this.f9639 = i5;
                        cCharAt = charSequence2.charAt(i5);
                        this.f9640 = cCharAt;
                    } while (cCharAt != cCharAt2);
                }
            }
            this.f9639 = i;
            this.f9640 = '>';
            return (byte) 13;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final byte m7201() {
            char cCharAt;
            int i = this.f9639;
            while (true) {
                int i2 = this.f9639;
                if (i2 >= this.f9637) {
                    this.f9639 = i;
                    this.f9640 = '<';
                    return (byte) 13;
                }
                java.lang.CharSequence charSequence = this.f9638;
                this.f9639 = i2 + 1;
                char cCharAt2 = charSequence.charAt(i2);
                this.f9640 = cCharAt2;
                if (cCharAt2 == '>') {
                    return (byte) 12;
                }
                if (cCharAt2 == '\"' || cCharAt2 == '\'') {
                    do {
                        int i3 = this.f9639;
                        if (i3 >= this.f9637) {
                            break;
                        }
                        java.lang.CharSequence charSequence2 = this.f9638;
                        this.f9639 = i3 + 1;
                        cCharAt = charSequence2.charAt(i3);
                        this.f9640 = cCharAt;
                    } while (cCharAt != cCharAt2);
                }
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public byte m7202() {
            char cCharAt = this.f9638.charAt(this.f9639);
            this.f9640 = cCharAt;
            if (java.lang.Character.isHighSurrogate(cCharAt)) {
                int iCodePointAt = java.lang.Character.codePointAt(this.f9638, this.f9639);
                this.f9639 += java.lang.Character.charCount(iCodePointAt);
                return java.lang.Character.getDirectionality(iCodePointAt);
            }
            this.f9639++;
            byte bM7199 = m7199(this.f9640);
            if (!this.f9636) {
                return bM7199;
            }
            char c = this.f9640;
            if (c == '<') {
                return m7201();
            }
            return c == '&' ? m7205() : bM7199;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final byte m7203() {
            char cCharAt;
            int i = this.f9639;
            do {
                int i2 = this.f9639;
                if (i2 <= 0) {
                    break;
                }
                java.lang.CharSequence charSequence = this.f9638;
                int i3 = i2 - 1;
                this.f9639 = i3;
                cCharAt = charSequence.charAt(i3);
                this.f9640 = cCharAt;
                if (cCharAt == '&') {
                    return (byte) 12;
                }
            } while (cCharAt != ';');
            this.f9639 = i;
            this.f9640 = ';';
            return (byte) 13;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public byte m7204() {
            char cCharAt = this.f9638.charAt(this.f9639 - 1);
            this.f9640 = cCharAt;
            if (java.lang.Character.isLowSurrogate(cCharAt)) {
                int iCodePointBefore = java.lang.Character.codePointBefore(this.f9638, this.f9639);
                this.f9639 -= java.lang.Character.charCount(iCodePointBefore);
                return java.lang.Character.getDirectionality(iCodePointBefore);
            }
            this.f9639--;
            byte bM7199 = m7199(this.f9640);
            if (!this.f9636) {
                return bM7199;
            }
            char c = this.f9640;
            if (c == '>') {
                return m7200();
            }
            return c == ';' ? m7203() : bM7199;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final byte m7205() {
            char cCharAt;
            do {
                int i = this.f9639;
                if (i >= this.f9637) {
                    return (byte) 12;
                }
                java.lang.CharSequence charSequence = this.f9638;
                this.f9639 = i + 1;
                cCharAt = charSequence.charAt(i);
                this.f9640 = cCharAt;
            } while (cCharAt != ';');
            return (byte) 12;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m7206() {
            this.f9639 = 0;
            int i = 0;
            int i2 = 0;
            int i3 = 0;
            while (this.f9639 < this.f9637 && i == 0) {
                byte bM7202 = m7202();
                if (bM7202 != 0) {
                    if (bM7202 == 1 || bM7202 == 2) {
                        if (i3 == 0) {
                            return 1;
                        }
                    } else if (bM7202 != 9) {
                        switch (bM7202) {
                            case 14:
                            case 15:
                                i3++;
                                i2 = -1;
                                continue;
                            case 16:
                            case 17:
                                i3++;
                                i2 = 1;
                                continue;
                            case 18:
                                i3--;
                                i2 = 0;
                                continue;
                        }
                    }
                } else if (i3 == 0) {
                    return -1;
                }
                i = i3;
            }
            if (i == 0) {
                return 0;
            }
            if (i2 != 0) {
                return i2;
            }
            while (this.f9639 > 0) {
                switch (m7204()) {
                    case 14:
                    case 15:
                        if (i == i3) {
                            return -1;
                        }
                        break;
                    case 16:
                    case 17:
                        if (i == i3) {
                            return 1;
                        }
                        break;
                    case 18:
                        i3++;
                        continue;
                    default:
                        continue;
                }
                i3--;
            }
            return 0;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int m7207() {
            this.f9639 = this.f9637;
            int i = 0;
            while (true) {
                int i2 = i;
                while (this.f9639 > 0) {
                    byte bM7204 = m7204();
                    if (bM7204 == 0) {
                        if (i == 0) {
                            return -1;
                        }
                        if (i2 == 0) {
                        }
                    } else if (bM7204 == 1 || bM7204 == 2) {
                        if (i == 0) {
                            return 1;
                        }
                        if (i2 == 0) {
                        }
                    } else if (bM7204 != 9) {
                        switch (bM7204) {
                            case 14:
                            case 15:
                                if (i2 == i) {
                                    return -1;
                                }
                                i--;
                                break;
                            case 16:
                            case 17:
                                if (i2 == i) {
                                    return 1;
                                }
                                i--;
                                break;
                            case 18:
                                i++;
                                break;
                            default:
                                if (i2 != 0) {
                                }
                                break;
                        }
                    } else {
                        continue;
                    }
                }
                return 0;
            }
        }
    }

    /* JADX INFO: renamed from: 㔋.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static final class C1984 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f9641;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p093.InterfaceC1975 f9642;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f9643;

        public C1984() {
            m7209(p093.C1982.m7191(java.util.Locale.getDefault()));
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static p093.C1982 m7208(boolean z) {
            return z ? p093.C1982.f9627 : p093.C1982.f9629;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final void m7209(boolean z) {
            this.f9643 = z;
            this.f9642 = p093.C1982.f9630;
            this.f9641 = 2;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p093.C1982 m7210() {
            return (this.f9641 == 2 && this.f9642 == p093.C1982.f9630) ? m7208(this.f9643) : new p093.C1982(this.f9643, this.f9641, this.f9642);
        }
    }

    static {
        p093.InterfaceC1975 interfaceC1975 = p093.C1985.f9645;
        f9630 = interfaceC1975;
        f9631 = java.lang.Character.toString((char) 8206);
        f9628 = java.lang.Character.toString((char) 8207);
        f9629 = new p093.C1982(false, 2, interfaceC1975);
        f9627 = new p093.C1982(true, 2, interfaceC1975);
    }

    public C1982(boolean z, int i, p093.InterfaceC1975 interfaceC1975) {
        this.f9634 = z;
        this.f9632 = i;
        this.f9633 = interfaceC1975;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m7188(java.lang.CharSequence charSequence) {
        return new p093.C1982.C1983(charSequence, false).m7207();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p093.C1982 m7189() {
        return new p093.C1982.C1984().m7210();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m7190(java.lang.CharSequence charSequence) {
        return new p093.C1982.C1983(charSequence, false).m7206();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m7191(java.util.Locale locale) {
        return p093.C1992.m7216(locale) == 1;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.CharSequence m7192(java.lang.CharSequence charSequence) {
        return m7193(charSequence, this.f9633, true);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.CharSequence m7193(java.lang.CharSequence charSequence, p093.InterfaceC1975 interfaceC1975, boolean z) {
        if (charSequence == null) {
            return null;
        }
        boolean zIsRtl = interfaceC1975.isRtl(charSequence, 0, charSequence.length());
        android.text.SpannableStringBuilder spannableStringBuilder = new android.text.SpannableStringBuilder();
        if (m7197() && z) {
            spannableStringBuilder.append((java.lang.CharSequence) m7195(charSequence, zIsRtl ? p093.C1985.f9644 : p093.C1985.f9647));
        }
        if (zIsRtl != this.f9634) {
            spannableStringBuilder.append(zIsRtl ? (char) 8235 : (char) 8234);
            spannableStringBuilder.append(charSequence);
            spannableStringBuilder.append((char) 8236);
        } else {
            spannableStringBuilder.append(charSequence);
        }
        if (z) {
            spannableStringBuilder.append((java.lang.CharSequence) m7194(charSequence, zIsRtl ? p093.C1985.f9644 : p093.C1985.f9647));
        }
        return spannableStringBuilder;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.String m7194(java.lang.CharSequence charSequence, p093.InterfaceC1975 interfaceC1975) {
        boolean zIsRtl = interfaceC1975.isRtl(charSequence, 0, charSequence.length());
        if (!this.f9634 && (zIsRtl || m7188(charSequence) == 1)) {
            return f9631;
        }
        if (this.f9634) {
            return (!zIsRtl || m7188(charSequence) == -1) ? f9628 : "";
        }
        return "";
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.String m7195(java.lang.CharSequence charSequence, p093.InterfaceC1975 interfaceC1975) {
        boolean zIsRtl = interfaceC1975.isRtl(charSequence, 0, charSequence.length());
        if (!this.f9634 && (zIsRtl || m7190(charSequence) == 1)) {
            return f9631;
        }
        if (this.f9634) {
            return (!zIsRtl || m7190(charSequence) == -1) ? f9628 : "";
        }
        return "";
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String m7196(java.lang.String str, p093.InterfaceC1975 interfaceC1975, boolean z) {
        if (str == null) {
            return null;
        }
        return m7193(str, interfaceC1975, z).toString();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m7197() {
        return (this.f9632 & 2) != 0;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String m7198(java.lang.String str) {
        return m7196(str, this.f9633, true);
    }
}
