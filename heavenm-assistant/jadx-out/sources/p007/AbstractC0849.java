package p007;

/* JADX INFO: renamed from: ڙ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0849 extends java.lang.Thread implements com.gamebot.sdk.listener.BaseScriptThreadListener {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.nio.channels.Selector f3716;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f3718;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p007.AbstractC0849.InterfaceC0850 f3719;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.nio.channels.SocketChannel f3721;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public com.gamebot.sdk.client.component.TouchComponent f3722;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public com.gamebot.sdk.client.component.C0532 f3723;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f3720 = false;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f3717 = false;

    /* JADX INFO: renamed from: ڙ.ᡋ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0850 {
        /* JADX INFO: renamed from: ⱍ */
        void mo4203();

        /* JADX INFO: renamed from: 㫗 */
        void mo4230(java.lang.String str, java.lang.String str2);
    }

    public AbstractC0849(android.content.Context context, p007.AbstractC0849.InterfaceC0850 interfaceC0850) {
        this.f3718 = new java.lang.ref.WeakReference<>(context);
        this.f3719 = interfaceC0850;
    }

    @Override // com.gamebot.sdk.listener.BaseScriptThreadListener
    public java.nio.channels.SocketChannel getChannel() {
        return this.f3721;
    }

    @Override // com.gamebot.sdk.listener.BaseScriptThreadListener
    public android.content.Context getContext() {
        return this.f3718.get();
    }

    @Override // com.gamebot.sdk.listener.BaseScriptThreadListener
    public java.nio.channels.Selector getSelector() {
        return this.f3716;
    }

    @Override // java.lang.Thread
    public void interrupt() {
        super.interrupt();
        this.f3720 = true;
    }

    @Override // java.lang.Thread, com.gamebot.sdk.listener.BaseScriptThreadListener
    public boolean isInterrupted() {
        return this.f3720;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m4383(int i, java.lang.String str) {
        p144.C2759 c2759;
        java.lang.String strM4397 = m4397(new p061.C1425(202, i, str));
        if (strM4397.isEmpty() || (c2759 = (p144.C2759) p086.C1742.m7105(strM4397, p144.C2759.class)) == null) {
            return false;
        }
        return c2759.m9807();
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m4384(final int i) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: ڙ.Ⲩ
            @Override // java.lang.Runnable
            public final void run() {
                this.f3724.m4388(i);
            }
        });
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m4385(java.lang.String str) {
        this.f3719.mo4230(mo4389(), str);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m4386(java.lang.String str) {
        android.content.Context context = getContext();
        try {
            context.startActivity(context.getPackageManager().getLaunchIntentForPackage(str));
        } catch (java.lang.NullPointerException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m4387(boolean z) {
        this.f3717 = z;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final /* synthetic */ void m4388(int i) {
        android.widget.Toast.makeText(getContext(), i, 0).show();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public abstract java.lang.String mo4389();

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m4390(java.lang.String str) {
        p005.AbstractC0836.m4363("am force-stop " + str).mo4369();
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m4391(int i) {
        m4397(new p061.C1430(12, i));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo4392(int i) {
        try {
            java.lang.Thread.sleep(i);
        } catch (java.lang.InterruptedException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m4393(int i) {
        m4397(new p061.C1418(13, i));
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m4394() {
        interrupt();
        m4384(com.gamebot.sdk.C0542.f2341);
        p007.AbstractC0849.InterfaceC0850 interfaceC0850 = this.f3719;
        if (interfaceC0850 != null) {
            interfaceC0850.mo4203();
        }
        try {
            java.nio.channels.Selector selector = this.f3716;
            if (selector != null) {
                selector.close();
                this.f3716 = null;
            }
            java.nio.channels.SocketChannel socketChannel = this.f3721;
            if (socketChannel != null) {
                socketChannel.close();
                this.f3721 = null;
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m4395() {
        if (this.f3718.get() == null) {
            return false;
        }
        m4384(com.gamebot.sdk.C0542.f2342);
        mo4392(2500);
        if (!m4399()) {
            m4384(com.gamebot.sdk.C0542.f2338);
            m4394();
            return false;
        }
        this.f3722 = new com.gamebot.sdk.client.component.TouchComponent(this);
        this.f3723 = new com.gamebot.sdk.client.component.C0532(this);
        mo4400();
        return true;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.String m4396(java.lang.String str) {
        int iIndexOf;
        if (str == null || (iIndexOf = str.indexOf(47)) < 0) {
            return null;
        }
        int i = iIndexOf - 1;
        while (i >= 0 && str.charAt(i) != ' ') {
            i--;
        }
        return str.substring(i + 1, iIndexOf);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public java.lang.String m4397(java.lang.Object obj) {
        java.lang.String strM7106 = p086.C1742.m7106(obj);
        if (this.f3721 != null) {
            try {
                this.f3721.write(java.nio.ByteBuffer.wrap((strM7106 + "--end--").getBytes()));
                this.f3721.register(this.f3716, 1);
                this.f3716.select();
                java.lang.StringBuilder sb = new java.lang.StringBuilder();
                java.nio.ByteBuffer byteBufferAllocate = java.nio.ByteBuffer.allocate(1024);
                long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
                do {
                    int i = this.f3721.read(byteBufferAllocate);
                    if (i <= 0) {
                        if (i != -1) {
                            break;
                        }
                        break;
                    }
                    sb.append(new java.lang.String(byteBufferAllocate.array(), 0, i, "UTF-8"));
                    if (sb.indexOf("--end--") >= 0) {
                        return sb.substring(0, sb.indexOf("--end--"));
                    }
                } while (java.lang.System.currentTimeMillis() - jCurrentTimeMillis < 5000);
            } catch (java.io.IOException e) {
                e.printStackTrace();
                return "";
            }
        }
        return "";
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m4398(java.lang.String str) {
        return p086.C1743.m7107(str);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m4399() {
        if (this.f3721 != null) {
            return true;
        }
        int i = 0;
        while (i < 10) {
            try {
                this.f3721 = java.nio.channels.SocketChannel.open();
                this.f3716 = java.nio.channels.Selector.open();
                this.f3721.configureBlocking(false);
                this.f3721.register(this.f3716, 8);
                this.f3721.connect(new java.net.InetSocketAddress("127.0.0.1", com.gamebot.sdk.C0539.m2595()));
                this.f3716.select();
                this.f3721.finishConnect();
                return true;
            } catch (java.io.IOException e) {
                e.printStackTrace();
                i++;
                mo4392(500);
            }
        }
        try {
            java.nio.channels.Selector selector = this.f3716;
            if (selector != null) {
                selector.close();
                this.f3716 = null;
            }
            java.nio.channels.SocketChannel socketChannel = this.f3721;
            if (socketChannel != null) {
                socketChannel.close();
                this.f3721 = null;
            }
        } catch (java.io.IOException e2) {
            e2.printStackTrace();
        }
        return false;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public abstract void mo4400();

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int m4401(java.lang.String str) {
        try {
            return java.lang.Integer.parseInt(str.trim());
        } catch (java.lang.NumberFormatException unused) {
            return 0;
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String m4402() {
        p005.AbstractC0836.AbstractC0841 abstractC0841Mo4369 = p005.AbstractC0836.m4363("dumpsys window | grep mFocusedApp").mo4369();
        if (!abstractC0841Mo4369.m4378()) {
            return null;
        }
        java.util.List<java.lang.String> listMo4376 = abstractC0841Mo4369.mo4376();
        java.lang.String strM4396 = "";
        for (int i = 0; i < listMo4376.size(); i++) {
            strM4396 = m4396(listMo4376.get(i));
        }
        return strM4396;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m4403() {
        return this.f3717;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m4404(java.io.InputStream inputStream, java.lang.String str) {
        try {
            byte[] bArr = new byte[1024];
            java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(str);
            while (true) {
                try {
                    int i = inputStream.read(bArr);
                    if (i <= 0) {
                        fileOutputStream.close();
                        return true;
                    }
                    fileOutputStream.write(bArr, 0, i);
                } catch (java.lang.Throwable th) {
                    fileOutputStream.close();
                    throw th;
                }
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
            return false;
        }
    }
}
