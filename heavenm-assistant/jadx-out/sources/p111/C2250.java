package p111;

/* JADX INFO: renamed from: 㪕.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2250 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.Object f10494;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Object> f10495 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㪕.ⰼ$Խ, reason: contains not printable characters */
    public static class C2251 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.String f10496;

        public C2251(java.lang.String str) {
            this.f10496 = str;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            appendable.append(this.f10496);
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int mo8143() {
            return this.f10496.length();
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            return p111.C2250.m8088(charSequence, i, this.f10496) ? i + this.f10496.length() : ~i;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            appendable.append(this.f10496);
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10496.length();
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$ᜩ, reason: contains not printable characters */
    public static class C2252 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static java.util.Map<java.util.Locale, java.util.Map<p145.AbstractC2783, java.lang.Object[]>> f10497 = new java.util.concurrent.ConcurrentHashMap();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p145.AbstractC2783 f10498;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final boolean f10499;

        public C2252(p145.AbstractC2783 abstractC2783, boolean z) {
            this.f10498 = abstractC2783;
            this.f10499 = z;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            try {
                appendable.append(m8146(j, abstractC2778, locale));
            } catch (java.lang.RuntimeException unused) {
                appendable.append((char) 65533);
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return mo8067();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.String m8145(p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
            if (!interfaceC2786.mo9827(this.f10498)) {
                return "�";
            }
            p145.AbstractC2774 abstractC2774Mo9893 = this.f10498.mo9893(interfaceC2786.getChronology());
            return this.f10499 ? abstractC2774Mo9893.mo5728(interfaceC2786, locale) : abstractC2774Mo9893.mo5723(interfaceC2786, locale);
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            int iIntValue;
            java.util.Map concurrentHashMap;
            java.util.Locale localeM8250 = c2274.m8250();
            java.util.Map<p145.AbstractC2783, java.lang.Object[]> concurrentHashMap2 = f10497.get(localeM8250);
            if (concurrentHashMap2 == null) {
                concurrentHashMap2 = new java.util.concurrent.ConcurrentHashMap<>();
                f10497.put(localeM8250, concurrentHashMap2);
            }
            java.lang.Object[] objArr = concurrentHashMap2.get(this.f10498);
            if (objArr == null) {
                concurrentHashMap = new java.util.concurrent.ConcurrentHashMap(32);
                p145.C2768.C2769 c2769M9808 = new p145.C2768(0L, p145.AbstractC2779.f11846).m9808(this.f10498);
                int iM5747 = c2769M9808.m5747();
                int iM5738 = c2769M9808.m5738();
                if (iM5738 - iM5747 > 32) {
                    return ~i;
                }
                iIntValue = c2769M9808.m5744(localeM8250);
                while (iM5747 <= iM5738) {
                    c2769M9808.m9809(iM5747);
                    java.lang.String strM5740 = c2769M9808.m5740(localeM8250);
                    java.lang.Boolean bool = java.lang.Boolean.TRUE;
                    concurrentHashMap.put(strM5740, bool);
                    concurrentHashMap.put(c2769M9808.m5740(localeM8250).toLowerCase(localeM8250), bool);
                    concurrentHashMap.put(c2769M9808.m5740(localeM8250).toUpperCase(localeM8250), bool);
                    concurrentHashMap.put(c2769M9808.m5741(localeM8250), bool);
                    concurrentHashMap.put(c2769M9808.m5741(localeM8250).toLowerCase(localeM8250), bool);
                    concurrentHashMap.put(c2769M9808.m5741(localeM8250).toUpperCase(localeM8250), bool);
                    iM5747++;
                }
                if ("en".equals(localeM8250.getLanguage()) && this.f10498 == p145.AbstractC2783.m9884()) {
                    java.lang.Boolean bool2 = java.lang.Boolean.TRUE;
                    concurrentHashMap.put("BCE", bool2);
                    concurrentHashMap.put("bce", bool2);
                    concurrentHashMap.put("CE", bool2);
                    concurrentHashMap.put("ce", bool2);
                    iIntValue = 3;
                }
                concurrentHashMap2.put(this.f10498, new java.lang.Object[]{concurrentHashMap, java.lang.Integer.valueOf(iIntValue)});
            } else {
                java.util.Map map = (java.util.Map) objArr[0];
                iIntValue = ((java.lang.Integer) objArr[1]).intValue();
                concurrentHashMap = map;
            }
            for (int iMin = java.lang.Math.min(charSequence.length(), iIntValue + i); iMin > i; iMin--) {
                java.lang.String string = charSequence.subSequence(i, iMin).toString();
                if (concurrentHashMap.containsKey(string)) {
                    c2274.m8254(this.f10498, string, localeM8250);
                    return iMin;
                }
            }
            return ~i;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.String m8146(long j, p145.AbstractC2778 abstractC2778, java.util.Locale locale) {
            p145.AbstractC2774 abstractC2774Mo9893 = this.f10498.mo9893(abstractC2778);
            return this.f10499 ? abstractC2774Mo9893.mo5450(j, locale) : abstractC2774Mo9893.mo5449(j, locale);
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            try {
                appendable.append(m8145(interfaceC2786, locale));
            } catch (java.lang.RuntimeException unused) {
                appendable.append((char) 65533);
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10499 ? 6 : 20;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$ᠰ, reason: contains not printable characters */
    public static class C2253 extends p111.C2250.AbstractC2256 {
        public C2253(p145.AbstractC2783 abstractC2783, int i, boolean z) {
            super(abstractC2783, i, z);
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            try {
                p111.C2248.m8069(appendable, this.f10504.mo9893(abstractC2778).mo5327(j));
            } catch (java.lang.RuntimeException unused) {
                appendable.append((char) 65533);
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            if (!interfaceC2786.mo9827(this.f10504)) {
                appendable.append((char) 65533);
                return;
            }
            try {
                p111.C2248.m8069(appendable, interfaceC2786.mo9828(this.f10504));
            } catch (java.lang.RuntimeException unused) {
                appendable.append((char) 65533);
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10505;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$ᡋ, reason: contains not printable characters */
    public static class C2254 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p111.InterfaceC2273[] f10500;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p111.InterfaceC2268[] f10501;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f10502;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int f10503;

        public C2254(java.util.List<java.lang.Object> list) {
            java.util.ArrayList arrayList = new java.util.ArrayList();
            java.util.ArrayList arrayList2 = new java.util.ArrayList();
            m8148(list, arrayList, arrayList2);
            if (arrayList.contains(null) || arrayList.isEmpty()) {
                this.f10500 = null;
                this.f10502 = 0;
            } else {
                int size = arrayList.size();
                this.f10500 = new p111.InterfaceC2273[size];
                int iMo8067 = 0;
                for (int i = 0; i < size; i++) {
                    p111.InterfaceC2273 interfaceC2273 = (p111.InterfaceC2273) arrayList.get(i);
                    iMo8067 += interfaceC2273.mo8067();
                    this.f10500[i] = interfaceC2273;
                }
                this.f10502 = iMo8067;
            }
            if (arrayList2.contains(null) || arrayList2.isEmpty()) {
                this.f10501 = null;
                this.f10503 = 0;
                return;
            }
            int size2 = arrayList2.size();
            this.f10501 = new p111.InterfaceC2268[size2];
            int iMo8143 = 0;
            for (int i2 = 0; i2 < size2; i2++) {
                p111.InterfaceC2268 interfaceC2268 = (p111.InterfaceC2268) arrayList2.get(i2);
                iMo8143 += interfaceC2268.mo8143();
                this.f10501[i2] = interfaceC2268;
            }
            this.f10503 = iMo8143;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) {
            p111.InterfaceC2273[] interfaceC2273Arr = this.f10500;
            if (interfaceC2273Arr == null) {
                throw new java.lang.UnsupportedOperationException();
            }
            java.util.Locale locale2 = locale == null ? java.util.Locale.getDefault() : locale;
            for (p111.InterfaceC2273 interfaceC2273 : interfaceC2273Arr) {
                interfaceC2273.mo8065(appendable, j, abstractC2778, i, abstractC2779, locale2);
            }
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public boolean m8147() {
            return this.f10500 != null;
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return this.f10503;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final void m8148(java.util.List<java.lang.Object> list, java.util.List<java.lang.Object> list2, java.util.List<java.lang.Object> list3) {
            int size = list.size();
            for (int i = 0; i < size; i += 2) {
                java.lang.Object obj = list.get(i);
                if (obj instanceof p111.C2250.C2254) {
                    m8149(list2, ((p111.C2250.C2254) obj).f10500);
                } else {
                    list2.add(obj);
                }
                java.lang.Object obj2 = list.get(i + 1);
                if (obj2 instanceof p111.C2250.C2254) {
                    m8149(list3, ((p111.C2250.C2254) obj2).f10501);
                } else {
                    list3.add(obj2);
                }
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            p111.InterfaceC2268[] interfaceC2268Arr = this.f10501;
            if (interfaceC2268Arr == null) {
                throw new java.lang.UnsupportedOperationException();
            }
            int length = interfaceC2268Arr.length;
            for (int i2 = 0; i2 < length && i >= 0; i2++) {
                i = interfaceC2268Arr[i2].mo8144(c2274, charSequence, i);
            }
            return i;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m8149(java.util.List<java.lang.Object> list, java.lang.Object[] objArr) {
            if (objArr != null) {
                for (java.lang.Object obj : objArr) {
                    list.add(obj);
                }
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
            p111.InterfaceC2273[] interfaceC2273Arr = this.f10500;
            if (interfaceC2273Arr == null) {
                throw new java.lang.UnsupportedOperationException();
            }
            if (locale == null) {
                locale = java.util.Locale.getDefault();
            }
            for (p111.InterfaceC2273 interfaceC2273 : interfaceC2273Arr) {
                interfaceC2273.mo8066(appendable, interfaceC2786, locale);
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean m8150() {
            return this.f10501 != null;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10502;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$ⰼ, reason: contains not printable characters */
    public static class C2255 extends p111.C2250.C2258 {
        public C2255(p145.AbstractC2783 abstractC2783, int i, boolean z) {
            super(abstractC2783, i, z, i);
        }

        @Override // p111.C2250.AbstractC2256, p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            int i2;
            char cCharAt;
            int iMo8144 = super.mo8144(c2274, charSequence, i);
            if (iMo8144 < 0 || iMo8144 == (i2 = this.f10505 + i)) {
                return iMo8144;
            }
            if (this.f10506 && ((cCharAt = charSequence.charAt(i)) == '-' || cCharAt == '+')) {
                i2++;
            }
            if (iMo8144 > i2) {
                return ~(i2 + 1);
            }
            return iMo8144 < i2 ? ~iMo8144 : iMo8144;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$ⱍ, reason: contains not printable characters */
    public static abstract class AbstractC2256 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p145.AbstractC2783 f10504;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f10505;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f10506;

        public AbstractC2256(p145.AbstractC2783 abstractC2783, int i, boolean z) {
            this.f10504 = abstractC2783;
            this.f10505 = i;
            this.f10506 = z;
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return this.f10505;
        }

        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            int i2;
            int i3;
            char cCharAt;
            int iMin = java.lang.Math.min(this.f10505, charSequence.length() - i);
            int i4 = 0;
            boolean z = false;
            boolean z2 = false;
            while (i4 < iMin) {
                int i5 = i + i4;
                char cCharAt2 = charSequence.charAt(i5);
                if (i4 == 0 && ((cCharAt2 == '-' || cCharAt2 == '+') && this.f10506)) {
                    boolean z3 = cCharAt2 == '-';
                    boolean z4 = cCharAt2 == '+';
                    int i6 = i4 + 1;
                    if (i6 >= iMin || (cCharAt = charSequence.charAt(i5 + 1)) < '0' || cCharAt > '9') {
                        boolean z5 = z3;
                        z2 = z4;
                        z = z5;
                        break;
                    }
                    iMin = java.lang.Math.min(iMin + 1, charSequence.length() - i);
                    boolean z6 = z3;
                    z2 = z4;
                    z = z6;
                    i4 = i6;
                } else {
                    if (cCharAt2 < '0' || cCharAt2 > '9') {
                        break;
                    }
                    i4++;
                }
            }
            if (i4 == 0) {
                return ~i;
            }
            if (i4 < 9) {
                int i7 = (z || z2) ? i + 1 : i;
                int i8 = i7 + 1;
                try {
                    int iCharAt = charSequence.charAt(i7) - '0';
                    i2 = i + i4;
                    while (i8 < i2) {
                        int i9 = (iCharAt << 3) + (iCharAt << 1);
                        int i10 = i8 + 1;
                        int iCharAt2 = (i9 + charSequence.charAt(i8)) - 48;
                        i8 = i10;
                        iCharAt = iCharAt2;
                    }
                    i3 = z ? -iCharAt : iCharAt;
                } catch (java.lang.StringIndexOutOfBoundsException unused) {
                    return ~i;
                }
            } else if (z2) {
                i2 = i + i4;
                i3 = java.lang.Integer.parseInt(charSequence.subSequence(i + 1, i2).toString());
            } else {
                int i11 = i + i4;
                i3 = java.lang.Integer.parseInt(charSequence.subSequence(i, i11).toString());
                i2 = i11;
            }
            c2274.m8253(this.f10504, i3);
            return i2;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C2257 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final char f10507;

        public C2257(char c) {
            this.f10507 = c;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            appendable.append(this.f10507);
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return 1;
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            char upperCase;
            char upperCase2;
            if (i >= charSequence.length()) {
                return ~i;
            }
            char cCharAt = charSequence.charAt(i);
            char c = this.f10507;
            return (cCharAt == c || (upperCase = java.lang.Character.toUpperCase(cCharAt)) == (upperCase2 = java.lang.Character.toUpperCase(c)) || java.lang.Character.toLowerCase(upperCase) == java.lang.Character.toLowerCase(upperCase2)) ? i + 1 : ~i;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            appendable.append(this.f10507);
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return 1;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$㫗, reason: contains not printable characters */
    public static class C2258 extends p111.C2250.AbstractC2256 {

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int f10508;

        public C2258(p145.AbstractC2783 abstractC2783, int i, boolean z, int i2) {
            super(abstractC2783, i, z);
            this.f10508 = i2;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            try {
                p111.C2248.m8070(appendable, this.f10504.mo9893(abstractC2778).mo5327(j), this.f10508);
            } catch (java.lang.RuntimeException unused) {
                p111.C2250.m8090(appendable, this.f10508);
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            if (!interfaceC2786.mo9827(this.f10504)) {
                p111.C2250.m8090(appendable, this.f10508);
                return;
            }
            try {
                p111.C2248.m8070(appendable, interfaceC2786.mo9828(this.f10504), this.f10508);
            } catch (java.lang.RuntimeException unused) {
                p111.C2250.m8090(appendable, this.f10508);
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10505;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$㷘, reason: contains not printable characters */
    public static class C2260 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p145.AbstractC2783 f10511;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f10512;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f10513;

        public C2260(p145.AbstractC2783 abstractC2783, int i, int i2) {
            this.f10511 = abstractC2783;
            i2 = i2 > 18 ? 18 : i2;
            this.f10512 = i;
            this.f10513 = i2;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            m8152(appendable, j, abstractC2778);
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return this.f10513;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m8152(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778) throws java.io.IOException {
            p145.AbstractC2774 abstractC2774Mo9893 = this.f10511.mo9893(abstractC2778);
            int i = this.f10512;
            try {
                long jMo5330 = abstractC2774Mo9893.mo5330(j);
                if (jMo5330 != 0) {
                    long[] jArrM8153 = m8153(jMo5330, abstractC2774Mo9893);
                    long j2 = jArrM8153[0];
                    int i2 = (int) jArrM8153[1];
                    java.lang.String string = (2147483647L & j2) == j2 ? java.lang.Integer.toString((int) j2) : java.lang.Long.toString(j2);
                    int length = string.length();
                    while (length < i2) {
                        appendable.append('0');
                        i--;
                        i2--;
                    }
                    if (i < i2) {
                        while (i < i2 && length > 1 && string.charAt(length - 1) == '0') {
                            i2--;
                            length--;
                        }
                        if (length < string.length()) {
                            for (int i3 = 0; i3 < length; i3++) {
                                appendable.append(string.charAt(i3));
                            }
                            return;
                        }
                    }
                    appendable.append(string);
                    return;
                }
                while (true) {
                    i--;
                    if (i < 0) {
                        return;
                    } else {
                        appendable.append('0');
                    }
                }
            } catch (java.lang.RuntimeException unused) {
                p111.C2250.m8090(appendable, i);
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            p145.AbstractC2774 abstractC2774Mo9893 = this.f10511.mo9893(c2274.m8259());
            int iMin = java.lang.Math.min(this.f10513, charSequence.length() - i);
            long jMo5444 = abstractC2774Mo9893.mo5447().mo5444() * 10;
            long j = 0;
            int i2 = 0;
            while (i2 < iMin) {
                char cCharAt = charSequence.charAt(i + i2);
                if (cCharAt < '0' || cCharAt > '9') {
                    break;
                }
                i2++;
                jMo5444 /= 10;
                j += ((long) (cCharAt - '0')) * jMo5444;
            }
            long j2 = j / 10;
            if (i2 == 0) {
                return ~i;
            }
            if (j2 > 2147483647L) {
                return ~i;
            }
            c2274.m8248(new p042.C1222(p145.AbstractC2783.m9871(), p042.C1215.f5166, abstractC2774Mo9893.mo5447()), (int) j2);
            return i + i2;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final long[] m8153(long j, p145.AbstractC2774 abstractC2774) {
            long j2;
            long jMo5444 = abstractC2774.mo5447().mo5444();
            int i = this.f10513;
            while (true) {
                switch (i) {
                    case 1:
                        j2 = 10;
                        break;
                    case 2:
                        j2 = 100;
                        break;
                    case 3:
                        j2 = 1000;
                        break;
                    case 4:
                        j2 = 10000;
                        break;
                    case 5:
                        j2 = 100000;
                        break;
                    case 6:
                        j2 = 1000000;
                        break;
                    case 7:
                        j2 = 10000000;
                        break;
                    case 8:
                        j2 = 100000000;
                        break;
                    case 9:
                        j2 = 1000000000;
                        break;
                    case 10:
                        j2 = 10000000000L;
                        break;
                    case 11:
                        j2 = 100000000000L;
                        break;
                    case 12:
                        j2 = 1000000000000L;
                        break;
                    case 13:
                        j2 = 10000000000000L;
                        break;
                    case 14:
                        j2 = 100000000000000L;
                        break;
                    case 15:
                        j2 = 1000000000000000L;
                        break;
                    case 16:
                        j2 = 10000000000000000L;
                        break;
                    case 17:
                        j2 = 100000000000000000L;
                        break;
                    case 18:
                        j2 = 1000000000000000000L;
                        break;
                    default:
                        j2 = 1;
                        break;
                }
                if ((jMo5444 * j2) / j2 == jMo5444) {
                    return new long[]{(j * j2) / jMo5444, i};
                }
                i--;
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            m8152(appendable, interfaceC2786.getChronology().mo5366(interfaceC2786, 0L), interfaceC2786.getChronology());
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10513;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$䆛, reason: contains not printable characters */
    public static class C2263 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p145.AbstractC2783 f10526;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f10527;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f10528;

        public C2263(p145.AbstractC2783 abstractC2783, int i, boolean z) {
            this.f10526 = abstractC2783;
            this.f10527 = i;
            this.f10528 = z;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            int iM8156 = m8156(j, abstractC2778);
            if (iM8156 >= 0) {
                p111.C2248.m8070(appendable, iM8156, 2);
            } else {
                appendable.append((char) 65533);
                appendable.append((char) 65533);
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return this.f10528 ? 4 : 2;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int m8155(p145.InterfaceC2786 interfaceC2786) {
            if (!interfaceC2786.mo9827(this.f10526)) {
                return -1;
            }
            try {
                int iMo9828 = interfaceC2786.mo9828(this.f10526);
                if (iMo9828 < 0) {
                    iMo9828 = -iMo9828;
                }
                return iMo9828 % 100;
            } catch (java.lang.RuntimeException unused) {
                return -1;
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            int i2;
            int i3;
            int length = charSequence.length() - i;
            if (this.f10528) {
                int i4 = 0;
                boolean z = false;
                boolean z2 = false;
                while (i4 < length) {
                    char cCharAt = charSequence.charAt(i + i4);
                    if (i4 == 0 && (cCharAt == '-' || cCharAt == '+')) {
                        z2 = cCharAt == '-';
                        if (z2) {
                            i4++;
                        } else {
                            i++;
                            length--;
                        }
                        z = true;
                    } else {
                        if (cCharAt < '0' || cCharAt > '9') {
                            break;
                        }
                        i4++;
                    }
                }
                if (i4 == 0) {
                    return ~i;
                }
                if (z || i4 != 2) {
                    if (i4 >= 9) {
                        i2 = i4 + i;
                        i3 = java.lang.Integer.parseInt(charSequence.subSequence(i, i2).toString());
                    } else {
                        int i5 = z2 ? i + 1 : i;
                        int i6 = i5 + 1;
                        try {
                            int iCharAt = charSequence.charAt(i5) - '0';
                            i2 = i4 + i;
                            while (i6 < i2) {
                                int iCharAt2 = (((iCharAt << 3) + (iCharAt << 1)) + charSequence.charAt(i6)) - 48;
                                i6++;
                                iCharAt = iCharAt2;
                            }
                            i3 = z2 ? -iCharAt : iCharAt;
                        } catch (java.lang.StringIndexOutOfBoundsException unused) {
                            return ~i;
                        }
                    }
                    c2274.m8253(this.f10526, i3);
                    return i2;
                }
            } else if (java.lang.Math.min(2, length) < 2) {
                return ~i;
            }
            char cCharAt2 = charSequence.charAt(i);
            if (cCharAt2 < '0' || cCharAt2 > '9') {
                return ~i;
            }
            int i7 = cCharAt2 - '0';
            char cCharAt3 = charSequence.charAt(i + 1);
            if (cCharAt3 < '0' || cCharAt3 > '9') {
                return ~i;
            }
            int i8 = (((i7 << 3) + (i7 << 1)) + cCharAt3) - 48;
            int iIntValue = this.f10527;
            if (c2274.m8249() != null) {
                iIntValue = c2274.m8249().intValue();
            }
            int i9 = iIntValue - 50;
            int i10 = i9 >= 0 ? i9 % 100 : ((iIntValue - 49) % 100) + 99;
            c2274.m8253(this.f10526, i8 + ((i9 + (i8 < i10 ? 100 : 0)) - i10));
            return i + 2;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int m8156(long j, p145.AbstractC2778 abstractC2778) {
            try {
                int iMo5327 = this.f10526.mo9893(abstractC2778).mo5327(j);
                if (iMo5327 < 0) {
                    iMo5327 = -iMo5327;
                }
                return iMo5327 % 100;
            } catch (java.lang.RuntimeException unused) {
                return -1;
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) throws java.io.IOException {
            int iM8155 = m8155(interfaceC2786);
            if (iM8155 >= 0) {
                p111.C2248.m8070(appendable, iM8155, 2);
            } else {
                appendable.append((char) 65533);
                appendable.append((char) 65533);
            }
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return 2;
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$䊌, reason: contains not printable characters */
    public static class C2264 implements p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p111.InterfaceC2268[] f10529;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f10530;

        public C2264(p111.InterfaceC2268[] interfaceC2268Arr) {
            int iMo8143;
            this.f10529 = interfaceC2268Arr;
            int length = interfaceC2268Arr.length;
            int i = 0;
            while (true) {
                length--;
                if (length < 0) {
                    this.f10530 = i;
                    return;
                }
                p111.InterfaceC2268 interfaceC2268 = interfaceC2268Arr[length];
                if (interfaceC2268 != null && (iMo8143 = interfaceC2268.mo8143()) > i) {
                    i = iMo8143;
                }
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return this.f10530;
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            int i2;
            int i3;
            p111.InterfaceC2268[] interfaceC2268Arr = this.f10529;
            int length = interfaceC2268Arr.length;
            java.lang.Object objM8255 = c2274.m8255();
            boolean z = false;
            java.lang.Object objM8256 = null;
            int i4 = i;
            int i5 = i4;
            for (int i6 = 0; i6 < length; i6++) {
                p111.InterfaceC2268 interfaceC2268 = interfaceC2268Arr[i6];
                if (interfaceC2268 == null) {
                    if (i4 > i) {
                        z = true;
                        break;
                    }
                    return i;
                }
                int iMo8144 = interfaceC2268.mo8144(c2274, charSequence, i);
                if (iMo8144 >= i) {
                    if (iMo8144 <= i4) {
                        continue;
                    } else {
                        if (iMo8144 >= charSequence.length() || (i3 = i6 + 1) >= length || interfaceC2268Arr[i3] == null) {
                            return iMo8144;
                        }
                        objM8256 = c2274.m8255();
                        i4 = iMo8144;
                    }
                } else if (iMo8144 < 0 && (i2 = ~iMo8144) > i5) {
                    i5 = i2;
                }
                c2274.m8258(objM8255);
            }
            if (i4 <= i && (i4 != i || !z)) {
                return ~i5;
            }
            if (objM8256 != null) {
                c2274.m8258(objM8256);
            }
            return i4;
        }
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public static boolean m8088(java.lang.CharSequence charSequence, int i, java.lang.String str) {
        char upperCase;
        char upperCase2;
        int length = str.length();
        if (charSequence.length() - i < length) {
            return false;
        }
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = charSequence.charAt(i + i2);
            char cCharAt2 = str.charAt(i2);
            if (cCharAt != cCharAt2 && (upperCase = java.lang.Character.toUpperCase(cCharAt)) != (upperCase2 = java.lang.Character.toUpperCase(cCharAt2)) && java.lang.Character.toLowerCase(upperCase) != java.lang.Character.toLowerCase(upperCase2)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public static boolean m8089(java.lang.CharSequence charSequence, int i, java.lang.String str) {
        int length = str.length();
        if (charSequence.length() - i < length) {
            return false;
        }
        for (int i2 = 0; i2 < length; i2++) {
            if (charSequence.charAt(i + i2) != str.charAt(i2)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public static void m8090(java.lang.Appendable appendable, int i) throws java.io.IOException {
        while (true) {
            i--;
            if (i < 0) {
                return;
            } else {
                appendable.append((char) 65533);
            }
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public p111.C2250 m8091(int i) {
        return m8108(p145.AbstractC2783.m9872(), i, 2);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p111.C2250 m8092(int i) {
        return m8108(p145.AbstractC2783.m9878(), i, 2);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public p111.C2250 m8093(java.lang.String str) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("Literal must not be null");
        }
        int length = str.length();
        if (length != 0) {
            return length != 1 ? m8132(new p111.C2250.C2251(str)) : m8132(new p111.C2250.C2257(str.charAt(0)));
        }
        return this;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final void m8094(p111.InterfaceC2269 interfaceC2269) {
        if (interfaceC2269 == null) {
            throw new java.lang.IllegalArgumentException("No parser supplied");
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p111.C2250 m8095(p145.AbstractC2783 abstractC2783, int i) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("Field type must not be null");
        }
        if (i > 0) {
            return m8132(new p111.C2250.C2255(abstractC2783, i, false));
        }
        throw new java.lang.IllegalArgumentException("Illegal number of digits: " + i);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public p111.C2250 m8096(int i) {
        return m8108(p145.AbstractC2783.m9877(), i, 2);
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public p111.C2250 m8097(int i, boolean z) {
        return m8132(new p111.C2250.C2263(p145.AbstractC2783.m9870(), i, z));
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p111.C2250 m8098(int i, int i2) {
        return m8138(p145.AbstractC2783.m9889(), i, i2);
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public p111.C2250 m8099() {
        return m8105(p145.AbstractC2783.m9882());
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public p111.C2250 m8100(java.lang.String str, java.lang.String str2, boolean z, int i, int i2) {
        return m8132(new p111.C2250.C2261(str, str2, z, i, i2));
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public p111.C2250 m8101(char c) {
        return m8132(new p111.C2250.C2257(c));
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public p111.C2250 m8102(java.lang.String str, boolean z, int i, int i2) {
        return m8132(new p111.C2250.C2261(str, str, z, i, i2));
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final boolean m8103(java.lang.Object obj) {
        if (!(obj instanceof p111.InterfaceC2268)) {
            return false;
        }
        if (obj instanceof p111.C2250.C2254) {
            return ((p111.C2250.C2254) obj).m8150();
        }
        return true;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p111.C2250 m8104() {
        return m8105(p145.AbstractC2783.m9884());
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public p111.C2250 m8105(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 != null) {
            return m8132(new p111.C2250.C2252(abstractC2783, false));
        }
        throw new java.lang.IllegalArgumentException("Field type must not be null");
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p111.C2250 m8106(int i) {
        return m8108(p145.AbstractC2783.m9886(), i, 2);
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final java.lang.Object m8107() {
        java.lang.Object c2254 = this.f10494;
        if (c2254 == null) {
            if (this.f10495.size() == 2) {
                java.lang.Object obj = this.f10495.get(0);
                java.lang.Object obj2 = this.f10495.get(1);
                if (obj == null) {
                    c2254 = obj2;
                } else if (obj == obj2 || obj2 == null) {
                    c2254 = obj;
                }
            }
            if (c2254 == null) {
                c2254 = new p111.C2250.C2254(this.f10495);
            }
            this.f10494 = c2254;
        }
        return c2254;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p111.C2250 m8108(p145.AbstractC2783 abstractC2783, int i, int i2) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("Field type must not be null");
        }
        if (i2 < i) {
            i2 = i;
        }
        if (i < 0 || i2 <= 0) {
            throw new java.lang.IllegalArgumentException();
        }
        return i <= 1 ? m8132(new p111.C2250.C2253(abstractC2783, i2, false)) : m8132(new p111.C2250.C2258(abstractC2783, i2, false, i));
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p111.C2250 m8109(p111.InterfaceC2269 interfaceC2269) {
        m8094(interfaceC2269);
        return m8142(null, p111.C2265.m8157(interfaceC2269));
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final void m8110(p111.InterfaceC2267 interfaceC2267) {
        if (interfaceC2267 == null) {
            throw new java.lang.IllegalArgumentException("No printer supplied");
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public p111.C2250 m8111(int i, int i2) {
        return m8124(p145.AbstractC2783.m9870(), i, i2);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public p111.C2250 m8112() {
        return m8142(new p111.C2250.C2259(0, null), null);
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final boolean m8113(java.lang.Object obj) {
        if (!(obj instanceof p111.InterfaceC2273)) {
            return false;
        }
        if (obj instanceof p111.C2250.C2254) {
            return ((p111.C2250.C2254) obj).m8147();
        }
        return true;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public p111.C2250 m8114(int i) {
        return m8108(p145.AbstractC2783.m9889(), i, 2);
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public p111.C2250 m8115(int i, boolean z) {
        return m8132(new p111.C2250.C2263(p145.AbstractC2783.m9880(), i, z));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p111.C2250 m8116(p111.InterfaceC2267 interfaceC2267, p111.InterfaceC2269[] interfaceC2269Arr) {
        if (interfaceC2267 != null) {
            m8110(interfaceC2267);
        }
        if (interfaceC2269Arr == null) {
            throw new java.lang.IllegalArgumentException("No parsers supplied");
        }
        int length = interfaceC2269Arr.length;
        int i = 0;
        if (length == 1) {
            if (interfaceC2269Arr[0] != null) {
                return m8142(p111.C2247.m8064(interfaceC2267), p111.C2265.m8157(interfaceC2269Arr[0]));
            }
            throw new java.lang.IllegalArgumentException("No parser supplied");
        }
        p111.InterfaceC2268[] interfaceC2268Arr = new p111.InterfaceC2268[length];
        while (i < length - 1) {
            p111.InterfaceC2268 interfaceC2268M8157 = p111.C2265.m8157(interfaceC2269Arr[i]);
            interfaceC2268Arr[i] = interfaceC2268M8157;
            if (interfaceC2268M8157 == null) {
                throw new java.lang.IllegalArgumentException("Incomplete parser array");
            }
            i++;
        }
        interfaceC2268Arr[i] = p111.C2265.m8157(interfaceC2269Arr[i]);
        return m8142(p111.C2247.m8064(interfaceC2267), new p111.C2250.C2264(interfaceC2268Arr));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p111.C2250 m8117(int i, int i2) {
        return m8124(p145.AbstractC2783.m9881(), i, i2);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public p111.C2250 m8118(int i) {
        return m8108(p145.AbstractC2783.m9875(), i, 2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p111.C2250 m8119(p111.C2249 c2249) {
        if (c2249 != null) {
            return m8142(c2249.m8078(), c2249.m8077());
        }
        throw new java.lang.IllegalArgumentException("No formatter supplied");
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public p111.InterfaceC2269 m8120() {
        java.lang.Object objM8107 = m8107();
        if (m8103(objM8107)) {
            return p111.C2270.m8165((p111.InterfaceC2268) objM8107);
        }
        throw new java.lang.UnsupportedOperationException("Parsing is not supported");
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p111.C2250 m8121(int i, int i2) {
        return m8138(p145.AbstractC2783.m9888(), i, i2);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public p111.C2250 m8122(p111.InterfaceC2269 interfaceC2269) {
        m8094(interfaceC2269);
        return m8142(null, new p111.C2250.C2264(new p111.InterfaceC2268[]{p111.C2265.m8157(interfaceC2269), null}));
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public p111.C2250 m8123(java.util.Map<java.lang.String, p145.AbstractC2779> map) {
        p111.C2250.C2259 c2259 = new p111.C2250.C2259(1, map);
        return m8142(c2259, c2259);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public p111.C2250 m8124(p145.AbstractC2783 abstractC2783, int i, int i2) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("Field type must not be null");
        }
        if (i2 < i) {
            i2 = i;
        }
        if (i < 0 || i2 <= 0) {
            throw new java.lang.IllegalArgumentException();
        }
        return i <= 1 ? m8132(new p111.C2250.C2253(abstractC2783, i2, true)) : m8132(new p111.C2250.C2258(abstractC2783, i2, true, i));
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public p111.C2249 m8125() {
        java.lang.Object objM8107 = m8107();
        p111.InterfaceC2273 interfaceC2273 = m8113(objM8107) ? (p111.InterfaceC2273) objM8107 : null;
        p111.InterfaceC2268 interfaceC2268 = m8103(objM8107) ? (p111.InterfaceC2268) objM8107 : null;
        if (interfaceC2273 == null && interfaceC2268 == null) {
            throw new java.lang.UnsupportedOperationException("Both printing and parsing not supported");
        }
        return new p111.C2249(interfaceC2273, interfaceC2268);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p111.C2250 m8126(int i, int i2) {
        return m8138(p145.AbstractC2783.m9883(), i, i2);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public p111.C2250 m8127() {
        p111.C2250.EnumC2262 enumC2262 = p111.C2250.EnumC2262.INSTANCE;
        return m8142(enumC2262, enumC2262);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p111.C2250 m8128(int i) {
        return m8108(p145.AbstractC2783.m9876(), i, 2);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public p111.C2250 m8129() {
        return m8105(p145.AbstractC2783.m9887());
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p111.C2250 m8130() {
        return m8131(p145.AbstractC2783.m9891());
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public p111.C2250 m8131(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 != null) {
            return m8132(new p111.C2250.C2252(abstractC2783, true));
        }
        throw new java.lang.IllegalArgumentException("Field type must not be null");
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p111.C2250 m8132(java.lang.Object obj) {
        this.f10494 = null;
        this.f10495.add(obj);
        this.f10495.add(obj);
        return this;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public p111.C2250 m8133(int i, int i2) {
        return m8108(p145.AbstractC2783.m9890(), i, i2);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public p111.C2250 m8134() {
        return m8131(p145.AbstractC2783.m9882());
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p111.C2250 m8135() {
        return m8105(p145.AbstractC2783.m9891());
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public p111.C2250 m8136(int i) {
        return m8108(p145.AbstractC2783.m9885(), i, 2);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public p111.C2250 m8137(int i, int i2) {
        return m8124(p145.AbstractC2783.m9880(), i, i2);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p111.C2250 m8138(p145.AbstractC2783 abstractC2783, int i, int i2) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("Field type must not be null");
        }
        if (i2 < i) {
            i2 = i;
        }
        if (i < 0 || i2 <= 0) {
            throw new java.lang.IllegalArgumentException();
        }
        return m8132(new p111.C2250.C2260(abstractC2783, i, i2));
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p111.C2250 m8139(int i) {
        return m8108(p145.AbstractC2783.m9891(), i, 1);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p111.C2250 m8140(int i) {
        return m8108(p145.AbstractC2783.m9879(), i, 3);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public p111.C2250 m8141(int i) {
        return m8108(p145.AbstractC2783.m9882(), i, 2);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p111.C2250 m8142(p111.InterfaceC2273 interfaceC2273, p111.InterfaceC2268 interfaceC2268) {
        this.f10494 = null;
        this.f10495.add(interfaceC2273);
        this.f10495.add(interfaceC2268);
        return this;
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$㭈, reason: contains not printable characters */
    public static class C2259 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.Map<java.lang.String, p145.AbstractC2779> f10509;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f10510;

        public C2259(int i, java.util.Map<java.lang.String, p145.AbstractC2779> map) {
            this.f10510 = i;
            this.f10509 = map;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            appendable.append(m8151(j - ((long) i), abstractC2779, locale));
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return this.f10510 == 1 ? 4 : 20;
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            java.util.Map<java.lang.String, p145.AbstractC2779> mapM9841 = this.f10509;
            if (mapM9841 == null) {
                mapM9841 = p145.C2775.m9841();
            }
            java.lang.String str = null;
            for (java.lang.String str2 : mapM9841.keySet()) {
                if (p111.C2250.m8089(charSequence, i, str2) && (str == null || str2.length() > str.length())) {
                    str = str2;
                }
            }
            if (str == null) {
                return ~i;
            }
            c2274.m8252(mapM9841.get(str));
            return i + str.length();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.String m8151(long j, p145.AbstractC2779 abstractC2779, java.util.Locale locale) {
            if (abstractC2779 == null) {
                return "";
            }
            int i = this.f10510;
            if (i != 0) {
                return i != 1 ? "" : abstractC2779.m9862(j, locale);
            }
            return abstractC2779.m9858(j, locale);
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return this.f10510 == 1 ? 4 : 20;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$㿊, reason: contains not printable characters */
    public static class C2261 implements p111.InterfaceC2273, p111.InterfaceC2268 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.String f10514;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.String f10515;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final int f10516;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f10517;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int f10518;

        public C2261(java.lang.String str, java.lang.String str2, boolean z, int i, int i2) {
            this.f10514 = str;
            this.f10515 = str2;
            this.f10517 = z;
            if (i <= 0 || i2 < i) {
                throw new java.lang.IllegalArgumentException();
            }
            if (i > 4) {
                i = 4;
                i2 = 4;
            }
            this.f10518 = i;
            this.f10516 = i2;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            java.lang.String str;
            if (abstractC2779 == null) {
                return;
            }
            if (i == 0 && (str = this.f10514) != null) {
                appendable.append(str);
                return;
            }
            if (i >= 0) {
                appendable.append('+');
            } else {
                appendable.append('-');
                i = -i;
            }
            int i2 = i / 3600000;
            p111.C2248.m8070(appendable, i2, 2);
            if (this.f10516 == 1) {
                return;
            }
            int i3 = i - (i2 * 3600000);
            if (i3 != 0 || this.f10518 > 1) {
                int i4 = i3 / 60000;
                if (this.f10517) {
                    appendable.append(':');
                }
                p111.C2248.m8070(appendable, i4, 2);
                if (this.f10516 == 2) {
                    return;
                }
                int i5 = i3 - (i4 * 60000);
                if (i5 != 0 || this.f10518 > 2) {
                    int i6 = i5 / 1000;
                    if (this.f10517) {
                        appendable.append(':');
                    }
                    p111.C2248.m8070(appendable, i6, 2);
                    if (this.f10516 == 3) {
                        return;
                    }
                    int i7 = i5 - (i6 * 1000);
                    if (i7 != 0 || this.f10518 > 3) {
                        if (this.f10517) {
                            appendable.append('.');
                        }
                        p111.C2248.m8070(appendable, i7, 3);
                    }
                }
            }
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return mo8067();
        }

        /* JADX WARN: Code duplicated, block: B:60:0x00ad  */
        /* JADX WARN: Code duplicated, block: B:82:0x00e8  */
        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            boolean z;
            char cCharAt;
            boolean z2 = false;
            int length = charSequence.length() - i;
            java.lang.String str = this.f10515;
            if (str != null) {
                if (str.length() == 0) {
                    if (length <= 0 || ((cCharAt = charSequence.charAt(i)) != '-' && cCharAt != '+')) {
                        c2274.m8251(0);
                        return i;
                    }
                } else if (p111.C2250.m8088(charSequence, i, this.f10515)) {
                    c2274.m8251(0);
                    return i + this.f10515.length();
                }
            }
            if (length <= 1) {
                return ~i;
            }
            char cCharAt2 = charSequence.charAt(i);
            if (cCharAt2 == '-') {
                z = true;
            } else {
                if (cCharAt2 != '+') {
                    return ~i;
                }
                z = false;
            }
            int i2 = i + 1;
            if (m8154(charSequence, i2, 2) < 2) {
                return ~i2;
            }
            int iM8072 = p111.C2248.m8072(charSequence, i2);
            if (iM8072 > 23) {
                return ~i2;
            }
            int iCharAt = iM8072 * 3600000;
            int i3 = length - 3;
            int i4 = i + 3;
            if (i3 > 0) {
                char cCharAt3 = charSequence.charAt(i4);
                if (cCharAt3 == ':') {
                    i3 = length - 4;
                    i4 = i + 4;
                    z2 = true;
                } else if (cCharAt3 >= '0' && cCharAt3 <= '9') {
                }
                int iM8154 = m8154(charSequence, i4, 2);
                if (iM8154 != 0 || z2) {
                    if (iM8154 < 2) {
                        return ~i4;
                    }
                    int iM8073 = p111.C2248.m8072(charSequence, i4);
                    if (iM8073 > 59) {
                        return ~i4;
                    }
                    iCharAt += iM8073 * 60000;
                    int i5 = i3 - 2;
                    int i6 = i4 + 2;
                    if (i5 > 0) {
                        if (!z2) {
                            i4 = i6;
                        } else if (charSequence.charAt(i6) != ':') {
                            i4 = i6;
                        } else {
                            i5 = i3 - 3;
                            i4 += 3;
                        }
                        int iM8155 = m8154(charSequence, i4, 2);
                        if (iM8155 != 0 || z2) {
                            if (iM8155 < 2) {
                                return ~i4;
                            }
                            int iM8074 = p111.C2248.m8072(charSequence, i4);
                            if (iM8074 > 59) {
                                return ~i4;
                            }
                            iCharAt += iM8074 * 1000;
                            int i7 = i4 + 2;
                            if (i5 - 2 > 0) {
                                if (!z2) {
                                    i4 = i7;
                                } else if (charSequence.charAt(i7) == '.' || charSequence.charAt(i7) == ',') {
                                    i4 += 3;
                                } else {
                                    i4 = i7;
                                }
                                int iM8156 = m8154(charSequence, i4, 3);
                                if (iM8156 != 0 || z2) {
                                    if (iM8156 < 1) {
                                        return ~i4;
                                    }
                                    int i8 = i4 + 1;
                                    iCharAt += (charSequence.charAt(i4) - '0') * 100;
                                    if (iM8156 > 1) {
                                        int i9 = i4 + 2;
                                        iCharAt += (charSequence.charAt(i8) - '0') * 10;
                                        if (iM8156 > 2) {
                                            i4 += 3;
                                            iCharAt += charSequence.charAt(i9) - '0';
                                        } else {
                                            i4 = i9;
                                        }
                                    } else {
                                        i4 = i8;
                                    }
                                }
                            } else {
                                i4 = i7;
                            }
                        }
                    } else {
                        i4 = i6;
                    }
                }
            }
            if (z) {
                iCharAt = -iCharAt;
            }
            c2274.m8251(java.lang.Integer.valueOf(iCharAt));
            return i4;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int m8154(java.lang.CharSequence charSequence, int i, int i2) {
            int i3 = 0;
            for (int iMin = java.lang.Math.min(charSequence.length() - i, i2); iMin > 0; iMin--) {
                char cCharAt = charSequence.charAt(i + i3);
                if (cCharAt < '0' || cCharAt > '9') {
                    break;
                }
                i3++;
            }
            return i3;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            int i = this.f10518;
            int i2 = (i + 1) << 1;
            if (this.f10517) {
                i2 += i - 1;
            }
            java.lang.String str = this.f10514;
            return (str == null || str.length() <= i2) ? i2 : this.f10514.length();
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        }
    }

    /* JADX INFO: renamed from: 㪕.ⰼ$䅮, reason: contains not printable characters */
    public enum EnumC2262 implements p111.InterfaceC2273, p111.InterfaceC2268 {
        INSTANCE;


        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static final java.util.List<java.lang.String> f10521;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static final int f10522;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static final int f10523;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static final java.util.Map<java.lang.String, java.util.List<java.lang.String>> f10524;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static final java.util.List<java.lang.String> f10525 = new java.util.ArrayList();

        static {
            java.util.ArrayList arrayList = new java.util.ArrayList(p145.AbstractC2779.m9846());
            f10521 = arrayList;
            java.util.Collections.sort(arrayList);
            f10524 = new java.util.HashMap();
            int size = arrayList.size();
            int iMax = 0;
            int iMax2 = 0;
            int i = 0;
            while (i < size) {
                java.lang.Object obj = arrayList.get(i);
                i++;
                java.lang.String str = (java.lang.String) obj;
                int iIndexOf = str.indexOf(47);
                if (iIndexOf >= 0) {
                    iIndexOf = iIndexOf < str.length() ? iIndexOf + 1 : iIndexOf;
                    iMax2 = java.lang.Math.max(iMax2, iIndexOf);
                    java.lang.String strSubstring = str.substring(0, iIndexOf + 1);
                    java.lang.String strSubstring2 = str.substring(iIndexOf);
                    java.util.Map<java.lang.String, java.util.List<java.lang.String>> map = f10524;
                    if (!map.containsKey(strSubstring)) {
                        map.put(strSubstring, new java.util.ArrayList());
                    }
                    map.get(strSubstring).add(strSubstring2);
                } else {
                    f10525.add(str);
                }
                iMax = java.lang.Math.max(iMax, str.length());
            }
            f10522 = iMax;
            f10523 = iMax2;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: Խ */
        public void mo8065(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778, int i, p145.AbstractC2779 abstractC2779, java.util.Locale locale) throws java.io.IOException {
            appendable.append(abstractC2779 != null ? abstractC2779.m9860() : "");
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ᡋ */
        public int mo8143() {
            return f10522;
        }

        @Override // p111.InterfaceC2268
        /* JADX INFO: renamed from: ⱍ */
        public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
            java.lang.String string;
            int length;
            java.util.List<java.lang.String> list = f10525;
            int length2 = charSequence.length();
            int iMin = java.lang.Math.min(length2, f10523 + i);
            int i2 = i;
            while (true) {
                if (i2 >= iMin) {
                    string = "";
                    length = i;
                    break;
                }
                if (charSequence.charAt(i2) == '/') {
                    int i3 = i2 + 1;
                    string = charSequence.subSequence(i, i3).toString();
                    length = string.length() + i;
                    list = f10524.get(i2 < length2 - 1 ? string + charSequence.charAt(i3) : string);
                    if (list != null) {
                        break;
                    }
                    return ~i;
                }
                i2++;
            }
            java.lang.String str = null;
            for (int i4 = 0; i4 < list.size(); i4++) {
                java.lang.String str2 = list.get(i4);
                if (p111.C2250.m8089(charSequence, length, str2) && (str == null || str2.length() > str.length())) {
                    str = str2;
                }
            }
            if (str == null) {
                return ~i;
            }
            c2274.m8252(p145.AbstractC2779.m9849(string + str));
            return length + str.length();
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 䊌 */
        public int mo8067() {
            return f10522;
        }

        @Override // p111.InterfaceC2273
        /* JADX INFO: renamed from: 㫗 */
        public void mo8066(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        }
    }
}
