package p041;

/* JADX INFO: renamed from: ᔫ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1202<K, V> implements java.lang.Iterable<java.util.Map.Entry<K, V>> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p041.C1202.C1204<K, V> f5145;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p041.C1202.C1204<K, V> f5146;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.WeakHashMap<p041.C1202.InterfaceC1205<K, V>, java.lang.Boolean> f5147 = new java.util.WeakHashMap<>();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f5148 = 0;

    /* JADX INFO: renamed from: ᔫ.ᡋ$ᡋ, reason: contains not printable characters */
    public static class C1203<K, V> extends p041.C1202.AbstractC1208<K, V> {
        public C1203(p041.C1202.C1204<K, V> c1204, p041.C1202.C1204<K, V> c1205) {
            super(c1204, c1205);
        }

        @Override // p041.C1202.AbstractC1208
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> mo5715(p041.C1202.C1204<K, V> c1204) {
            return c1204.f5151;
        }

        @Override // p041.C1202.AbstractC1208
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> mo5716(p041.C1202.C1204<K, V> c1204) {
            return c1204.f5152;
        }
    }

    /* JADX INFO: renamed from: ᔫ.ᡋ$ⰼ, reason: contains not printable characters */
    public static class C1204<K, V> implements java.util.Map.Entry<K, V> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final K f5149;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final V f5150;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> f5151;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> f5152;

        public C1204(K k, V v) {
            this.f5149 = k;
            this.f5150 = v;
        }

        @Override // java.util.Map.Entry
        public boolean equals(java.lang.Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof p041.C1202.C1204)) {
                return false;
            }
            p041.C1202.C1204 c1204 = (p041.C1202.C1204) obj;
            return this.f5149.equals(c1204.f5149) && this.f5150.equals(c1204.f5150);
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            return this.f5149;
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            return this.f5150;
        }

        @Override // java.util.Map.Entry
        public int hashCode() {
            return this.f5149.hashCode() ^ this.f5150.hashCode();
        }

        @Override // java.util.Map.Entry
        public V setValue(V v) {
            throw new java.lang.UnsupportedOperationException("An entry modification is not supported");
        }

        public java.lang.String toString() {
            return this.f5149 + "=" + this.f5150;
        }
    }

    /* JADX INFO: renamed from: ᔫ.ᡋ$ⱍ, reason: contains not printable characters */
    public interface InterfaceC1205<K, V> {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo5717(p041.C1202.C1204<K, V> c1204);
    }

    /* JADX INFO: renamed from: ᔫ.ᡋ$Ⲩ, reason: contains not printable characters */
    public static class C1206<K, V> extends p041.C1202.AbstractC1208<K, V> {
        public C1206(p041.C1202.C1204<K, V> c1204, p041.C1202.C1204<K, V> c1205) {
            super(c1204, c1205);
        }

        @Override // p041.C1202.AbstractC1208
        /* JADX INFO: renamed from: ᡋ */
        public p041.C1202.C1204<K, V> mo5715(p041.C1202.C1204<K, V> c1204) {
            return c1204.f5152;
        }

        @Override // p041.C1202.AbstractC1208
        /* JADX INFO: renamed from: ⰼ */
        public p041.C1202.C1204<K, V> mo5716(p041.C1202.C1204<K, V> c1204) {
            return c1204.f5151;
        }
    }

    /* JADX INFO: renamed from: ᔫ.ᡋ$㷘, reason: contains not printable characters */
    public class C1207 implements java.util.Iterator<java.util.Map.Entry<K, V>>, p041.C1202.InterfaceC1205<K, V> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> f5153;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f5154 = true;

        public C1207() {
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.f5154) {
                return p041.C1202.this.f5145 != null;
            }
            p041.C1202.C1204<K, V> c1204 = this.f5153;
            return (c1204 == null || c1204.f5151 == null) ? false : true;
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.util.Map.Entry<K, V> next() {
            if (this.f5154) {
                this.f5154 = false;
                this.f5153 = p041.C1202.this.f5145;
            } else {
                p041.C1202.C1204<K, V> c1204 = this.f5153;
                this.f5153 = c1204 != null ? c1204.f5151 : null;
            }
            return this.f5153;
        }

        @Override // p041.C1202.InterfaceC1205
        /* JADX INFO: renamed from: Ⲩ */
        public void mo5717(p041.C1202.C1204<K, V> c1204) {
            p041.C1202.C1204<K, V> c1205 = this.f5153;
            if (c1204 == c1205) {
                p041.C1202.C1204<K, V> c1206 = c1205.f5152;
                this.f5153 = c1206;
                this.f5154 = c1206 == null;
            }
        }
    }

    /* JADX INFO: renamed from: ᔫ.ᡋ$䊌, reason: contains not printable characters */
    public static abstract class AbstractC1208<K, V> implements java.util.Iterator<java.util.Map.Entry<K, V>>, p041.C1202.InterfaceC1205<K, V> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> f5156;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p041.C1202.C1204<K, V> f5157;

        public AbstractC1208(p041.C1202.C1204<K, V> c1204, p041.C1202.C1204<K, V> c1205) {
            this.f5156 = c1205;
            this.f5157 = c1204;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.f5157 != null;
        }

        /* JADX INFO: renamed from: ᡋ */
        public abstract p041.C1202.C1204<K, V> mo5715(p041.C1202.C1204<K, V> c1204);

        /* JADX INFO: renamed from: ⰼ */
        public abstract p041.C1202.C1204<K, V> mo5716(p041.C1202.C1204<K, V> c1204);

        @Override // p041.C1202.InterfaceC1205
        /* JADX INFO: renamed from: Ⲩ */
        public void mo5717(p041.C1202.C1204<K, V> c1204) {
            if (this.f5156 == c1204 && c1204 == this.f5157) {
                this.f5157 = null;
                this.f5156 = null;
            }
            p041.C1202.C1204<K, V> c1205 = this.f5156;
            if (c1205 == c1204) {
                this.f5156 = mo5715(c1205);
            }
            if (this.f5157 == c1204) {
                this.f5157 = m5720();
            }
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.util.Map.Entry<K, V> next() {
            p041.C1202.C1204<K, V> c1204 = this.f5157;
            this.f5157 = m5720();
            return c1204;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p041.C1202.C1204<K, V> m5720() {
            p041.C1202.C1204<K, V> c1204 = this.f5157;
            p041.C1202.C1204<K, V> c1205 = this.f5156;
            if (c1204 == c1205 || c1205 == null) {
                return null;
            }
            return mo5716(c1204);
        }
    }

    public java.util.Iterator<java.util.Map.Entry<K, V>> descendingIterator() {
        p041.C1202.C1203 c1203 = new p041.C1202.C1203(this.f5146, this.f5145);
        this.f5147.put(c1203, java.lang.Boolean.FALSE);
        return c1203;
    }

    public boolean equals(java.lang.Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof p041.C1202)) {
            return false;
        }
        p041.C1202 c1202 = (p041.C1202) obj;
        if (size() != c1202.size()) {
            return false;
        }
        java.util.Iterator<java.util.Map.Entry<K, V>> it = iterator();
        java.util.Iterator<java.util.Map.Entry<K, V>> it2 = c1202.iterator();
        while (it.hasNext() && it2.hasNext()) {
            java.util.Map.Entry<K, V> next = it.next();
            java.util.Map.Entry<K, V> next2 = it2.next();
            if ((next == null && next2 != null) || (next != null && !next.equals(next2))) {
                return false;
            }
        }
        return (it.hasNext() || it2.hasNext()) ? false : true;
    }

    public int hashCode() {
        java.util.Iterator<java.util.Map.Entry<K, V>> it = iterator();
        int iHashCode = 0;
        while (it.hasNext()) {
            iHashCode += it.next().hashCode();
        }
        return iHashCode;
    }

    @Override // java.lang.Iterable
    public java.util.Iterator<java.util.Map.Entry<K, V>> iterator() {
        p041.C1202.C1206 c1206 = new p041.C1202.C1206(this.f5145, this.f5146);
        this.f5147.put(c1206, java.lang.Boolean.FALSE);
        return c1206;
    }

    public int size() {
        return this.f5148;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("[");
        java.util.Iterator<java.util.Map.Entry<K, V>> it = iterator();
        while (it.hasNext()) {
            sb.append(it.next().toString());
            if (it.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append("]");
        return sb.toString();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p041.C1202.C1204<K, V> mo5708(K k) {
        p041.C1202.C1204<K, V> c1204 = this.f5145;
        while (c1204 != null && !c1204.f5149.equals(k)) {
            c1204 = c1204.f5151;
        }
        return c1204;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p041.C1202<K, V>.C1207 m5709() {
        p041.C1202<K, V>.C1207 c1207 = new p041.C1202.C1207();
        this.f5147.put(c1207, java.lang.Boolean.FALSE);
        return c1207;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public V mo5710(K k, V v) {
        p041.C1202.C1204<K, V> c1204Mo5708 = mo5708(k);
        if (c1204Mo5708 != null) {
            return c1204Mo5708.f5150;
        }
        m5714(k, v);
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.Map.Entry<K, V> m5711() {
        return this.f5145;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public V mo5712(K k) {
        p041.C1202.C1204<K, V> c1204Mo5708 = mo5708(k);
        if (c1204Mo5708 == null) {
            return null;
        }
        this.f5148--;
        if (!this.f5147.isEmpty()) {
            java.util.Iterator<p041.C1202.InterfaceC1205<K, V>> it = this.f5147.keySet().iterator();
            while (it.hasNext()) {
                it.next().mo5717(c1204Mo5708);
            }
        }
        p041.C1202.C1204<K, V> c1204 = c1204Mo5708.f5152;
        if (c1204 != null) {
            c1204.f5151 = c1204Mo5708.f5151;
        } else {
            this.f5145 = c1204Mo5708.f5151;
        }
        p041.C1202.C1204<K, V> c1205 = c1204Mo5708.f5151;
        if (c1205 != null) {
            c1205.f5152 = c1204;
        } else {
            this.f5146 = c1204;
        }
        c1204Mo5708.f5151 = null;
        c1204Mo5708.f5152 = null;
        return c1204Mo5708.f5150;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.Map.Entry<K, V> m5713() {
        return this.f5146;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p041.C1202.C1204<K, V> m5714(K k, V v) {
        p041.C1202.C1204<K, V> c1204 = new p041.C1202.C1204<>(k, v);
        this.f5148++;
        p041.C1202.C1204<K, V> c1205 = this.f5146;
        if (c1205 == null) {
            this.f5145 = c1204;
            this.f5146 = c1204;
            return c1204;
        }
        c1205.f5151 = c1204;
        c1204.f5152 = c1205;
        this.f5146 = c1204;
        return c1204;
    }
}
