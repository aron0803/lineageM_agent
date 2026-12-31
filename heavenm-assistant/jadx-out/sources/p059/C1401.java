package p059;

/* JADX INFO: renamed from: ᮋ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1401 implements p105.InterfaceC2207, java.lang.Cloneable {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p059.C1401 f6448 = new p059.C1401();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.util.List<p105.InterfaceC2193> f6451;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.List<p105.InterfaceC2193> f6452;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f6454;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public double f6449 = -1.0d;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f6450 = 136;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f6453 = true;

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.㷘$Ⲩ, reason: contains not printable characters */
    public class C1402<T> extends p105.AbstractC2162<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ boolean f6455;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ boolean f6456;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public volatile p105.AbstractC2162<T> f6458;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p105.C2181 f6459;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ p083.C1735 f6460;

        public C1402(boolean z, boolean z2, p105.C2181 c2181, p083.C1735 c1735) {
            this.f6455 = z;
            this.f6456 = z2;
            this.f6459 = c2181;
            this.f6460 = c1735;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: ᡋ */
        public T mo4962(p054.C1325 c1325) throws java.io.IOException {
            if (!this.f6455) {
                return m6265().mo4962(c1325);
            }
            c1325.m6120();
            return null;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: 㷘 */
        public void mo4964(p054.C1324 c1324, T t) throws java.io.IOException {
            if (this.f6456) {
                c1324.mo6068();
            } else {
                m6265().mo4964(c1324, t);
            }
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p105.AbstractC2162<T> m6265() {
            p105.AbstractC2162<T> abstractC2162 = this.f6458;
            if (abstractC2162 != null) {
                return abstractC2162;
            }
            p105.AbstractC2162<T> abstractC2162M7908 = this.f6459.m7908(p059.C1401.this, this.f6460);
            this.f6458 = abstractC2162M7908;
            return abstractC2162M7908;
        }
    }

    public C1401() {
        java.util.List<p105.InterfaceC2193> list = java.util.Collections.EMPTY_LIST;
        this.f6451 = list;
        this.f6452 = list;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m6258(java.lang.Class<?> cls) {
        return cls.isMemberClass() && !p057.C1339.m6154(cls);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean m6259(p106.InterfaceC2212 interfaceC2212, p106.InterfaceC2213 interfaceC2213) {
        return m6262(interfaceC2212) && m6263(interfaceC2213);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p059.C1401 clone() {
        try {
            return (p059.C1401) super.clone();
        } catch (java.lang.CloneNotSupportedException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m6261(java.lang.Class<?> cls, boolean z) {
        if (this.f6449 != -1.0d && !m6259((p106.InterfaceC2212) cls.getAnnotation(p106.InterfaceC2212.class), (p106.InterfaceC2213) cls.getAnnotation(p106.InterfaceC2213.class))) {
            return true;
        }
        if (!this.f6453 && m6258(cls)) {
            return true;
        }
        if (!z && !java.lang.Enum.class.isAssignableFrom(cls) && p057.C1339.m6162(cls)) {
            return true;
        }
        java.util.Iterator<p105.InterfaceC2193> it = (z ? this.f6451 : this.f6452).iterator();
        while (it.hasNext()) {
            if (it.next().m7938(cls)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean m6262(p106.InterfaceC2212 interfaceC2212) {
        if (interfaceC2212 != null) {
            return this.f6449 >= interfaceC2212.value();
        }
        return true;
    }

    @Override // p105.InterfaceC2207
    /* JADX INFO: renamed from: Ⲩ */
    public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
        java.lang.Class<? super T> clsM7082 = c1735.m7082();
        boolean zM6261 = m6261(clsM7082, true);
        boolean zM6262 = m6261(clsM7082, false);
        if (zM6261 || zM6262) {
            return new p059.C1401.C1402(zM6262, zM6261, c2181, c1735);
        }
        return null;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m6263(p106.InterfaceC2213 interfaceC2213) {
        if (interfaceC2213 != null) {
            return this.f6449 < interfaceC2213.value();
        }
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m6264(java.lang.reflect.Field field, boolean z) {
        p106.InterfaceC2211 interfaceC2211;
        if ((this.f6450 & field.getModifiers()) != 0) {
            return true;
        }
        if ((this.f6449 != -1.0d && !m6259((p106.InterfaceC2212) field.getAnnotation(p106.InterfaceC2212.class), (p106.InterfaceC2213) field.getAnnotation(p106.InterfaceC2213.class))) || field.isSynthetic()) {
            return true;
        }
        if ((this.f6454 && ((interfaceC2211 = (p106.InterfaceC2211) field.getAnnotation(p106.InterfaceC2211.class)) == null || (!z ? interfaceC2211.deserialize() : interfaceC2211.serialize()))) || m6261(field.getType(), z)) {
            return true;
        }
        java.util.List<p105.InterfaceC2193> list = z ? this.f6451 : this.f6452;
        if (list.isEmpty()) {
            return false;
        }
        p105.C2171 c2171 = new p105.C2171(field);
        java.util.Iterator<p105.InterfaceC2193> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().m7937(c2171)) {
                return true;
            }
        }
        return false;
    }
}
