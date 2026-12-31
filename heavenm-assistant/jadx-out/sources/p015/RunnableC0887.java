package p015;

/* JADX INFO: renamed from: ॴ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class RunnableC0887 implements java.lang.Runnable {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.net.ServerSocket f4329;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p015.RunnableC0887.InterfaceC0888 f4332;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.Thread f4333;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.Object f4328 = new java.lang.Object();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f4330 = false;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f4331 = false;

    /* JADX INFO: renamed from: ॴ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0888 {
        /* JADX INFO: renamed from: ⰼ */
        void mo4201(java.lang.String str);
    }

    public RunnableC0887(int i, p015.RunnableC0887.InterfaceC0888 interfaceC0888) {
        this.f4329 = new java.net.ServerSocket(i);
        this.f4332 = interfaceC0888;
        java.lang.Thread thread = new java.lang.Thread(this);
        this.f4333 = thread;
        thread.start();
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f4331 = true;
        while (!java.lang.Thread.currentThread().isInterrupted()) {
            java.net.ServerSocket serverSocket = this.f4329;
            if (serverSocket != null) {
                try {
                    java.net.Socket socketAccept = serverSocket.accept();
                    byte[] bArr = new byte[1024];
                    java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
                    long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
                    java.io.InputStream inputStream = socketAccept.getInputStream();
                    java.lang.String string = "";
                    while (!this.f4330 && java.lang.System.currentTimeMillis() - jCurrentTimeMillis <= 1000) {
                        if (inputStream.available() > 0) {
                            int i = inputStream.read(bArr);
                            if (i < 0) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, i);
                            string = byteArrayOutputStream.toString(p067.C1497.m6528("W8bjQx0=\n", "DpKlbiVa7zu+hUfNFZMxy9iXOhJtXcvIaR4SbRN01EM=\n"));
                            if (string.contains(p067.C1497.m6528("Ra4Et5AM4Q==\n", "aINh2fQhzO6PFXTGXKkC+SkKcdrNlUEd2IhNEekuHmg=\n"))) {
                                string = string.substring(0, string.indexOf(p067.C1497.m6528("2utFqHo8jQ==\n", "98Ygxh4RoNTqkj38TLuR9ZiYxTWns7Ju1HVtn1lV0Cw=\n")));
                                break;
                            }
                        }
                    }
                    if (!"".equals(string)) {
                        this.f4332.mo4201(string);
                    }
                    byteArrayOutputStream.close();
                    inputStream.close();
                    socketAccept.close();
                } catch (java.io.IOException e) {
                    e.printStackTrace();
                }
            }
        }
        this.f4331 = false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m4687() {
        this.f4330 = true;
        java.lang.Thread thread = this.f4333;
        if (thread != null) {
            thread.interrupt();
            this.f4333 = null;
        }
        java.net.ServerSocket serverSocket = this.f4329;
        if (serverSocket != null) {
            try {
                serverSocket.close();
            } catch (java.io.IOException e) {
                e.printStackTrace();
            }
            this.f4329 = null;
        }
    }
}
