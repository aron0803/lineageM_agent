package androidx.media;

/* JADX INFO: loaded from: classes.dex */
public final class AudioAttributesCompatParcelizer {
    public static androidx.media.AudioAttributesCompat read(p039.AbstractC1197 abstractC1197) {
        androidx.media.AudioAttributesCompat audioAttributesCompat = new androidx.media.AudioAttributesCompat();
        audioAttributesCompat.f1492 = (androidx.media.AudioAttributesImpl) abstractC1197.m5690(audioAttributesCompat.f1492, 1);
        return audioAttributesCompat;
    }

    public static void write(androidx.media.AudioAttributesCompat audioAttributesCompat, p039.AbstractC1197 abstractC1197) {
        abstractC1197.m5685(false, false);
        abstractC1197.m5695(audioAttributesCompat.f1492, 1);
    }
}
