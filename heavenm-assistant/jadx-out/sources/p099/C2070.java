package p099;

/* JADX INFO: renamed from: 㚠.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2070 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m7456(android.graphics.Point point, java.util.List<android.graphics.Point> list) {
        int size = list.size();
        int i = size - 1;
        boolean z = false;
        for (int i2 = 0; i2 < size; i2++) {
            int i3 = list.get(i2).x;
            int i4 = list.get(i2).y;
            int i5 = list.get(i).x;
            int i6 = list.get(i).y;
            int i7 = point.y;
            double d = (((double) ((i5 - i3) * (i7 - i4))) / ((double) (i6 - i4))) + ((double) i3);
            if ((i4 > i7) != (i6 > i7) && point.x < d) {
                z = !z;
            }
            i = i2;
        }
        return z;
    }
}
