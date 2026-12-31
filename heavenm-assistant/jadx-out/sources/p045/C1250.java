package p045;

/* JADX INFO: renamed from: ᚑ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1250 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p045.C1250.InterfaceC1252 f6066;

    /* JADX INFO: renamed from: ᚑ.ⱍ$ⰼ, reason: contains not printable characters */
    public interface InterfaceC1252 {
        /* JADX INFO: renamed from: ᡋ */
        java.lang.Object mo5832();

        /* JADX INFO: renamed from: ⰼ */
        android.net.Uri mo5833();

        /* JADX INFO: renamed from: Ⲩ */
        android.content.ClipDescription mo5834();

        /* JADX INFO: renamed from: 㷘 */
        void mo5835();

        /* JADX INFO: renamed from: 䊌 */
        android.net.Uri mo5836();
    }

    public C1250(android.net.Uri uri, android.content.ClipDescription clipDescription, android.net.Uri uri2) {
        if (android.os.Build.VERSION.SDK_INT >= 25) {
            this.f6066 = new p045.C1250.C1253(uri, clipDescription, uri2);
        } else {
            this.f6066 = new p045.C1250.C1251(uri, clipDescription, uri2);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p045.C1250 m5826(java.lang.Object obj) {
        if (obj != null && android.os.Build.VERSION.SDK_INT >= 25) {
            return new p045.C1250(new p045.C1250.C1253(obj));
        }
        return null;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.ClipDescription m5827() {
        return this.f6066.mo5834();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.net.Uri m5828() {
        return this.f6066.mo5836();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.net.Uri m5829() {
        return this.f6066.mo5833();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m5830() {
        this.f6066.mo5835();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.Object m5831() {
        return this.f6066.mo5832();
    }

    /* JADX INFO: renamed from: ᚑ.ⱍ$Ⲩ, reason: contains not printable characters */
    public static final class C1253 implements p045.C1250.InterfaceC1252 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.inputmethod.InputContentInfo f6070;

        public C1253(java.lang.Object obj) {
            this.f6070 = (android.view.inputmethod.InputContentInfo) obj;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: ᡋ */
        public java.lang.Object mo5832() {
            return this.f6070;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: ⰼ */
        public android.net.Uri mo5833() {
            return this.f6070.getContentUri();
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: Ⲩ */
        public android.content.ClipDescription mo5834() {
            return this.f6070.getDescription();
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: 㷘 */
        public void mo5835() {
            this.f6070.requestPermission();
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: 䊌 */
        public android.net.Uri mo5836() {
            return this.f6070.getLinkUri();
        }

        public C1253(android.net.Uri uri, android.content.ClipDescription clipDescription, android.net.Uri uri2) {
            this.f6070 = new android.view.inputmethod.InputContentInfo(uri, clipDescription, uri2);
        }
    }

    public C1250(p045.C1250.InterfaceC1252 interfaceC1252) {
        this.f6066 = interfaceC1252;
    }

    /* JADX INFO: renamed from: ᚑ.ⱍ$ᡋ, reason: contains not printable characters */
    public static final class C1251 implements p045.C1250.InterfaceC1252 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.content.ClipDescription f6067;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.net.Uri f6068;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.net.Uri f6069;

        public C1251(android.net.Uri uri, android.content.ClipDescription clipDescription, android.net.Uri uri2) {
            this.f6069 = uri;
            this.f6067 = clipDescription;
            this.f6068 = uri2;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.Object mo5832() {
            return null;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.net.Uri mo5833() {
            return this.f6069;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.content.ClipDescription mo5834() {
            return this.f6067;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.net.Uri mo5836() {
            return this.f6068;
        }

        @Override // p045.C1250.InterfaceC1252
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo5835() {
        }
    }
}
