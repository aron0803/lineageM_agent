package androidx.emoji2.text;

/* JADX INFO: loaded from: classes.dex */
public class EmojiCompatInitializer implements p053.InterfaceC1319<java.lang.Boolean> {

    /* JADX INFO: renamed from: androidx.emoji2.text.EmojiCompatInitializer$ᡋ, reason: contains not printable characters */
    public static class C0178 implements androidx.emoji2.text.C0204.InterfaceC0212 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.Context f875;

        /* JADX INFO: renamed from: androidx.emoji2.text.EmojiCompatInitializer$ᡋ$Ⲩ, reason: contains not printable characters */
        public class C0179 extends androidx.emoji2.text.C0204.AbstractC0205 {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ java.util.concurrent.ThreadPoolExecutor f876;

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final /* synthetic */ androidx.emoji2.text.C0204.AbstractC0205 f878;

            public C0179(androidx.emoji2.text.C0204.AbstractC0205 abstractC0205, java.util.concurrent.ThreadPoolExecutor threadPoolExecutor) {
                this.f878 = abstractC0205;
                this.f876 = threadPoolExecutor;
            }

            @Override // androidx.emoji2.text.C0204.AbstractC0205
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public void mo840(androidx.emoji2.text.C0215 c0215) {
                try {
                    this.f878.mo840(c0215);
                } finally {
                    this.f876.shutdown();
                }
            }

            @Override // androidx.emoji2.text.C0204.AbstractC0205
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public void mo841(java.lang.Throwable th) {
                try {
                    this.f878.mo841(th);
                } finally {
                    this.f876.shutdown();
                }
            }
        }

        public C0178(android.content.Context context) {
            this.f875 = context.getApplicationContext();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m838(androidx.emoji2.text.C0204.AbstractC0205 abstractC0205, java.util.concurrent.ThreadPoolExecutor threadPoolExecutor) {
            try {
                androidx.emoji2.text.C0183 c0183M858 = androidx.emoji2.text.C0189.m858(this.f875);
                if (c0183M858 == null) {
                    throw new java.lang.RuntimeException("EmojiCompat font provider not available on this device.");
                }
                c0183M858.m844(threadPoolExecutor);
                c0183M858.m935().mo839(new androidx.emoji2.text.EmojiCompatInitializer.C0178.C0179(abstractC0205, threadPoolExecutor));
            } catch (java.lang.Throwable th) {
                abstractC0205.mo841(th);
                threadPoolExecutor.shutdown();
            }
        }

        @Override // androidx.emoji2.text.C0204.InterfaceC0212
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo839(final androidx.emoji2.text.C0204.AbstractC0205 abstractC0205) {
            final java.util.concurrent.ThreadPoolExecutor threadPoolExecutorM854 = androidx.emoji2.text.C0187.m854("EmojiCompatInitializer");
            threadPoolExecutorM854.execute(new java.lang.Runnable() { // from class: androidx.emoji2.text.䊌
                @Override // java.lang.Runnable
                public final void run() {
                    this.f963.m838(abstractC0205, threadPoolExecutorM854);
                }
            });
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.EmojiCompatInitializer$ⰼ, reason: contains not printable characters */
    public static class RunnableC0180 implements java.lang.Runnable {
        @Override // java.lang.Runnable
        public void run() {
            try {
                p129.C2573.m9283("EmojiCompat.EmojiCompatInitializer.run");
                if (androidx.emoji2.text.C0204.m909()) {
                    androidx.emoji2.text.C0204.m910().m924();
                }
            } finally {
                p129.C2573.m9282();
            }
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.EmojiCompatInitializer$Ⲩ, reason: contains not printable characters */
    public static class C0181 extends androidx.emoji2.text.C0204.AbstractC0208 {
        public C0181(android.content.Context context) {
            super(new androidx.emoji2.text.EmojiCompatInitializer.C0178(context));
            m934(1);
        }
    }

    @Override // p053.InterfaceC1319
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Boolean mo831(android.content.Context context) {
        androidx.emoji2.text.C0204.m913(new androidx.emoji2.text.EmojiCompatInitializer.C0181(context));
        m834(context);
        return java.lang.Boolean.TRUE;
    }

    @Override // p053.InterfaceC1319
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.List<java.lang.Class<? extends p053.InterfaceC1319<?>>> mo833() {
        return java.util.Collections.singletonList(androidx.lifecycle.ProcessLifecycleInitializer.class);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m834(android.content.Context context) {
        final androidx.lifecycle.AbstractC0360 abstractC0360Mo120 = ((androidx.lifecycle.InterfaceC0380) p053.C1321.m6048(context).m6051(androidx.lifecycle.ProcessLifecycleInitializer.class)).mo120();
        abstractC0360Mo120.mo1554(new androidx.lifecycle.InterfaceC0354() { // from class: androidx.emoji2.text.EmojiCompatInitializer.1
            @Override // androidx.lifecycle.InterfaceC0377
            /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
            public void mo836(androidx.lifecycle.InterfaceC0380 interfaceC0380) {
                androidx.emoji2.text.EmojiCompatInitializer.this.m835();
                abstractC0360Mo120.mo1553(this);
            }
        });
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m835() {
        androidx.emoji2.text.C0187.m855().postDelayed(new androidx.emoji2.text.EmojiCompatInitializer.RunnableC0180(), 500L);
    }
}
