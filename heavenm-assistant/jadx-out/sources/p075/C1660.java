package p075;

/* JADX INFO: renamed from: ⰱ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1660 implements p105.InterfaceC2207 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p059.C1376 f8385;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean f8386;

    /* JADX INFO: renamed from: ⰱ.㫗$Ⲩ, reason: contains not printable characters */
    public final class C1661<K, V> extends p105.AbstractC2162<java.util.Map<K, V>> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p105.AbstractC2162<V> f8387;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p059.InterfaceC1404<? extends java.util.Map<K, V>> f8388;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p105.AbstractC2162<K> f8389;

        public C1661(p105.C2181 c2181, java.lang.reflect.Type type, p105.AbstractC2162<K> abstractC2162, java.lang.reflect.Type type2, p105.AbstractC2162<V> abstractC2163, p059.InterfaceC1404<? extends java.util.Map<K, V>> interfaceC1404) {
            this.f8389 = new p075.C1677(c2181, abstractC2162, type);
            this.f8387 = new p075.C1677(c2181, abstractC2163, type2);
            this.f8388 = interfaceC1404;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.util.Map<K, V> mo4962(p054.C1325 c1325) throws java.io.IOException {
            p054.EnumC1323 enumC1323M6109 = c1325.m6109();
            if (enumC1323M6109 == p054.EnumC1323.NULL) {
                c1325.m6101();
                return null;
            }
            java.util.Map<K, V> mapMo6252 = this.f8388.mo6252();
            if (enumC1323M6109 != p054.EnumC1323.BEGIN_ARRAY) {
                c1325.m6094();
                while (c1325.m6114()) {
                    p059.AbstractC1397.f6446.mo6123(c1325);
                    K kMo4962 = this.f8389.mo4962(c1325);
                    if (mapMo6252.put(kMo4962, this.f8387.mo4962(c1325)) != null) {
                        throw new p105.C2194("duplicate key: " + kMo4962);
                    }
                }
                c1325.m6092();
                return mapMo6252;
            }
            c1325.m6106();
            while (c1325.m6114()) {
                c1325.m6106();
                K kMo4963 = this.f8389.mo4962(c1325);
                if (mapMo6252.put(kMo4963, this.f8387.mo4962(c1325)) != null) {
                    throw new p105.C2194("duplicate key: " + kMo4963);
                }
                c1325.m6117();
            }
            c1325.m6117();
            return mapMo6252;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo4964(p054.C1324 c1324, java.util.Map<K, V> map) throws java.io.IOException {
            if (map == null) {
                c1324.mo6068();
                return;
            }
            if (!p075.C1660.this.f8386) {
                c1324.mo6055();
                for (java.util.Map.Entry<K, V> entry : map.entrySet()) {
                    c1324.mo6064(java.lang.String.valueOf(entry.getKey()));
                    this.f8387.mo4964(c1324, entry.getValue());
                }
                c1324.mo6078();
                return;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList(map.size());
            java.util.ArrayList arrayList2 = new java.util.ArrayList(map.size());
            int i = 0;
            boolean z = false;
            for (java.util.Map.Entry<K, V> entry2 : map.entrySet()) {
                p105.AbstractC2201 abstractC2201M7878 = this.f8389.m7878(entry2.getKey());
                arrayList.add(abstractC2201M7878);
                arrayList2.add(entry2.getValue());
                z |= abstractC2201M7878.m7946() || abstractC2201M7878.m7943();
            }
            if (!z) {
                c1324.mo6055();
                int size = arrayList.size();
                while (i < size) {
                    c1324.mo6064(m6868((p105.AbstractC2201) arrayList.get(i)));
                    this.f8387.mo4964(c1324, (V) arrayList2.get(i));
                    i++;
                }
                c1324.mo6078();
                return;
            }
            c1324.mo6061();
            int size2 = arrayList.size();
            while (i < size2) {
                c1324.mo6061();
                p059.C1368.m6220((p105.AbstractC2201) arrayList.get(i), c1324);
                this.f8387.mo4964(c1324, (V) arrayList2.get(i));
                c1324.mo6082();
                i++;
            }
            c1324.mo6082();
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final java.lang.String m6868(p105.AbstractC2201 abstractC2201) {
            if (!abstractC2201.m7945()) {
                if (abstractC2201.m7947()) {
                    return "null";
                }
                throw new java.lang.AssertionError();
            }
            p105.C2165 c2165M7942 = abstractC2201.m7942();
            if (c2165M7942.m7883()) {
                return java.lang.String.valueOf(c2165M7942.m7887());
            }
            if (c2165M7942.m7885()) {
                return java.lang.Boolean.toString(c2165M7942.m7889());
            }
            if (c2165M7942.m7888()) {
                return c2165M7942.m7890();
            }
            throw new java.lang.AssertionError();
        }
    }

    public C1660(p059.C1376 c1376, boolean z) {
        this.f8385 = c1376;
        this.f8386 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p105.AbstractC2162<?> m6865(p105.C2181 c2181, java.lang.reflect.Type type) {
        return (type == java.lang.Boolean.TYPE || type == java.lang.Boolean.class) ? p075.C1612.f8325 : c2181.m7920(p083.C1735.m7078(type));
    }

    @Override // p105.InterfaceC2207
    /* JADX INFO: renamed from: Ⲩ */
    public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
        java.lang.reflect.Type typeM7083 = c1735.m7083();
        java.lang.Class<? super T> clsM7082 = c1735.m7082();
        if (!java.util.Map.class.isAssignableFrom(clsM7082)) {
            return null;
        }
        java.lang.reflect.Type[] typeArrM6242 = p059.C1372.m6242(typeM7083, clsM7082);
        return new p075.C1660.C1661(c2181, typeArrM6242[0], m6865(c2181, typeArrM6242[0]), typeArrM6242[1], c2181.m7920(p083.C1735.m7078(typeArrM6242[1])), this.f8385.m6250(c1735));
    }
}
