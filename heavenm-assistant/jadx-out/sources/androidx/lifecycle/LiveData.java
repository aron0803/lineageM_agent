package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public abstract class LiveData<T> {

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final java.lang.Object f1418 = new java.lang.Object();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f1419;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f1420;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public volatile java.lang.Object f1423;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f1425;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f1426;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.lang.Runnable f1427;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public volatile java.lang.Object f1428;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f1424 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p041.C1202<androidx.lifecycle.InterfaceC0344<? super T>, androidx.lifecycle.LiveData<T>.AbstractC0339> f1421 = new p041.C1202<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f1422 = 0;

    public class LifecycleBoundObserver extends androidx.lifecycle.LiveData<T>.AbstractC0339 implements androidx.lifecycle.InterfaceC0343 {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ androidx.lifecycle.LiveData f1429;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final androidx.lifecycle.InterfaceC0380 f1430;

        @Override // androidx.lifecycle.LiveData.AbstractC0339
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public void mo1521() {
            this.f1430.mo120().mo1553(this);
        }

        @Override // androidx.lifecycle.InterfaceC0343
        /* JADX INFO: renamed from: 㫗 */
        public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
            androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362Mo1552 = this.f1430.mo120().mo1552();
            if (enumC0362Mo1552 == androidx.lifecycle.AbstractC0360.EnumC0362.DESTROYED) {
                this.f1429.mo1513(this.f1434);
                return;
            }
            androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362 = null;
            while (enumC0362 != enumC0362Mo1552) {
                m1523(mo1522());
                enumC0362 = enumC0362Mo1552;
                enumC0362Mo1552 = this.f1430.mo120().mo1552();
            }
        }

        @Override // androidx.lifecycle.LiveData.AbstractC0339
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean mo1522() {
            return this.f1430.mo120().mo1552().m1558(androidx.lifecycle.AbstractC0360.EnumC0362.STARTED);
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.LiveData$ᡋ, reason: contains not printable characters */
    public class C0338 extends androidx.lifecycle.LiveData<T>.AbstractC0339 {
        public C0338(androidx.lifecycle.InterfaceC0344<? super T> interfaceC0344) {
            super(interfaceC0344);
        }

        @Override // androidx.lifecycle.LiveData.AbstractC0339
        /* JADX INFO: renamed from: 䅮 */
        public boolean mo1522() {
            return true;
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.LiveData$ⰼ, reason: contains not printable characters */
    public abstract class AbstractC0339 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f1432;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1433 = -1;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.lifecycle.InterfaceC0344<? super T> f1434;

        public AbstractC0339(androidx.lifecycle.InterfaceC0344<? super T> interfaceC0344) {
            this.f1434 = interfaceC0344;
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m1523(boolean z) {
            if (z == this.f1432) {
                return;
            }
            this.f1432 = z;
            androidx.lifecycle.LiveData.this.m1515(z ? 1 : -1);
            if (this.f1432) {
                androidx.lifecycle.LiveData.this.m1519(this);
            }
        }

        /* JADX INFO: renamed from: ᜩ */
        public void mo1521() {
        }

        /* JADX INFO: renamed from: 䅮 */
        public abstract boolean mo1522();
    }

    /* JADX INFO: renamed from: androidx.lifecycle.LiveData$Ⲩ, reason: contains not printable characters */
    public class RunnableC0340 implements java.lang.Runnable {
        public RunnableC0340() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public void run() {
            java.lang.Object obj;
            synchronized (androidx.lifecycle.LiveData.this.f1424) {
                obj = androidx.lifecycle.LiveData.this.f1423;
                androidx.lifecycle.LiveData.this.f1423 = androidx.lifecycle.LiveData.f1418;
            }
            androidx.lifecycle.LiveData.this.mo1514(obj);
        }
    }

    public LiveData() {
        java.lang.Object obj = f1418;
        this.f1423 = obj;
        this.f1427 = new androidx.lifecycle.LiveData.RunnableC0340();
        this.f1428 = obj;
        this.f1425 = -1;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m1512(java.lang.String str) {
        if (p050.C1307.m6042().mo6039()) {
            return;
        }
        throw new java.lang.IllegalStateException("Cannot invoke " + str + " on a background thread");
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo1513(androidx.lifecycle.InterfaceC0344<? super T> interfaceC0344) {
        m1512("removeObserver");
        androidx.lifecycle.LiveData<T>.AbstractC0339 abstractC0339Mo5712 = this.f1421.mo5712(interfaceC0344);
        if (abstractC0339Mo5712 == null) {
            return;
        }
        abstractC0339Mo5712.mo1521();
        abstractC0339Mo5712.m1523(false);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void mo1514(T t) {
        m1512("setValue");
        this.f1425++;
        this.f1428 = t;
        m1519(null);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1515(int i) {
        int i2 = this.f1422;
        this.f1422 = i + i2;
        if (this.f1426) {
            return;
        }
        this.f1426 = true;
        while (true) {
            try {
                int i3 = this.f1422;
                if (i2 == i3) {
                    this.f1426 = false;
                    return;
                }
                boolean z = i2 == 0 && i3 > 0;
                boolean z2 = i2 > 0 && i3 == 0;
                if (z) {
                    mo1517();
                } else if (z2) {
                    mo1518();
                }
                i2 = i3;
            } catch (java.lang.Throwable th) {
                this.f1426 = false;
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m1516(androidx.lifecycle.LiveData<T>.AbstractC0339 abstractC0339) {
        if (abstractC0339.f1432) {
            if (!abstractC0339.mo1522()) {
                abstractC0339.m1523(false);
                return;
            }
            int i = abstractC0339.f1433;
            int i2 = this.f1425;
            if (i >= i2) {
                return;
            }
            abstractC0339.f1433 = i2;
            abstractC0339.f1434.mo1464((java.lang.Object) this.f1428);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo1517() {
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo1518() {
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m1519(androidx.lifecycle.LiveData<T>.AbstractC0339 abstractC0339) {
        if (this.f1419) {
            this.f1420 = true;
            return;
        }
        this.f1419 = true;
        do {
            this.f1420 = false;
            if (abstractC0339 != null) {
                m1516(abstractC0339);
                abstractC0339 = null;
            } else {
                p041.C1202<androidx.lifecycle.InterfaceC0344<? super T>, androidx.lifecycle.LiveData<T>.AbstractC0339>.C1207 c1207M5709 = this.f1421.m5709();
                while (c1207M5709.hasNext()) {
                    m1516((androidx.lifecycle.LiveData.AbstractC0339) c1207M5709.next().getValue());
                    if (this.f1420) {
                        break;
                    }
                }
            }
        } while (this.f1420);
        this.f1419 = false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1520(androidx.lifecycle.InterfaceC0344<? super T> interfaceC0344) {
        m1512("observeForever");
        androidx.lifecycle.LiveData.C0338 c0338 = new androidx.lifecycle.LiveData.C0338(interfaceC0344);
        androidx.lifecycle.LiveData<T>.AbstractC0339 abstractC0339Mo5710 = this.f1421.mo5710(interfaceC0344, c0338);
        if (abstractC0339Mo5710 instanceof androidx.lifecycle.LiveData.LifecycleBoundObserver) {
            throw new java.lang.IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (abstractC0339Mo5710 != null) {
            return;
        }
        c0338.m1523(true);
    }
}
