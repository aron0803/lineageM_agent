package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0375 extends androidx.lifecycle.AbstractC0360 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.lifecycle.AbstractC0360.EnumC0362> f1478;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean f1479;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p041.C1209<androidx.lifecycle.InterfaceC0352, androidx.lifecycle.C0375.C0376> f1480;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.lifecycle.AbstractC0360.EnumC0362 f1481;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f1482;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f1483;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.ref.WeakReference<androidx.lifecycle.InterfaceC0380> f1484;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f1485;

    /* JADX INFO: renamed from: androidx.lifecycle.㭈$Ⲩ, reason: contains not printable characters */
    public static class C0376 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.lifecycle.InterfaceC0343 f1486;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.lifecycle.AbstractC0360.EnumC0362 f1487;

        public C0376(androidx.lifecycle.InterfaceC0352 interfaceC0352, androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
            this.f1486 = androidx.lifecycle.C0381.m1600(interfaceC0352);
            this.f1487 = enumC0362;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1597(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
            androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362M1557 = enumC0361.m1557();
            this.f1487 = androidx.lifecycle.C0375.m1584(this.f1487, enumC0362M1557);
            this.f1486.mo126(interfaceC0380, enumC0361);
            this.f1487 = enumC0362M1557;
        }
    }

    public C0375(androidx.lifecycle.InterfaceC0380 interfaceC0380) {
        this(interfaceC0380, true);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static androidx.lifecycle.AbstractC0360.EnumC0362 m1584(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362, androidx.lifecycle.AbstractC0360.EnumC0362 enumC0363) {
        return (enumC0363 == null || enumC0363.compareTo(enumC0362) >= 0) ? enumC0362 : enumC0363;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m1585(androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        m1590("handleLifecycleEvent");
        m1593(enumC0361.m1557());
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m1586() {
        androidx.lifecycle.InterfaceC0380 interfaceC0380 = this.f1484.get();
        if (interfaceC0380 == null) {
            throw new java.lang.IllegalStateException("LifecycleOwner of this LifecycleRegistry is alreadygarbage collected. It is too late to change lifecycle state.");
        }
        while (!m1588()) {
            this.f1483 = false;
            if (this.f1481.compareTo(this.f1480.m5711().getValue().f1487) < 0) {
                m1592(interfaceC0380);
            }
            java.util.Map.Entry<androidx.lifecycle.InterfaceC0352, androidx.lifecycle.C0375.C0376> entryM5713 = this.f1480.m5713();
            if (!this.f1483 && entryM5713 != null && this.f1481.compareTo(entryM5713.getValue().f1487) > 0) {
                m1591(interfaceC0380);
            }
        }
        this.f1483 = false;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m1587(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
        m1590("setCurrentState");
        m1593(enumC0362);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean m1588() {
        if (this.f1480.size() == 0) {
            return true;
        }
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362 = this.f1480.m5711().getValue().f1487;
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0363 = this.f1480.m5713().getValue().f1487;
        return enumC0362 == enumC0363 && this.f1481 == enumC0363;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m1589(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
        this.f1478.add(enumC0362);
    }

    @Override // androidx.lifecycle.AbstractC0360
    /* JADX INFO: renamed from: ᡋ */
    public androidx.lifecycle.AbstractC0360.EnumC0362 mo1552() {
        return this.f1481;
    }

    @Override // androidx.lifecycle.AbstractC0360
    /* JADX INFO: renamed from: ⰼ */
    public void mo1553(androidx.lifecycle.InterfaceC0352 interfaceC0352) {
        m1590("removeObserver");
        this.f1480.mo5712(interfaceC0352);
    }

    @android.annotation.SuppressLint({"RestrictedApi"})
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m1590(java.lang.String str) {
        if (!this.f1479 || p050.C1307.m6042().mo6039()) {
            return;
        }
        throw new java.lang.IllegalStateException("Method " + str + " must be called on the main thread");
    }

    @Override // androidx.lifecycle.AbstractC0360
    /* JADX INFO: renamed from: Ⲩ */
    public void mo1554(androidx.lifecycle.InterfaceC0352 interfaceC0352) {
        androidx.lifecycle.InterfaceC0380 interfaceC0380;
        m1590("addObserver");
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362 = this.f1481;
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0363 = androidx.lifecycle.AbstractC0360.EnumC0362.DESTROYED;
        if (enumC0362 != enumC0363) {
            enumC0363 = androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED;
        }
        androidx.lifecycle.C0375.C0376 c0376 = new androidx.lifecycle.C0375.C0376(interfaceC0352, enumC0363);
        if (this.f1480.mo5710(interfaceC0352, c0376) == null && (interfaceC0380 = this.f1484.get()) != null) {
            boolean z = this.f1485 != 0 || this.f1482;
            androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362M1596 = m1596(interfaceC0352);
            this.f1485++;
            while (c0376.f1487.compareTo(enumC0362M1596) < 0 && this.f1480.contains(interfaceC0352)) {
                m1589(c0376.f1487);
                androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361M1556 = androidx.lifecycle.AbstractC0360.EnumC0361.m1556(c0376.f1487);
                if (enumC0361M1556 == null) {
                    throw new java.lang.IllegalStateException("no event up from " + c0376.f1487);
                }
                c0376.m1597(interfaceC0380, enumC0361M1556);
                m1595();
                enumC0362M1596 = m1596(interfaceC0352);
            }
            if (!z) {
                m1586();
            }
            this.f1485--;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m1591(androidx.lifecycle.InterfaceC0380 interfaceC0380) {
        p041.C1202<androidx.lifecycle.InterfaceC0352, androidx.lifecycle.C0375.C0376>.C1207 c1207M5709 = this.f1480.m5709();
        while (c1207M5709.hasNext() && !this.f1483) {
            java.util.Map.Entry next = c1207M5709.next();
            androidx.lifecycle.C0375.C0376 c0376 = (androidx.lifecycle.C0375.C0376) next.getValue();
            while (c0376.f1487.compareTo(this.f1481) < 0 && !this.f1483 && this.f1480.contains((androidx.lifecycle.InterfaceC0352) next.getKey())) {
                m1589(c0376.f1487);
                androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361M1556 = androidx.lifecycle.AbstractC0360.EnumC0361.m1556(c0376.f1487);
                if (enumC0361M1556 == null) {
                    throw new java.lang.IllegalStateException("no event up from " + c0376.f1487);
                }
                c0376.m1597(interfaceC0380, enumC0361M1556);
                m1595();
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m1592(androidx.lifecycle.InterfaceC0380 interfaceC0380) {
        java.util.Iterator<java.util.Map.Entry<androidx.lifecycle.InterfaceC0352, androidx.lifecycle.C0375.C0376>> itDescendingIterator = this.f1480.descendingIterator();
        while (itDescendingIterator.hasNext() && !this.f1483) {
            java.util.Map.Entry<androidx.lifecycle.InterfaceC0352, androidx.lifecycle.C0375.C0376> next = itDescendingIterator.next();
            androidx.lifecycle.C0375.C0376 value = next.getValue();
            while (value.f1487.compareTo(this.f1481) > 0 && !this.f1483 && this.f1480.contains(next.getKey())) {
                androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361M1555 = androidx.lifecycle.AbstractC0360.EnumC0361.m1555(value.f1487);
                if (enumC0361M1555 == null) {
                    throw new java.lang.IllegalStateException("no event down from " + value.f1487);
                }
                m1589(enumC0361M1555.m1557());
                value.m1597(interfaceC0380, enumC0361M1555);
                m1595();
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m1593(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
        if (this.f1481 == enumC0362) {
            return;
        }
        this.f1481 = enumC0362;
        if (this.f1482 || this.f1485 != 0) {
            this.f1483 = true;
            return;
        }
        this.f1482 = true;
        m1586();
        this.f1482 = false;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m1594(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
        m1590("markState");
        m1587(enumC0362);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m1595() {
        java.util.ArrayList<androidx.lifecycle.AbstractC0360.EnumC0362> arrayList = this.f1478;
        arrayList.remove(arrayList.size() - 1);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final androidx.lifecycle.AbstractC0360.EnumC0362 m1596(androidx.lifecycle.InterfaceC0352 interfaceC0352) {
        java.util.Map.Entry<androidx.lifecycle.InterfaceC0352, androidx.lifecycle.C0375.C0376> entryM5721 = this.f1480.m5721(interfaceC0352);
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362 = null;
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0363 = entryM5721 != null ? entryM5721.getValue().f1487 : null;
        if (!this.f1478.isEmpty()) {
            java.util.ArrayList<androidx.lifecycle.AbstractC0360.EnumC0362> arrayList = this.f1478;
            enumC0362 = arrayList.get(arrayList.size() - 1);
        }
        return m1584(m1584(this.f1481, enumC0363), enumC0362);
    }

    public C0375(androidx.lifecycle.InterfaceC0380 interfaceC0380, boolean z) {
        this.f1480 = new p041.C1209<>();
        this.f1485 = 0;
        this.f1482 = false;
        this.f1483 = false;
        this.f1478 = new java.util.ArrayList<>();
        this.f1484 = new java.lang.ref.WeakReference<>(interfaceC0380);
        this.f1481 = androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED;
        this.f1479 = z;
    }
}
