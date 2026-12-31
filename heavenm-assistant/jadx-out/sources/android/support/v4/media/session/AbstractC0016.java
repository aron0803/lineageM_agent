package android.support.v4.media.session;

/* JADX INFO: renamed from: android.support.v4.media.session.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0016 implements android.os.IBinder.DeathRecipient {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.support.v4.media.session.InterfaceC0020 f62;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f63 = android.support.v4.media.session.C0025.m90(new android.support.v4.media.session.AbstractC0016.C0018(this));

    /* JADX INFO: renamed from: android.support.v4.media.session.ⰼ$ᡋ, reason: contains not printable characters */
    public static class BinderC0017 extends android.support.v4.media.session.InterfaceC0020.AbstractBinderC0021 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.ref.WeakReference<android.support.v4.media.session.AbstractC0016> f64;

        public BinderC0017(android.support.v4.media.session.AbstractC0016 abstractC0016) {
            this.f64 = new java.lang.ref.WeakReference<>(abstractC0016);
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void mo60(int i) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f64.get();
            if (abstractC0016 != null) {
                abstractC0016.m52(9, java.lang.Integer.valueOf(i), null);
            }
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public void mo61(int i) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f64.get();
            if (abstractC0016 != null) {
                abstractC0016.m52(12, java.lang.Integer.valueOf(i), null);
            }
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void mo62(boolean z) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f64.get();
            if (abstractC0016 != null) {
                abstractC0016.m52(11, java.lang.Boolean.valueOf(z), null);
            }
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void mo63(android.support.v4.media.session.PlaybackStateCompat playbackStateCompat) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f64.get();
            if (abstractC0016 != null) {
                abstractC0016.m52(2, playbackStateCompat, null);
            }
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void mo64() {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f64.get();
            if (abstractC0016 != null) {
                abstractC0016.m52(13, null, null);
            }
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void mo65(java.lang.String str, android.os.Bundle bundle) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f64.get();
            if (abstractC0016 != null) {
                abstractC0016.m52(1, str, bundle);
            }
        }

        @Override // android.support.v4.media.session.InterfaceC0020
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo66(boolean z) {
        }
    }

    /* JADX INFO: renamed from: android.support.v4.media.session.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C0018 implements android.support.v4.media.session.C0025.InterfaceC0028 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.ref.WeakReference<android.support.v4.media.session.AbstractC0016> f65;

        public C0018(android.support.v4.media.session.AbstractC0016 abstractC0016) {
            this.f65 = new java.lang.ref.WeakReference<>(abstractC0016);
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void mo67(java.lang.String str, android.os.Bundle bundle) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m51(str, bundle);
            }
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo68() {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m57();
            }
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo69(android.os.Bundle bundle) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m53(bundle);
            }
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void mo70(int i, int i2, int i3, int i4, int i5) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m56(new android.support.v4.media.session.C0024(i, i2, i3, i4, i5));
            }
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo71(java.lang.CharSequence charSequence) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m55(charSequence);
            }
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void mo72(java.lang.Object obj) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 == null || abstractC0016.f62 != null) {
                return;
            }
            abstractC0016.m58(android.support.v4.media.session.PlaybackStateCompat.m42(obj));
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo73(java.util.List<?> list) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m59(android.support.v4.media.session.MediaSessionCompat.QueueItem.m29(list));
            }
        }

        @Override // android.support.v4.media.session.C0025.InterfaceC0028
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo74(java.lang.Object obj) {
            android.support.v4.media.session.AbstractC0016 abstractC0016 = this.f65.get();
            if (abstractC0016 != null) {
                abstractC0016.m54(android.support.v4.media.MediaMetadataCompat.m16(obj));
            }
        }
    }

    @Override // android.os.IBinder.DeathRecipient
    public void binderDied() {
        m52(8, null, null);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m51(java.lang.String str, android.os.Bundle bundle) {
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m52(int i, java.lang.Object obj, android.os.Bundle bundle) {
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m53(android.os.Bundle bundle) {
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m54(android.support.v4.media.MediaMetadataCompat mediaMetadataCompat) {
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m55(java.lang.CharSequence charSequence) {
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m56(android.support.v4.media.session.C0024 c0024) {
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m57() {
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m58(android.support.v4.media.session.PlaybackStateCompat playbackStateCompat) {
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m59(java.util.List<android.support.v4.media.session.MediaSessionCompat.QueueItem> list) {
    }
}
