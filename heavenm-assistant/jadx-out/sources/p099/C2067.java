package p099;

/* JADX INFO: renamed from: 㚠.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2067 {

    /* JADX INFO: renamed from: 㚠.ⱍ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2068<T> {
        boolean test(T t);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static <T> void m7449(java.util.List<T> list, p099.C2067.InterfaceC2068<T> interfaceC2068) {
        int i = 0;
        while (i < list.size()) {
            if (interfaceC2068.test(list.get(i))) {
                list.remove(i);
                i--;
            }
            i++;
        }
    }
}
