package p075;

/* JADX INFO: renamed from: ⰱ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1650 implements p105.InterfaceC2207 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p059.C1376 f8369;

    /* JADX INFO: renamed from: ⰱ.ᡋ$Ⲩ, reason: contains not printable characters */
    public static final class C1651<E> extends p105.AbstractC2162<java.util.Collection<E>> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p059.InterfaceC1404<? extends java.util.Collection<E>> f8370;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p105.AbstractC2162<E> f8371;

        public C1651(p105.C2181 c2181, java.lang.reflect.Type type, p105.AbstractC2162<E> abstractC2162, p059.InterfaceC1404<? extends java.util.Collection<E>> interfaceC1404) {
            this.f8371 = new p075.C1677(c2181, abstractC2162, type);
            this.f8370 = interfaceC1404;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo4964(p054.C1324 c1324, java.util.Collection<E> collection) throws java.io.IOException {
            if (collection == null) {
                c1324.mo6068();
                return;
            }
            c1324.mo6061();
            java.util.Iterator<E> it = collection.iterator();
            while (it.hasNext()) {
                this.f8371.mo4964(c1324, it.next());
            }
            c1324.mo6082();
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.util.Collection<E> mo4962(p054.C1325 c1325) {
            if (c1325.m6109() == p054.EnumC1323.NULL) {
                c1325.m6101();
                return null;
            }
            java.util.Collection<E> collectionMo6252 = this.f8370.mo6252();
            c1325.m6106();
            while (c1325.m6114()) {
                collectionMo6252.add(this.f8371.mo4962(c1325));
            }
            c1325.m6117();
            return collectionMo6252;
        }
    }

    public C1650(p059.C1376 c1376) {
        this.f8369 = c1376;
    }

    @Override // p105.InterfaceC2207
    /* JADX INFO: renamed from: Ⲩ */
    public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
        java.lang.reflect.Type typeM7083 = c1735.m7083();
        java.lang.Class<? super T> clsM7082 = c1735.m7082();
        if (!java.util.Collection.class.isAssignableFrom(clsM7082)) {
            return null;
        }
        java.lang.reflect.Type typeM6224 = p059.C1372.m6224(typeM7083, clsM7082);
        return new p075.C1650.C1651(c2181, typeM6224, c2181.m7920(p083.C1735.m7078(typeM6224)), this.f8369.m6250(c1735));
    }
}
