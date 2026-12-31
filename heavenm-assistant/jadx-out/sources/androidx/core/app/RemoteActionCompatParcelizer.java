package androidx.core.app;

/* JADX INFO: loaded from: classes.dex */
public class RemoteActionCompatParcelizer {
    public static androidx.core.app.RemoteActionCompat read(p039.AbstractC1197 abstractC1197) {
        androidx.core.app.RemoteActionCompat remoteActionCompat = new androidx.core.app.RemoteActionCompat();
        remoteActionCompat.f824 = (androidx.core.graphics.drawable.IconCompat) abstractC1197.m5690(remoteActionCompat.f824, 1);
        remoteActionCompat.f821 = abstractC1197.m5701(remoteActionCompat.f821, 2);
        remoteActionCompat.f822 = abstractC1197.m5701(remoteActionCompat.f822, 3);
        remoteActionCompat.f825 = (android.app.PendingIntent) abstractC1197.m5683(remoteActionCompat.f825, 4);
        remoteActionCompat.f826 = abstractC1197.m5681(remoteActionCompat.f826, 5);
        remoteActionCompat.f823 = abstractC1197.m5681(remoteActionCompat.f823, 6);
        return remoteActionCompat;
    }

    public static void write(androidx.core.app.RemoteActionCompat remoteActionCompat, p039.AbstractC1197 abstractC1197) {
        abstractC1197.m5685(false, false);
        abstractC1197.m5695(remoteActionCompat.f824, 1);
        abstractC1197.m5694(remoteActionCompat.f821, 2);
        abstractC1197.m5694(remoteActionCompat.f822, 3);
        abstractC1197.m5687(remoteActionCompat.f825, 4);
        abstractC1197.m5680(remoteActionCompat.f826, 5);
        abstractC1197.m5680(remoteActionCompat.f823, 6);
    }
}
