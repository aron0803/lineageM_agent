package android.support.v4.media.session;

/* JADX INFO: renamed from: android.support.v4.media.session.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0025 {

    /* JADX INFO: renamed from: android.support.v4.media.session.䊌$ᡋ, reason: contains not printable characters */
    public static class C0026<T extends android.support.v4.media.session.C0025.InterfaceC0028> extends android.media.session.MediaController.Callback {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final T f71;

        public C0026(T t) {
            this.f71 = t;
        }

        @Override // android.media.session.MediaController.Callback
        public void onAudioInfoChanged(android.media.session.MediaController.PlaybackInfo playbackInfo) {
            this.f71.mo70(playbackInfo.getPlaybackType(), android.support.v4.media.session.C0025.C0027.m91(playbackInfo), playbackInfo.getVolumeControl(), playbackInfo.getMaxVolume(), playbackInfo.getCurrentVolume());
        }

        @Override // android.media.session.MediaController.Callback
        public void onExtrasChanged(android.os.Bundle bundle) {
            android.support.v4.media.session.MediaSessionCompat.m28(bundle);
            this.f71.mo69(bundle);
        }

        @Override // android.media.session.MediaController.Callback
        public void onMetadataChanged(android.media.MediaMetadata mediaMetadata) {
            this.f71.mo74(mediaMetadata);
        }

        @Override // android.media.session.MediaController.Callback
        public void onPlaybackStateChanged(android.media.session.PlaybackState playbackState) {
            this.f71.mo72(playbackState);
        }

        @Override // android.media.session.MediaController.Callback
        public void onQueueChanged(java.util.List<android.media.session.MediaSession.QueueItem> list) {
            this.f71.mo73(list);
        }

        @Override // android.media.session.MediaController.Callback
        public void onQueueTitleChanged(java.lang.CharSequence charSequence) {
            this.f71.mo71(charSequence);
        }

        @Override // android.media.session.MediaController.Callback
        public void onSessionDestroyed() {
            this.f71.mo68();
        }

        @Override // android.media.session.MediaController.Callback
        public void onSessionEvent(java.lang.String str, android.os.Bundle bundle) {
            android.support.v4.media.session.MediaSessionCompat.m28(bundle);
            this.f71.mo67(str, bundle);
        }
    }

    /* JADX INFO: renamed from: android.support.v4.media.session.䊌$ⰼ, reason: contains not printable characters */
    public static class C0027 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static int m91(java.lang.Object obj) {
            return m92(m93(obj));
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static int m92(android.media.AudioAttributes audioAttributes) {
            if ((audioAttributes.getFlags() & 1) == 1) {
                return 7;
            }
            if ((audioAttributes.getFlags() & 4) == 4) {
                return 6;
            }
            int usage = audioAttributes.getUsage();
            if (usage == 13) {
                return 1;
            }
            switch (usage) {
                case 2:
                    return 0;
                case 3:
                    return 8;
                case 4:
                    return 4;
                case 5:
                case 7:
                case 8:
                case 9:
                case 10:
                    return 5;
                case 6:
                    return 2;
                default:
                    return 3;
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.media.AudioAttributes m93(java.lang.Object obj) {
            return ((android.media.session.MediaController.PlaybackInfo) obj).getAudioAttributes();
        }
    }

    /* JADX INFO: renamed from: android.support.v4.media.session.䊌$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0028 {
        /* JADX INFO: renamed from: Խ */
        void mo67(java.lang.String str, android.os.Bundle bundle);

        /* JADX INFO: renamed from: ᡋ */
        void mo68();

        /* JADX INFO: renamed from: ⰼ */
        void mo69(android.os.Bundle bundle);

        /* JADX INFO: renamed from: ⱍ */
        void mo70(int i, int i2, int i3, int i4, int i5);

        /* JADX INFO: renamed from: Ⲩ */
        void mo71(java.lang.CharSequence charSequence);

        /* JADX INFO: renamed from: 㫗 */
        void mo72(java.lang.Object obj);

        /* JADX INFO: renamed from: 㷘 */
        void mo73(java.util.List<?> list);

        /* JADX INFO: renamed from: 䊌 */
        void mo74(java.lang.Object obj);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.Object m90(android.support.v4.media.session.C0025.InterfaceC0028 interfaceC0028) {
        return new android.support.v4.media.session.C0025.C0026(interfaceC0028);
    }
}
