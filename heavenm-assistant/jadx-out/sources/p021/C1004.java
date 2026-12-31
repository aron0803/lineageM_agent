package p021;

/* JADX INFO: renamed from: ཝ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1004 {

    /* JADX INFO: renamed from: ཝ.ⱍ$ᡋ, reason: contains not printable characters */
    public static class C1005 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f4581;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f4582;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.net.Uri f4583;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f4584;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int f4585;

        @java.lang.Deprecated
        public C1005(android.net.Uri uri, int i, int i2, boolean z, int i3) {
            this.f4583 = (android.net.Uri) p132.C2588.m9306(uri);
            this.f4581 = i;
            this.f4582 = i2;
            this.f4584 = z;
            this.f4585 = i3;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static p021.C1004.C1005 m4928(android.net.Uri uri, int i, int i2, boolean z, int i3) {
            return new p021.C1004.C1005(uri, i, i2, z, i3);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m4929() {
            return this.f4585;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m4930() {
            return this.f4581;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean m4931() {
            return this.f4584;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.net.Uri m4932() {
            return this.f4583;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int m4933() {
            return this.f4582;
        }
    }

    /* JADX INFO: renamed from: ཝ.ⱍ$ⰼ, reason: contains not printable characters */
    public static class C1006 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo4934(android.graphics.Typeface typeface) {
            throw null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo4935(int i) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: ཝ.ⱍ$Ⲩ, reason: contains not printable characters */
    public static class C1007 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p021.C1004.C1005[] f4586;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int f4587;

        @java.lang.Deprecated
        public C1007(int i, p021.C1004.C1005[] c1005Arr) {
            this.f4587 = i;
            this.f4586 = c1005Arr;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static p021.C1004.C1007 m4936(int i, p021.C1004.C1005[] c1005Arr) {
            return new p021.C1004.C1007(i, c1005Arr);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p021.C1004.C1005[] m4937() {
            return this.f4586;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m4938() {
            return this.f4587;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p021.C1004.C1007 m4925(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1016 c1016) {
        return p021.C1002.m4922(context, c1016, cancellationSignal);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.graphics.Typeface m4926(android.content.Context context, p021.C1016 c1016, int i, boolean z, int i2, android.os.Handler handler, p021.C1004.C1006 c1006) {
        p021.C1008 c1008 = new p021.C1008(c1006, handler);
        return z ? p021.C1017.m4956(context, c1016, c1008, i, i2) : p021.C1017.m4955(context, c1016, i, null, c1008);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.graphics.Typeface m4927(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr) {
        return p029.C1100.m5238(context, cancellationSignal, c1005Arr, 0);
    }
}
