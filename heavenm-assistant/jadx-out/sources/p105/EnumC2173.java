package p105;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: renamed from: 㠇.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class EnumC2173 implements p105.InterfaceC2202 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p105.EnumC2173 f10304;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final /* synthetic */ p105.EnumC2173[] f10305;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.EnumC2173 f10306;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p105.EnumC2173 f10307;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p105.EnumC2173 f10308;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final p105.EnumC2173 f10309;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p105.EnumC2173 f10310;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p105.EnumC2173 f10311;

    /* JADX INFO: renamed from: 㠇.ⰼ$Ⲩ, reason: contains not printable characters */
    public final enum C2177 extends p105.EnumC2173 {
        public C2177(java.lang.String str, int i) {
            super(str, i, null);
        }

        @Override // p105.InterfaceC2202
        /* JADX INFO: renamed from: ᡋ */
        public java.lang.String mo7897(java.lang.reflect.Field field) {
            return field.getName();
        }
    }

    static {
        p105.EnumC2173.C2177 c2177 = new p105.EnumC2173.C2177("IDENTITY", 0);
        f10306 = c2177;
        p105.EnumC2173 enumC2173 = new p105.EnumC2173("UPPER_CAMEL_CASE", 1) { // from class: 㠇.ⰼ.ᡋ
            {
                p105.EnumC2173.C2177 c2178 = null;
            }

            @Override // p105.InterfaceC2202
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public java.lang.String mo7897(java.lang.reflect.Field field) {
                return p105.EnumC2173.m7895(field.getName());
            }
        };
        f10307 = enumC2173;
        p105.EnumC2173 enumC2174 = new p105.EnumC2173("UPPER_CAMEL_CASE_WITH_SPACES", 2) { // from class: 㠇.ⰼ.ⰼ
            {
                p105.EnumC2173.C2177 c2178 = null;
            }

            @Override // p105.InterfaceC2202
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.String mo7897(java.lang.reflect.Field field) {
                return p105.EnumC2173.m7895(p105.EnumC2173.m7896(field.getName(), ' '));
            }
        };
        f10310 = enumC2174;
        p105.EnumC2173 enumC2175 = new p105.EnumC2173("UPPER_CASE_WITH_UNDERSCORES", 3) { // from class: 㠇.ⰼ.㷘
            {
                p105.EnumC2173.C2177 c2178 = null;
            }

            @Override // p105.InterfaceC2202
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.String mo7897(java.lang.reflect.Field field) {
                return p105.EnumC2173.m7896(field.getName(), '_').toUpperCase(java.util.Locale.ENGLISH);
            }
        };
        f10311 = enumC2175;
        p105.EnumC2173 enumC2176 = new p105.EnumC2173("LOWER_CASE_WITH_UNDERSCORES", 4) { // from class: 㠇.ⰼ.䊌
            {
                p105.EnumC2173.C2177 c2178 = null;
            }

            @Override // p105.InterfaceC2202
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.String mo7897(java.lang.reflect.Field field) {
                return p105.EnumC2173.m7896(field.getName(), '_').toLowerCase(java.util.Locale.ENGLISH);
            }
        };
        f10308 = enumC2176;
        p105.EnumC2173 enumC2177 = new p105.EnumC2173("LOWER_CASE_WITH_DASHES", 5) { // from class: 㠇.ⰼ.ⱍ
            {
                p105.EnumC2173.C2177 c2178 = null;
            }

            @Override // p105.InterfaceC2202
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.String mo7897(java.lang.reflect.Field field) {
                return p105.EnumC2173.m7896(field.getName(), '-').toLowerCase(java.util.Locale.ENGLISH);
            }
        };
        f10309 = enumC2177;
        p105.EnumC2173 enumC2178 = new p105.EnumC2173("LOWER_CASE_WITH_DOTS", 6) { // from class: 㠇.ⰼ.㫗
            {
                p105.EnumC2173.C2177 c2178 = null;
            }

            @Override // p105.InterfaceC2202
            /* JADX INFO: renamed from: ᡋ */
            public java.lang.String mo7897(java.lang.reflect.Field field) {
                return p105.EnumC2173.m7896(field.getName(), '.').toLowerCase(java.util.Locale.ENGLISH);
            }
        };
        f10304 = enumC2178;
        f10305 = new p105.EnumC2173[]{c2177, enumC2173, enumC2174, enumC2175, enumC2176, enumC2177, enumC2178};
    }

    public EnumC2173(java.lang.String str, int i) {
        super(str, i);
    }

    public static p105.EnumC2173 valueOf(java.lang.String str) {
        return (p105.EnumC2173) java.lang.Enum.valueOf(p105.EnumC2173.class, str);
    }

    public static p105.EnumC2173[] values() {
        return (p105.EnumC2173[]) f10305.clone();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m7895(java.lang.String str) {
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (java.lang.Character.isLetter(cCharAt)) {
                if (java.lang.Character.isUpperCase(cCharAt)) {
                    break;
                }
                char upperCase = java.lang.Character.toUpperCase(cCharAt);
                if (i == 0) {
                    return upperCase + str.substring(1);
                }
                return str.substring(0, i) + upperCase + str.substring(i + 1);
            }
        }
        return str;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.String m7896(java.lang.String str, char c) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (java.lang.Character.isUpperCase(cCharAt) && sb.length() != 0) {
                sb.append(c);
            }
            sb.append(cCharAt);
        }
        return sb.toString();
    }

    public /* synthetic */ EnumC2173(java.lang.String str, int i, p105.EnumC2173.C2177 c2177) {
        this(str, i);
    }
}
