package androidx.media;

/* JADX INFO: loaded from: classes.dex */
public final class AudioAttributesImplBaseParcelizer {
    public static androidx.media.AudioAttributesImplBase read(p039.AbstractC1197 abstractC1197) {
        androidx.media.AudioAttributesImplBase audioAttributesImplBase = new androidx.media.AudioAttributesImplBase();
        audioAttributesImplBase.f1497 = abstractC1197.m5682(audioAttributesImplBase.f1497, 1);
        audioAttributesImplBase.f1495 = abstractC1197.m5682(audioAttributesImplBase.f1495, 2);
        audioAttributesImplBase.f1496 = abstractC1197.m5682(audioAttributesImplBase.f1496, 3);
        audioAttributesImplBase.f1498 = abstractC1197.m5682(audioAttributesImplBase.f1498, 4);
        return audioAttributesImplBase;
    }

    public static void write(androidx.media.AudioAttributesImplBase audioAttributesImplBase, p039.AbstractC1197 abstractC1197) {
        abstractC1197.m5685(false, false);
        abstractC1197.m5698(audioAttributesImplBase.f1497, 1);
        abstractC1197.m5698(audioAttributesImplBase.f1495, 2);
        abstractC1197.m5698(audioAttributesImplBase.f1496, 3);
        abstractC1197.m5698(audioAttributesImplBase.f1498, 4);
    }
}
