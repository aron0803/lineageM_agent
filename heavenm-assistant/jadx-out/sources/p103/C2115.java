package p103;

/* JADX INFO: renamed from: 㝨.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2115 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public java.lang.Runnable f10119;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @javax.annotation.Nullable
    public java.util.concurrent.ExecutorService f10123;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f10121 = 64;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f10118 = 5;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.Deque<p103.C2143.C2144> f10124 = new java.util.ArrayDeque();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.Deque<p103.C2143.C2144> f10120 = new java.util.ArrayDeque();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.util.Deque<p103.C2143> f10122 = new java.util.ArrayDeque();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public synchronized java.util.concurrent.ExecutorService m7664() {
        try {
            if (this.f10123 == null) {
                this.f10123 = new java.util.concurrent.ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.SynchronousQueue(), p011.C0866.m4460("OkHttp Dispatcher", false));
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return this.f10123;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final <T> void m7665(java.util.Deque<T> deque, T t) {
        java.lang.Runnable runnable;
        synchronized (this) {
            if (!deque.remove(t)) {
                throw new java.lang.AssertionError("Call wasn't in-flight!");
            }
            runnable = this.f10119;
        }
        if (m7666() || runnable == null) {
            return;
        }
        runnable.run();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean m7666() {
        int i;
        boolean z;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        synchronized (this) {
            try {
                java.util.Iterator<p103.C2143.C2144> it = this.f10124.iterator();
                while (it.hasNext()) {
                    p103.C2143.C2144 next = it.next();
                    if (this.f10120.size() >= this.f10121) {
                        break;
                    }
                    if (next.m7826().get() < this.f10118) {
                        it.remove();
                        next.m7826().incrementAndGet();
                        arrayList.add(next);
                        this.f10120.add(next);
                    }
                }
                z = m7668() > 0;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        int size = arrayList.size();
        for (i = 0; i < size; i++) {
            ((p103.C2143.C2144) arrayList.get(i)).m7827(m7664());
        }
        return z;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public synchronized void m7667(p103.C2143 c2143) {
        this.f10122.add(c2143);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public synchronized int m7668() {
        return this.f10120.size() + this.f10122.size();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m7669(p103.C2143.C2144 c2144) {
        c2144.m7826().decrementAndGet();
        m7665(this.f10120, c2144);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m7670(p103.C2143 c2143) {
        m7665(this.f10122, c2143);
    }
}
