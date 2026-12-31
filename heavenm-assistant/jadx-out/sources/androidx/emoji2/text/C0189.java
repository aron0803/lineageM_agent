package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0189 {

    /* JADX INFO: renamed from: androidx.emoji2.text.ⰼ$ᡋ, reason: contains not printable characters */
    public static class C0190 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.content.pm.Signature[] mo859(android.content.pm.PackageManager packageManager, java.lang.String str) {
            return packageManager.getPackageInfo(str, 64).signatures;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.util.List<android.content.pm.ResolveInfo> mo860(android.content.pm.PackageManager packageManager, android.content.Intent intent, int i) {
            throw null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.content.pm.ProviderInfo mo861(android.content.pm.ResolveInfo resolveInfo) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.ⰼ$ⰼ, reason: contains not printable characters */
    public static class C0191 extends androidx.emoji2.text.C0189.C0190 {
        @Override // androidx.emoji2.text.C0189.C0190
        /* JADX INFO: renamed from: ⰼ */
        public java.util.List<android.content.pm.ResolveInfo> mo860(android.content.pm.PackageManager packageManager, android.content.Intent intent, int i) {
            return packageManager.queryIntentContentProviders(intent, i);
        }

        @Override // androidx.emoji2.text.C0189.C0190
        /* JADX INFO: renamed from: Ⲩ */
        public android.content.pm.ProviderInfo mo861(android.content.pm.ResolveInfo resolveInfo) {
            return resolveInfo.providerInfo;
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C0192 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.emoji2.text.C0189.C0190 f896;

        public C0192(androidx.emoji2.text.C0189.C0190 c0190) {
            this.f896 = c0190 == null ? m862() : c0190;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static androidx.emoji2.text.C0189.C0190 m862() {
            return android.os.Build.VERSION.SDK_INT >= 28 ? new androidx.emoji2.text.C0189.C0193() : new androidx.emoji2.text.C0189.C0191();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public p021.C1016 m863(android.content.Context context) {
            android.content.pm.PackageManager packageManager = context.getPackageManager();
            p132.C2588.m9308(packageManager, "Package manager required to locate emoji font provider");
            android.content.pm.ProviderInfo providerInfoM868 = m868(packageManager);
            if (providerInfoM868 == null) {
                return null;
            }
            try {
                return m869(providerInfoM868, packageManager);
            } catch (android.content.pm.PackageManager.NameNotFoundException e) {
                android.util.Log.wtf("emoji2.text.DefaultEmojiConfig", e);
                return null;
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.List<java.util.List<byte[]>> m864(android.content.pm.Signature[] signatureArr) {
            java.util.ArrayList arrayList = new java.util.ArrayList();
            for (android.content.pm.Signature signature : signatureArr) {
                arrayList.add(signature.toByteArray());
            }
            return java.util.Collections.singletonList(arrayList);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.emoji2.text.C0204.AbstractC0208 m865(android.content.Context context) {
            return m867(context, m863(context));
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final boolean m866(android.content.pm.ProviderInfo providerInfo) {
            android.content.pm.ApplicationInfo applicationInfo;
            return (providerInfo == null || (applicationInfo = providerInfo.applicationInfo) == null || (applicationInfo.flags & 1) != 1) ? false : true;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.emoji2.text.C0204.AbstractC0208 m867(android.content.Context context, p021.C1016 c1016) {
            if (c1016 == null) {
                return null;
            }
            return new androidx.emoji2.text.C0183(context, c1016);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final android.content.pm.ProviderInfo m868(android.content.pm.PackageManager packageManager) {
            java.util.Iterator<android.content.pm.ResolveInfo> it = this.f896.mo860(packageManager, new android.content.Intent("androidx.content.action.LOAD_EMOJI_FONT"), 0).iterator();
            while (it.hasNext()) {
                android.content.pm.ProviderInfo providerInfoMo861 = this.f896.mo861(it.next());
                if (m866(providerInfoMo861)) {
                    return providerInfoMo861;
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final p021.C1016 m869(android.content.pm.ProviderInfo providerInfo, android.content.pm.PackageManager packageManager) {
            java.lang.String str = providerInfo.authority;
            java.lang.String str2 = providerInfo.packageName;
            return new p021.C1016(str, str2, "emojicompat-emoji-font", m864(this.f896.mo859(packageManager, str2)));
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.ⰼ$㷘, reason: contains not printable characters */
    public static class C0193 extends androidx.emoji2.text.C0189.C0191 {
        @Override // androidx.emoji2.text.C0189.C0190
        /* JADX INFO: renamed from: ᡋ */
        public android.content.pm.Signature[] mo859(android.content.pm.PackageManager packageManager, java.lang.String str) {
            return packageManager.getPackageInfo(str, 64).signatures;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static androidx.emoji2.text.C0183 m858(android.content.Context context) {
        return (androidx.emoji2.text.C0183) new androidx.emoji2.text.C0189.C0192(null).m865(context);
    }
}
