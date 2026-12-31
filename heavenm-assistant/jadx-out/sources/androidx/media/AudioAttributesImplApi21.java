package androidx.media;

/* JADX INFO: loaded from: classes.dex */
@android.annotation.TargetApi(21)
class AudioAttributesImplApi21 implements androidx.media.AudioAttributesImpl {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1493 = -1;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.media.AudioAttributes f1494;

    public boolean equals(java.lang.Object obj) {
        if (obj instanceof androidx.media.AudioAttributesImplApi21) {
            return this.f1494.equals(((androidx.media.AudioAttributesImplApi21) obj).f1494);
        }
        return false;
    }

    public int hashCode() {
        return this.f1494.hashCode();
    }

    public java.lang.String toString() {
        return "AudioAttributesCompat: audioattributes=" + this.f1494;
    }
}
