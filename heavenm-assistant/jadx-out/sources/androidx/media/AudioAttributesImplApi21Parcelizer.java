package androidx.media;

/* JADX INFO: loaded from: classes.dex */
public final class AudioAttributesImplApi21Parcelizer {
    public static androidx.media.AudioAttributesImplApi21 read(p039.AbstractC1197 abstractC1197) {
        androidx.media.AudioAttributesImplApi21 audioAttributesImplApi21 = new androidx.media.AudioAttributesImplApi21();
        audioAttributesImplApi21.f1494 = (android.media.AudioAttributes) abstractC1197.m5683(audioAttributesImplApi21.f1494, 1);
        audioAttributesImplApi21.f1493 = abstractC1197.m5682(audioAttributesImplApi21.f1493, 2);
        return audioAttributesImplApi21;
    }

    public static void write(androidx.media.AudioAttributesImplApi21 audioAttributesImplApi21, p039.AbstractC1197 abstractC1197) {
        abstractC1197.m5685(false, false);
        abstractC1197.m5687(audioAttributesImplApi21.f1494, 1);
        abstractC1197.m5698(audioAttributesImplApi21.f1493, 2);
    }
}
