package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0183 extends androidx.emoji2.text.C0204.AbstractC0208 {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final androidx.emoji2.text.C0183.C0185 f884 = new androidx.emoji2.text.C0183.C0185();

    /* JADX INFO: renamed from: androidx.emoji2.text.ᜩ$ᡋ, reason: contains not printable characters */
    public static class C0184 implements androidx.emoji2.text.C0204.InterfaceC0212 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public androidx.emoji2.text.C0204.AbstractC0205 f885;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public android.database.ContentObserver f886;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p021.C1016 f887;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final androidx.emoji2.text.C0183.C0185 f888;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public java.util.concurrent.Executor f889;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.Context f890;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public java.util.concurrent.ThreadPoolExecutor f891;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final java.lang.Object f892 = new java.lang.Object();

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public java.lang.Runnable f893;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.os.Handler f894;

        public C0184(android.content.Context context, p021.C1016 c1016, androidx.emoji2.text.C0183.C0185 c0185) {
            p132.C2588.m9308(context, "Context cannot be null");
            p132.C2588.m9308(c1016, "FontRequest cannot be null");
            this.f890 = context.getApplicationContext();
            this.f887 = c1016;
            this.f888 = c0185;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m845() {
            synchronized (this.f892) {
                try {
                    this.f885 = null;
                    android.database.ContentObserver contentObserver = this.f886;
                    if (contentObserver != null) {
                        this.f888.m851(this.f890, contentObserver);
                        this.f886 = null;
                    }
                    android.os.Handler handler = this.f894;
                    if (handler != null) {
                        handler.removeCallbacks(this.f893);
                    }
                    this.f894 = null;
                    java.util.concurrent.ThreadPoolExecutor threadPoolExecutor = this.f891;
                    if (threadPoolExecutor != null) {
                        threadPoolExecutor.shutdown();
                    }
                    this.f889 = null;
                    this.f891 = null;
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m846() {
            synchronized (this.f892) {
                try {
                    if (this.f885 == null) {
                        return;
                    }
                    try {
                        p021.C1004.C1005 c1005M849 = m849();
                        int iM4929 = c1005M849.m4929();
                        if (iM4929 == 2) {
                            synchronized (this.f892) {
                            }
                        }
                        if (iM4929 != 0) {
                            throw new java.lang.RuntimeException("fetchFonts result is not OK. (" + iM4929 + ")");
                        }
                        try {
                            p129.C2573.m9283("EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface");
                            android.graphics.Typeface typefaceM852 = this.f888.m852(this.f890, c1005M849);
                            java.nio.ByteBuffer byteBufferM5223 = p029.C1096.m5223(this.f890, null, c1005M849.m4932());
                            if (byteBufferM5223 == null || typefaceM852 == null) {
                                throw new java.lang.RuntimeException("Unable to open file.");
                            }
                            androidx.emoji2.text.C0215 c0215M939 = androidx.emoji2.text.C0215.m939(typefaceM852, byteBufferM5223);
                            p129.C2573.m9282();
                            synchronized (this.f892) {
                                try {
                                    androidx.emoji2.text.C0204.AbstractC0205 abstractC0205 = this.f885;
                                    if (abstractC0205 != null) {
                                        abstractC0205.mo840(c0215M939);
                                    }
                                } catch (java.lang.Throwable th) {
                                    throw th;
                                }
                            }
                            m845();
                        } catch (java.lang.Throwable th2) {
                            p129.C2573.m9282();
                            throw th2;
                        }
                    } catch (java.lang.Throwable th3) {
                        synchronized (this.f892) {
                            try {
                                androidx.emoji2.text.C0204.AbstractC0205 abstractC0206 = this.f885;
                                if (abstractC0206 != null) {
                                    abstractC0206.mo841(th3);
                                }
                                m845();
                            } catch (java.lang.Throwable th4) {
                                throw th4;
                            }
                        }
                    }
                } catch (java.lang.Throwable th5) {
                    throw th5;
                }
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void m847(java.util.concurrent.Executor executor) {
            synchronized (this.f892) {
                this.f889 = executor;
            }
        }

        @Override // androidx.emoji2.text.C0204.InterfaceC0212
        /* JADX INFO: renamed from: Ⲩ */
        public void mo839(androidx.emoji2.text.C0204.AbstractC0205 abstractC0205) {
            p132.C2588.m9308(abstractC0205, "LoaderCallback cannot be null");
            synchronized (this.f892) {
                this.f885 = abstractC0205;
            }
            m848();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m848() {
            synchronized (this.f892) {
                try {
                    if (this.f885 == null) {
                        return;
                    }
                    if (this.f889 == null) {
                        java.util.concurrent.ThreadPoolExecutor threadPoolExecutorM854 = androidx.emoji2.text.C0187.m854("emojiCompat");
                        this.f891 = threadPoolExecutorM854;
                        this.f889 = threadPoolExecutorM854;
                    }
                    this.f889.execute(new java.lang.Runnable() { // from class: androidx.emoji2.text.䅮
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f958.m846();
                        }
                    });
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p021.C1004.C1005 m849() {
            try {
                p021.C1004.C1007 c1007M850 = this.f888.m850(this.f890, this.f887);
                if (c1007M850.m4938() == 0) {
                    p021.C1004.C1005[] c1005ArrM4937 = c1007M850.m4937();
                    if (c1005ArrM4937 == null || c1005ArrM4937.length == 0) {
                        throw new java.lang.RuntimeException("fetchFonts failed (empty result)");
                    }
                    return c1005ArrM4937[0];
                }
                throw new java.lang.RuntimeException("fetchFonts failed (" + c1007M850.m4938() + ")");
            } catch (android.content.pm.PackageManager.NameNotFoundException e) {
                throw new java.lang.RuntimeException("provider not found", e);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.ᜩ$Ⲩ, reason: contains not printable characters */
    public static class C0185 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p021.C1004.C1007 m850(android.content.Context context, p021.C1016 c1016) {
            return p021.C1004.m4925(context, null, c1016);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m851(android.content.Context context, android.database.ContentObserver contentObserver) {
            context.getContentResolver().unregisterContentObserver(contentObserver);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.graphics.Typeface m852(android.content.Context context, p021.C1004.C1005 c1005) {
            return p021.C1004.m4927(context, null, new p021.C1004.C1005[]{c1005});
        }
    }

    public C0183(android.content.Context context, p021.C1016 c1016) {
        super(new androidx.emoji2.text.C0183.C0184(context, c1016, f884));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.emoji2.text.C0183 m844(java.util.concurrent.Executor executor) {
        ((androidx.emoji2.text.C0183.C0184) m935()).m847(executor);
        return this;
    }
}
