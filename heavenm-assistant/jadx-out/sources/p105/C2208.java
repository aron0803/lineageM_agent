package p105;

/* JADX INFO: renamed from: 㠇.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2208 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p105.C2208 f10362 = new p105.C2208("", "", false);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p105.C2208 f10363 = new p105.C2208("\n", "  ", true);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10364;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean f10365;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String f10366;

    public C2208(java.lang.String str, java.lang.String str2, boolean z) {
        java.util.Objects.requireNonNull(str, "newline == null");
        java.util.Objects.requireNonNull(str2, "indent == null");
        if (!str.matches("[\r\n]*")) {
            throw new java.lang.IllegalArgumentException("Only combinations of \\n and \\r are allowed in newline.");
        }
        if (!str2.matches("[ \t]*")) {
            throw new java.lang.IllegalArgumentException("Only combinations of spaces and tabs are allowed in indent.");
        }
        this.f10366 = str;
        this.f10364 = str2;
        this.f10365 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String m7949() {
        return this.f10366;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m7950() {
        return this.f10365;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.String m7951() {
        return this.f10364;
    }
}
