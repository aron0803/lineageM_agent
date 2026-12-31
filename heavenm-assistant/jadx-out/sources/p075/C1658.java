package p075;

/* JADX INFO: renamed from: ⰱ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1658<E> extends p105.AbstractC2162<java.lang.Object> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f8382 = new p075.C1658.C1659();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p105.AbstractC2162<E> f8383;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Class<E> f8384;

    /* JADX INFO: renamed from: ⰱ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1659 implements p105.InterfaceC2207 {
        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            java.lang.reflect.Type typeM7083 = c1735.m7083();
            if (!(typeM7083 instanceof java.lang.reflect.GenericArrayType) && (!(typeM7083 instanceof java.lang.Class) || !((java.lang.Class) typeM7083).isArray())) {
                return null;
            }
            java.lang.reflect.Type typeM6236 = p059.C1372.m6236(typeM7083);
            return new p075.C1658(c2181, c2181.m7920(p083.C1735.m7078(typeM6236)), p059.C1372.m6238(typeM6236));
        }
    }

    public C1658(p105.C2181 c2181, p105.AbstractC2162<E> abstractC2162, java.lang.Class<E> cls) {
        this.f8383 = new p075.C1677(c2181, abstractC2162, cls);
        this.f8384 = cls;
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ᡋ */
    public java.lang.Object mo4962(p054.C1325 c1325) {
        if (c1325.m6109() == p054.EnumC1323.NULL) {
            c1325.m6101();
            return null;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        c1325.m6106();
        while (c1325.m6114()) {
            arrayList.add(this.f8383.mo4962(c1325));
        }
        c1325.m6117();
        int size = arrayList.size();
        if (!this.f8384.isPrimitive()) {
            return arrayList.toArray((java.lang.Object[]) java.lang.reflect.Array.newInstance((java.lang.Class<?>) this.f8384, size));
        }
        java.lang.Object objNewInstance = java.lang.reflect.Array.newInstance((java.lang.Class<?>) this.f8384, size);
        for (int i = 0; i < size; i++) {
            java.lang.reflect.Array.set(objNewInstance, i, arrayList.get(i));
        }
        return objNewInstance;
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 㷘 */
    public void mo4964(p054.C1324 c1324, java.lang.Object obj) throws java.io.IOException {
        if (obj == null) {
            c1324.mo6068();
            return;
        }
        c1324.mo6061();
        int length = java.lang.reflect.Array.getLength(obj);
        for (int i = 0; i < length; i++) {
            this.f8383.mo4964(c1324, (E) java.lang.reflect.Array.get(obj, i));
        }
        c1324.mo6082();
    }
}
