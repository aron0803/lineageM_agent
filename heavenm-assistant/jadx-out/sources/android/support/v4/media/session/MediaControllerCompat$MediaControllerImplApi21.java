package android.support.v4.media.session;

/* JADX INFO: loaded from: classes.dex */
public class MediaControllerCompat$MediaControllerImplApi21 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.List<android.support.v4.media.session.AbstractC0016> f27;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.HashMap<android.support.v4.media.session.AbstractC0016, android.support.v4.media.session.MediaControllerCompat$MediaControllerImplApi21.BinderC0005> f28;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f29;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.support.v4.media.session.MediaSessionCompat.Token f30;

    public static class ExtraBinderRequestResultReceiver extends android.os.ResultReceiver {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.ref.WeakReference<android.support.v4.media.session.MediaControllerCompat$MediaControllerImplApi21> f31;

        @Override // android.os.ResultReceiver
        public void onReceiveResult(int i, android.os.Bundle bundle) {
            android.support.v4.media.session.MediaControllerCompat$MediaControllerImplApi21 mediaControllerCompat$MediaControllerImplApi21 = this.f31.get();
            if (mediaControllerCompat$MediaControllerImplApi21 == null || bundle == null) {
                return;
            }
            synchronized (mediaControllerCompat$MediaControllerImplApi21.f29) {
                mediaControllerCompat$MediaControllerImplApi21.f30.m35(android.support.v4.media.session.InterfaceC0013.AbstractBinderC0014.m50(p113.C2357.m8549(bundle, "android.support.v4.media.session.EXTRA_BINDER")));
                mediaControllerCompat$MediaControllerImplApi21.f30.m37(bundle.getBundle("android.support.v4.media.session.SESSION_TOKEN2_BUNDLE"));
                mediaControllerCompat$MediaControllerImplApi21.m21();
            }
        }
    }

    /* JADX INFO: renamed from: android.support.v4.media.session.MediaControllerCompat$MediaControllerImplApi21$Ⲩ, reason: contains not printable characters */
    public static class BinderC0005 extends android.support.v4.media.session.AbstractC0016.BinderC0017 {
        public BinderC0005(android.support.v4.media.session.AbstractC0016 abstractC0016) {
            super(abstractC0016);
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public void mo22(android.support.v4.media.session.ParcelableVolumeInfo parcelableVolumeInfo) {
            throw new java.lang.AssertionError();
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo23() {
            throw new java.lang.AssertionError();
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo24(android.os.Bundle bundle) {
            throw new java.lang.AssertionError();
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo25(java.lang.CharSequence charSequence) {
            throw new java.lang.AssertionError();
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void mo26(android.support.v4.media.MediaMetadataCompat mediaMetadataCompat) {
            throw new java.lang.AssertionError();
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo27(java.util.List<android.support.v4.media.session.MediaSessionCompat.QueueItem> list) {
            throw new java.lang.AssertionError();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m21() {
        if (this.f30.m36() == null) {
            return;
        }
        for (android.support.v4.media.session.AbstractC0016 abstractC0016 : this.f27) {
            android.support.v4.media.session.MediaControllerCompat$MediaControllerImplApi21.BinderC0005 binderC0005 = new android.support.v4.media.session.MediaControllerCompat$MediaControllerImplApi21.BinderC0005(abstractC0016);
            this.f28.put(abstractC0016, binderC0005);
            abstractC0016.f62 = binderC0005;
            try {
                this.f30.m36().mo49(binderC0005);
                abstractC0016.m52(13, null, null);
            } catch (android.os.RemoteException unused) {
            }
        }
        this.f27.clear();
    }
}
