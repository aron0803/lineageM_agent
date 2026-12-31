package p116;

/* JADX INFO: renamed from: 㳪.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2449 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p116.C2449.InterfaceC2452 f10997;

    /* JADX INFO: renamed from: 㳪.ⰼ$ᡋ, reason: contains not printable characters */
    public static final class C2450 implements p116.C2449.InterfaceC2451 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.ContentInfo.Builder f10998;

        public C2450(android.content.ClipData clipData, int i) {
            this.f10998 = p116.C2384.m8602(clipData, i);
        }

        @Override // p116.C2449.InterfaceC2451
        public p116.C2449 build() {
            return new p116.C2449(new p116.C2449.C2456(this.f10998.build()));
        }

        @Override // p116.C2449.InterfaceC2451
        public void setExtras(android.os.Bundle bundle) {
            this.f10998.setExtras(bundle);
        }

        @Override // p116.C2449.InterfaceC2451
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo8905(int i) {
            this.f10998.setFlags(i);
        }

        @Override // p116.C2449.InterfaceC2451
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo8906(android.net.Uri uri) {
            this.f10998.setLinkUri(uri);
        }
    }

    /* JADX INFO: renamed from: 㳪.ⰼ$ⰼ, reason: contains not printable characters */
    public interface InterfaceC2451 {
        p116.C2449 build();

        void setExtras(android.os.Bundle bundle);

        /* JADX INFO: renamed from: ᡋ */
        void mo8905(int i);

        /* JADX INFO: renamed from: Ⲩ */
        void mo8906(android.net.Uri uri);
    }

    /* JADX INFO: renamed from: 㳪.ⰼ$ⱍ, reason: contains not printable characters */
    public interface InterfaceC2452 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        int mo8907();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        android.view.ContentInfo mo8908();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        android.content.ClipData mo8909();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        int mo8910();
    }

    /* JADX INFO: renamed from: 㳪.ⰼ$Ⲩ, reason: contains not printable characters */
    public static final class C2453 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.C2449.InterfaceC2451 f10999;

        public C2453(android.content.ClipData clipData, int i) {
            if (android.os.Build.VERSION.SDK_INT >= 31) {
                this.f10999 = new p116.C2449.C2450(clipData, i);
            } else {
                this.f10999 = new p116.C2449.C2455(clipData, i);
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p116.C2449.C2453 m8911(android.os.Bundle bundle) {
            this.f10999.setExtras(bundle);
            return this;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p116.C2449.C2453 m8912(int i) {
            this.f10999.mo8905(i);
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p116.C2449 m8913() {
            return this.f10999.build();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p116.C2449.C2453 m8914(android.net.Uri uri) {
            this.f10999.mo8906(uri);
            return this;
        }
    }

    /* JADX INFO: renamed from: 㳪.ⰼ$㫗, reason: contains not printable characters */
    public static final class C2454 implements p116.C2449.InterfaceC2452 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f11000;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f11001;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.ClipData f11002;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final android.net.Uri f11003;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.os.Bundle f11004;

        public C2454(p116.C2449.C2455 c2455) {
            this.f11002 = (android.content.ClipData) p132.C2588.m9306(c2455.f11007);
            this.f11000 = p132.C2588.m9304(c2455.f11005, 0, 5, "source");
            this.f11001 = p132.C2588.m9310(c2455.f11006, 1);
            this.f11003 = c2455.f11008;
            this.f11004 = c2455.f11009;
        }

        public java.lang.String toString() {
            java.lang.String str;
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append("ContentInfoCompat{clip=");
            sb.append(this.f11002.getDescription());
            sb.append(", source=");
            sb.append(p116.C2449.m8900(this.f11000));
            sb.append(", flags=");
            sb.append(p116.C2449.m8898(this.f11001));
            if (this.f11003 == null) {
                str = "";
            } else {
                str = ", hasLinkUri(" + this.f11003.toString().length() + ")";
            }
            sb.append(str);
            sb.append(this.f11004 != null ? ", hasExtras" : "");
            sb.append("}");
            return sb.toString();
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: ᡋ */
        public int mo8907() {
            return this.f11001;
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: ⰼ */
        public android.view.ContentInfo mo8908() {
            return null;
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: Ⲩ */
        public android.content.ClipData mo8909() {
            return this.f11002;
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: 㷘 */
        public int mo8910() {
            return this.f11000;
        }
    }

    /* JADX INFO: renamed from: 㳪.ⰼ$㷘, reason: contains not printable characters */
    public static final class C2455 implements p116.C2449.InterfaceC2451 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f11005;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f11006;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.content.ClipData f11007;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.net.Uri f11008;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.os.Bundle f11009;

        public C2455(android.content.ClipData clipData, int i) {
            this.f11007 = clipData;
            this.f11005 = i;
        }

        @Override // p116.C2449.InterfaceC2451
        public p116.C2449 build() {
            return new p116.C2449(new p116.C2449.C2454(this));
        }

        @Override // p116.C2449.InterfaceC2451
        public void setExtras(android.os.Bundle bundle) {
            this.f11009 = bundle;
        }

        @Override // p116.C2449.InterfaceC2451
        /* JADX INFO: renamed from: ᡋ */
        public void mo8905(int i) {
            this.f11006 = i;
        }

        @Override // p116.C2449.InterfaceC2451
        /* JADX INFO: renamed from: Ⲩ */
        public void mo8906(android.net.Uri uri) {
            this.f11008 = uri;
        }
    }

    /* JADX INFO: renamed from: 㳪.ⰼ$䊌, reason: contains not printable characters */
    public static final class C2456 implements p116.C2449.InterfaceC2452 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.ContentInfo f11010;

        public C2456(android.view.ContentInfo contentInfo) {
            this.f11010 = p116.C2483.m8959(p132.C2588.m9306(contentInfo));
        }

        public java.lang.String toString() {
            return "ContentInfoCompat{" + this.f11010 + "}";
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: ᡋ */
        public int mo8907() {
            return this.f11010.getFlags();
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: ⰼ */
        public android.view.ContentInfo mo8908() {
            return this.f11010;
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: Ⲩ */
        public android.content.ClipData mo8909() {
            return this.f11010.getClip();
        }

        @Override // p116.C2449.InterfaceC2452
        /* JADX INFO: renamed from: 㷘 */
        public int mo8910() {
            return this.f11010.getSource();
        }
    }

    public C2449(p116.C2449.InterfaceC2452 interfaceC2452) {
        this.f10997 = interfaceC2452;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m8898(int i) {
        return (i & 1) != 0 ? "FLAG_CONVERT_TO_PLAIN_TEXT" : java.lang.String.valueOf(i);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p116.C2449 m8899(android.view.ContentInfo contentInfo) {
        return new p116.C2449(new p116.C2449.C2456(contentInfo));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.String m8900(int i) {
        if (i == 0) {
            return "SOURCE_APP";
        }
        if (i == 1) {
            return "SOURCE_CLIPBOARD";
        }
        if (i == 2) {
            return "SOURCE_INPUT_METHOD";
        }
        if (i == 3) {
            return "SOURCE_DRAG_AND_DROP";
        }
        if (i != 4) {
            return i != 5 ? java.lang.String.valueOf(i) : "SOURCE_PROCESS_TEXT";
        }
        return "SOURCE_AUTOFILL";
    }

    public java.lang.String toString() {
        return this.f10997.toString();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.ClipData m8901() {
        return this.f10997.mo8909();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m8902() {
        return this.f10997.mo8907();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.view.ContentInfo m8903() {
        return this.f10997.mo8908();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m8904() {
        return this.f10997.mo8910();
    }
}
