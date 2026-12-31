package p105;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: renamed from: 㠇.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class EnumC2195 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p105.EnumC2195 f10353;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p105.EnumC2195 f10354;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final /* synthetic */ p105.EnumC2195[] f10355;

    /* JADX INFO: renamed from: 㠇.㧷$Ⲩ, reason: contains not printable characters */
    public final enum C2197 extends p105.EnumC2195 {
        public C2197(java.lang.String str, int i) {
            super(str, i, null);
        }
    }

    static {
        p105.EnumC2195.C2197 c2197 = new p105.EnumC2195.C2197("DEFAULT", 0);
        f10353 = c2197;
        p105.EnumC2195 enumC2195 = new p105.EnumC2195("STRING", 1) { // from class: 㠇.㧷.ᡋ
            {
                p105.EnumC2195.C2197 c2198 = null;
            }
        };
        f10354 = enumC2195;
        f10355 = new p105.EnumC2195[]{c2197, enumC2195};
    }

    public EnumC2195(java.lang.String str, int i) {
        super(str, i);
    }

    public static p105.EnumC2195 valueOf(java.lang.String str) {
        return (p105.EnumC2195) java.lang.Enum.valueOf(p105.EnumC2195.class, str);
    }

    public static p105.EnumC2195[] values() {
        return (p105.EnumC2195[]) f10355.clone();
    }

    public /* synthetic */ EnumC2195(java.lang.String str, int i, p105.EnumC2195.C2197 c2197) {
        this(str, i);
    }
}
