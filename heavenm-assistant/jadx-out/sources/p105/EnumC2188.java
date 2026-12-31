package p105;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: renamed from: 㠇.ⲏ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class EnumC2188 implements p105.InterfaceC2167 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.EnumC2188 f10348;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p105.EnumC2188 f10349;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final /* synthetic */ p105.EnumC2188[] f10350;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p105.EnumC2188 f10351;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p105.EnumC2188 f10352;

    /* JADX INFO: renamed from: 㠇.ⲏ$Ⲩ, reason: contains not printable characters */
    public final enum C2191 extends p105.EnumC2188 {
        public C2191(java.lang.String str, int i) {
            super(str, i, null);
        }

        @Override // p105.InterfaceC2167
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Double mo7892(p054.C1325 c1325) {
            return java.lang.Double.valueOf(c1325.m6105());
        }
    }

    static {
        p105.EnumC2188.C2191 c2191 = new p105.EnumC2188.C2191("DOUBLE", 0);
        f10348 = c2191;
        p105.EnumC2188 enumC2188 = new p105.EnumC2188("LAZILY_PARSED_NUMBER", 1) { // from class: 㠇.ⲏ.ᡋ
            {
                p105.EnumC2188.C2191 c2192 = null;
            }

            @Override // p105.InterfaceC2167
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.Number mo7892(p054.C1325 c1325) {
                return new p059.C1399(c1325.m6087());
            }
        };
        f10349 = enumC2188;
        p105.EnumC2188 enumC2189 = new p105.EnumC2188("LONG_OR_DOUBLE", 2) { // from class: 㠇.ⲏ.ⰼ
            {
                p105.EnumC2188.C2191 c2192 = null;
            }

            @Override // p105.InterfaceC2167
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.Number mo7892(p054.C1325 c1325) throws java.io.IOException {
                java.lang.String strM6087 = c1325.m6087();
                if (strM6087.indexOf(46) >= 0) {
                    return m7934(strM6087, c1325);
                }
                try {
                    return java.lang.Long.valueOf(java.lang.Long.parseLong(strM6087));
                } catch (java.lang.NumberFormatException unused) {
                    return m7934(strM6087, c1325);
                }
            }

            /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
            public final java.lang.Number m7934(java.lang.String str, p054.C1325 c1325) throws p054.C1327 {
                try {
                    java.lang.Double dValueOf = java.lang.Double.valueOf(str);
                    if (dValueOf.isInfinite() || dValueOf.isNaN()) {
                        if (!c1325.m6102()) {
                            throw new p054.C1327("JSON forbids NaN and infinities: " + dValueOf + "; at path " + c1325.m6111());
                        }
                    }
                    return dValueOf;
                } catch (java.lang.NumberFormatException e) {
                    throw new p105.C2168("Cannot parse " + str + "; at path " + c1325.m6111(), e);
                }
            }
        };
        f10351 = enumC2189;
        p105.EnumC2188 enumC21810 = new p105.EnumC2188("BIG_DECIMAL", 3) { // from class: 㠇.ⲏ.㷘
            {
                p105.EnumC2188.C2191 c2192 = null;
            }

            @Override // p105.InterfaceC2167
            /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public java.math.BigDecimal mo7892(p054.C1325 c1325) throws java.io.IOException {
                java.lang.String strM6087 = c1325.m6087();
                try {
                    return p059.C1367.m6217(strM6087);
                } catch (java.lang.NumberFormatException e) {
                    throw new p105.C2168("Cannot parse " + strM6087 + "; at path " + c1325.m6111(), e);
                }
            }
        };
        f10352 = enumC21810;
        f10350 = new p105.EnumC2188[]{c2191, enumC2188, enumC2189, enumC21810};
    }

    public EnumC2188(java.lang.String str, int i) {
        super(str, i);
    }

    public static p105.EnumC2188 valueOf(java.lang.String str) {
        return (p105.EnumC2188) java.lang.Enum.valueOf(p105.EnumC2188.class, str);
    }

    public static p105.EnumC2188[] values() {
        return (p105.EnumC2188[]) f10350.clone();
    }

    public /* synthetic */ EnumC2188(java.lang.String str, int i, p105.EnumC2188.C2191 c2191) {
        this(str, i);
    }
}
