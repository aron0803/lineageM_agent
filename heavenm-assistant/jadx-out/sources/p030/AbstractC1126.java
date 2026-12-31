package p030;

/* JADX INFO: renamed from: ᐔ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1126 extends p005.AbstractC0836.AbstractC0838 implements p005.AbstractC0836.InterfaceC0839 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final byte[] f4857;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.util.List<java.lang.String> f4858 = new java.util.ArrayList(0);

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.lang.String f4859;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.concurrent.Executor f4863;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p005.AbstractC0836.InterfaceC0842 f4864;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.List<p030.InterfaceC1132> f4862 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<java.lang.String> f4860 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<java.lang.String> f4861 = f4858;

    static {
        java.lang.String string = java.util.UUID.randomUUID().toString();
        f4859 = string;
        f4857 = java.lang.String.format("__RET=$?;echo %1$s;echo %1$s >&2;echo $__RET;unset __RET\n", string).getBytes(java.nio.charset.StandardCharsets.UTF_8);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p005.AbstractC0836.AbstractC0838 m5305(java.util.List<java.lang.String> list) {
        this.f4860 = list;
        this.f4861 = f4858;
        return this;
    }

    @Override // p005.AbstractC0836.InterfaceC0839
    /* JADX INFO: renamed from: ᡋ */
    public void mo4370(java.io.OutputStream outputStream, java.io.InputStream inputStream, java.io.InputStream inputStream2) {
        java.util.List<java.lang.String> list;
        java.util.List<java.lang.String> listSynchronizedList = this.f4860;
        java.util.List<java.lang.String> list2 = f4858;
        boolean z = listSynchronizedList == list2;
        boolean z2 = this.f4861 == list2;
        java.util.List<java.lang.String> list3 = null;
        if (z) {
            listSynchronizedList = this.f4864 == null ? null : new java.util.ArrayList<>();
        }
        if (z2) {
            list = p005.AbstractC0836.f3689 ? listSynchronizedList : null;
        } else {
            list = this.f4861;
        }
        if (listSynchronizedList != null && listSynchronizedList == list && !p030.C1115.m5287(listSynchronizedList)) {
            listSynchronizedList = java.util.Collections.synchronizedList(listSynchronizedList);
            list = listSynchronizedList;
        }
        java.util.concurrent.FutureTask futureTask = new java.util.concurrent.FutureTask(new p030.AbstractCallableC1117.C1118(inputStream, listSynchronizedList));
        java.util.concurrent.FutureTask futureTask2 = new java.util.concurrent.FutureTask(new p030.AbstractCallableC1117.C1119(inputStream2, list));
        p005.AbstractC0836.f3687.execute(futureTask);
        p005.AbstractC0836.f3687.execute(futureTask2);
        p030.C1116 c1116 = new p030.C1116();
        try {
            java.util.Iterator<p030.InterfaceC1132> it = this.f4862.iterator();
            while (it.hasNext()) {
                it.next().mo5296(outputStream);
            }
            outputStream.write(f4857);
            outputStream.flush();
            int iIntValue = ((java.lang.Integer) futureTask.get()).intValue();
            futureTask2.get();
            c1116.f4843 = iIntValue;
            c1116.f4844 = listSynchronizedList;
            if (!z2) {
                list3 = this.f4861;
            }
            c1116.f4842 = list3;
        } catch (java.io.IOException e) {
            e = e;
            p030.C1115.m5285(e);
        } catch (java.lang.InterruptedException e2) {
            e = e2;
            p030.C1115.m5285(e);
        } catch (java.util.concurrent.ExecutionException e3) {
            e = e3;
            p030.C1115.m5285(e);
        }
        m5306();
        m5307(c1116);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m5306() {
        java.util.Iterator<p030.InterfaceC1132> it = this.f4862.iterator();
        while (it.hasNext()) {
            it.next().close();
        }
    }

    /* JADX INFO: renamed from: Ⲩ */
    public void mo4371() {
        m5306();
        m5307(new p030.C1116());
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m5307(final p030.C1116 c1116) {
        p005.AbstractC0836.InterfaceC0842 interfaceC0842 = this.f4864;
        if (interfaceC0842 != null) {
            java.util.concurrent.Executor executor = this.f4863;
            if (executor == null) {
                interfaceC0842.mo4379(c1116);
            } else {
                executor.execute(new java.lang.Runnable() { // from class: ᐔ.ⰼ
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f4848.f4864.mo4379(c1116);
                    }
                });
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p005.AbstractC0836.AbstractC0838 m5308(java.lang.String... strArr) {
        if (strArr != null && strArr.length > 0) {
            this.f4862.add(new p030.C1120(strArr));
        }
        return this;
    }
}
