package p075;

/* JADX INFO: renamed from: ⰱ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1677<T> extends p105.AbstractC2162<T> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p105.AbstractC2162<T> f8429;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.reflect.Type f8430;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p105.C2181 f8431;

    public C1677(p105.C2181 c2181, p105.AbstractC2162<T> abstractC2162, java.lang.reflect.Type type) {
        this.f8431 = c2181;
        this.f8429 = abstractC2162;
        this.f8430 = type;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m6893(p105.AbstractC2162<?> abstractC2162) {
        p105.AbstractC2162<?> abstractC2162Mo6869;
        while ((abstractC2162 instanceof p075.AbstractC1662) && (abstractC2162Mo6869 = ((p075.AbstractC1662) abstractC2162).mo6869()) != abstractC2162) {
            abstractC2162 = abstractC2162Mo6869;
        }
        return abstractC2162 instanceof p075.C1669.AbstractC1671;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.reflect.Type m6894(java.lang.reflect.Type type, java.lang.Object obj) {
        if (obj != null) {
            return ((type instanceof java.lang.Class) || (type instanceof java.lang.reflect.TypeVariable)) ? obj.getClass() : type;
        }
        return type;
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ᡋ */
    public T mo4962(p054.C1325 c1325) {
        return this.f8429.mo4962(c1325);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 㷘 */
    public void mo4964(p054.C1324 c1324, T t) {
        p105.AbstractC2162<T> abstractC2162M7920 = this.f8429;
        java.lang.reflect.Type typeM6894 = m6894(this.f8430, t);
        if (typeM6894 != this.f8430) {
            abstractC2162M7920 = this.f8431.m7920(p083.C1735.m7078(typeM6894));
            if ((abstractC2162M7920 instanceof p075.C1669.AbstractC1671) && !m6893(this.f8429)) {
                abstractC2162M7920 = this.f8429;
            }
        }
        abstractC2162M7920.mo4964(c1324, t);
    }
}
