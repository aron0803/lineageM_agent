package p035;

/* JADX INFO: renamed from: ᑲ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1168 extends p035.C1175 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.lang.reflect.Method f5069;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p035.C1168.C1169 f5070 = p035.C1168.C1169.m5542();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.Class<?> f5071;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.reflect.Method f5072;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.reflect.Method f5073;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.Class<?> f5074;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.reflect.Method f5075;

    /* JADX INFO: renamed from: ᑲ.ⱍ$ᡋ, reason: contains not printable characters */
    public static final class C1169 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Method f5076;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.reflect.Method f5077;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.reflect.Method f5078;

        public C1169(java.lang.reflect.Method method, java.lang.reflect.Method method2, java.lang.reflect.Method method3) {
            this.f5078 = method;
            this.f5076 = method2;
            this.f5077 = method3;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static p035.C1168.C1169 m5542() throws java.lang.NoSuchMethodException {
            java.lang.reflect.Method method;
            java.lang.reflect.Method method2;
            java.lang.reflect.Method method3 = null;
            try {
                java.lang.Class<?> cls = java.lang.Class.forName("dalvik.system.CloseGuard");
                java.lang.reflect.Method method4 = cls.getMethod("get", null);
                method2 = cls.getMethod("open", java.lang.String.class);
                method = cls.getMethod("warnIfOpen", null);
                method3 = method4;
            } catch (java.lang.Exception unused) {
                method = null;
                method2 = null;
            }
            return new p035.C1168.C1169(method3, method2, method);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean m5543(java.lang.Object obj) {
            if (obj == null) {
                return false;
            }
            try {
                this.f5077.invoke(obj, null);
                return true;
            } catch (java.lang.Exception unused) {
                return false;
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.Object m5544(java.lang.String str) {
            java.lang.reflect.Method method = this.f5078;
            if (method != null) {
                try {
                    java.lang.Object objInvoke = method.invoke(null, null);
                    this.f5076.invoke(objInvoke, str);
                    return objInvoke;
                } catch (java.lang.Exception unused) {
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: ᑲ.ⱍ$ⰼ, reason: contains not printable characters */
    public static final class C1170 implements p037.InterfaceC1193 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Method f5079;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final javax.net.ssl.X509TrustManager f5080;

        public C1170(javax.net.ssl.X509TrustManager x509TrustManager, java.lang.reflect.Method method) {
            this.f5079 = method;
            this.f5080 = x509TrustManager;
        }

        public boolean equals(java.lang.Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof p035.C1168.C1170)) {
                return false;
            }
            p035.C1168.C1170 c1170 = (p035.C1168.C1170) obj;
            return this.f5080.equals(c1170.f5080) && this.f5079.equals(c1170.f5079);
        }

        public int hashCode() {
            return this.f5080.hashCode() + (this.f5079.hashCode() * 31);
        }

        @Override // p037.InterfaceC1193
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.security.cert.X509Certificate mo5545(java.security.cert.X509Certificate x509Certificate) {
            try {
                java.security.cert.TrustAnchor trustAnchor = (java.security.cert.TrustAnchor) this.f5079.invoke(this.f5080, x509Certificate);
                if (trustAnchor != null) {
                    return trustAnchor.getTrustedCert();
                }
            } catch (java.lang.IllegalAccessException e) {
                throw new java.lang.AssertionError("unable to get issues and signature", e);
            } catch (java.lang.reflect.InvocationTargetException unused) {
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: ᑲ.ⱍ$Ⲩ, reason: contains not printable characters */
    public static final class C1171 extends p037.AbstractC1190 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Method f5081;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.Object f5082;

        public C1171(java.lang.Object obj, java.lang.reflect.Method method) {
            this.f5082 = obj;
            this.f5081 = method;
        }

        public boolean equals(java.lang.Object obj) {
            return obj instanceof p035.C1168.C1171;
        }

        public int hashCode() {
            return 0;
        }

        @Override // p037.AbstractC1190
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.util.List<java.security.cert.Certificate> mo5546(java.util.List<java.security.cert.Certificate> list, java.lang.String str) throws javax.net.ssl.SSLPeerUnverifiedException {
            try {
                return (java.util.List) this.f5081.invoke(this.f5082, (java.security.cert.X509Certificate[]) list.toArray(new java.security.cert.X509Certificate[list.size()]), "RSA", str);
            } catch (java.lang.IllegalAccessException e) {
                throw new java.lang.AssertionError(e);
            } catch (java.lang.reflect.InvocationTargetException e2) {
                javax.net.ssl.SSLPeerUnverifiedException sSLPeerUnverifiedException = new javax.net.ssl.SSLPeerUnverifiedException(e2.getMessage());
                sSLPeerUnverifiedException.initCause(e2);
                throw sSLPeerUnverifiedException;
            }
        }
    }

    public C1168(java.lang.Class<?> cls, java.lang.Class<?> cls2, java.lang.reflect.Method method, java.lang.reflect.Method method2, java.lang.reflect.Method method3, java.lang.reflect.Method method4) {
        this.f5071 = cls;
        this.f5074 = cls2;
        this.f5075 = method;
        this.f5072 = method2;
        this.f5073 = method3;
        this.f5069 = method4;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static int m5530() {
        try {
            return android.os.Build.VERSION.SDK_INT;
        } catch (java.lang.NoClassDefFoundError unused) {
            return 0;
        }
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static p035.C1175 m5531() {
        if (!p035.C1175.m5552()) {
            return null;
        }
        try {
            java.lang.Class<?> cls = java.lang.Class.forName("com.android.org.conscrypt.SSLParametersImpl");
            java.lang.Class<?> cls2 = java.lang.Class.forName("com.android.org.conscrypt.OpenSSLSocketImpl");
            try {
                return new p035.C1168(cls, cls2, cls2.getDeclaredMethod("setUseSessionTickets", java.lang.Boolean.TYPE), cls2.getMethod("setHostname", java.lang.String.class), cls2.getMethod("getAlpnSelectedProtocol", null), cls2.getMethod("setAlpnProtocols", byte[].class));
            } catch (java.lang.NoSuchMethodException unused) {
                throw new java.lang.IllegalStateException("Expected Android API level 21+ but was " + android.os.Build.VERSION.SDK_INT);
            }
        } catch (java.lang.ClassNotFoundException unused2) {
            return null;
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo5532(java.net.Socket socket, java.net.InetSocketAddress inetSocketAddress, int i) throws java.io.IOException {
        try {
            socket.connect(inetSocketAddress, i);
        } catch (java.lang.AssertionError e) {
            if (!p011.C0866.m4486(e)) {
                throw e;
            }
            throw new java.io.IOException(e);
        } catch (java.lang.ClassCastException e2) {
            if (android.os.Build.VERSION.SDK_INT != 26) {
                throw e2;
            }
            throw new java.io.IOException("Exception in connect", e2);
        }
    }

    @Override // p035.C1175
    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.Object mo5533(java.lang.String str) {
        return this.f5070.m5544(str);
    }

    @Override // p035.C1175
    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.String mo5524(javax.net.ssl.SSLSocket sSLSocket) {
        if (!this.f5074.isInstance(sSLSocket)) {
            return null;
        }
        try {
            byte[] bArr = (byte[]) this.f5073.invoke(sSLSocket, null);
            if (bArr != null) {
                return new java.lang.String(bArr, java.nio.charset.StandardCharsets.UTF_8);
            }
            return null;
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final boolean m5534(java.lang.String str, java.lang.Class<?> cls, java.lang.Object obj) {
        try {
            return ((java.lang.Boolean) cls.getMethod("isCleartextTrafficPermitted", java.lang.String.class).invoke(obj, str)).booleanValue();
        } catch (java.lang.NoSuchMethodException unused) {
            return m5538(str, cls, obj);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p037.AbstractC1190 mo5535(javax.net.ssl.X509TrustManager x509TrustManager) {
        try {
            java.lang.Class<?> cls = java.lang.Class.forName("android.net.http.X509TrustManagerExtensions");
            return new p035.C1168.C1171(cls.getConstructor(javax.net.ssl.X509TrustManager.class).newInstance(x509TrustManager), cls.getMethod("checkServerTrusted", java.security.cert.X509Certificate[].class, java.lang.String.class, java.lang.String.class));
        } catch (java.lang.Exception unused) {
            return super.mo5535(x509TrustManager);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void mo5536(int i, java.lang.String str, @javax.annotation.Nullable java.lang.Throwable th) {
        int iMin;
        int i2 = i != 5 ? 3 : 5;
        if (th != null) {
            str = str + '\n' + android.util.Log.getStackTraceString(th);
        }
        int length = str.length();
        int i3 = 0;
        while (i3 < length) {
            int iIndexOf = str.indexOf(10, i3);
            if (iIndexOf == -1) {
                iIndexOf = length;
            }
            while (true) {
                iMin = java.lang.Math.min(iIndexOf, i3 + 4000);
                android.util.Log.println(i2, "OkHttp", str.substring(i3, iMin));
                if (iMin >= iIndexOf) {
                    break;
                } else {
                    i3 = iMin;
                }
            }
            i3 = iMin + 1;
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void mo5537(java.lang.String str, java.lang.Object obj) {
        if (this.f5070.m5543(obj)) {
            return;
        }
        mo5536(5, str, null);
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 㫗 */
    public void mo5526(javax.net.ssl.SSLSocket sSLSocket, java.lang.String str, java.util.List<p103.EnumC2152> list) {
        if (this.f5074.isInstance(sSLSocket)) {
            if (str != null) {
                try {
                    this.f5075.invoke(sSLSocket, java.lang.Boolean.TRUE);
                    this.f5072.invoke(sSLSocket, str);
                } catch (java.lang.IllegalAccessException e) {
                    e = e;
                    throw new java.lang.AssertionError(e);
                } catch (java.lang.reflect.InvocationTargetException e2) {
                    e = e2;
                    throw new java.lang.AssertionError(e);
                }
            }
            this.f5069.invoke(sSLSocket, p035.C1175.m5559(list));
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final boolean m5538(java.lang.String str, java.lang.Class<?> cls, java.lang.Object obj) {
        try {
            return ((java.lang.Boolean) cls.getMethod("isCleartextTrafficPermitted", null).invoke(obj, null)).booleanValue();
        } catch (java.lang.NoSuchMethodException unused) {
            return super.mo5540(str);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p037.InterfaceC1193 mo5539(javax.net.ssl.X509TrustManager x509TrustManager) {
        try {
            java.lang.reflect.Method declaredMethod = x509TrustManager.getClass().getDeclaredMethod("findTrustAnchorByIssuerAndSignature", java.security.cert.X509Certificate.class);
            declaredMethod.setAccessible(true);
            return new p035.C1168.C1170(x509TrustManager, declaredMethod);
        } catch (java.lang.NoSuchMethodException unused) {
            return super.mo5539(x509TrustManager);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean mo5540(java.lang.String str) {
        try {
            java.lang.Class<?> cls = java.lang.Class.forName("android.security.NetworkSecurityPolicy");
            return m5534(str, cls, cls.getMethod("getInstance", null).invoke(null, null));
        } catch (java.lang.ClassNotFoundException | java.lang.NoSuchMethodException unused) {
            return super.mo5540(str);
        } catch (java.lang.IllegalAccessException e) {
            e = e;
            throw new java.lang.AssertionError("unable to determine cleartext support", e);
        } catch (java.lang.IllegalArgumentException e2) {
            e = e2;
            throw new java.lang.AssertionError("unable to determine cleartext support", e);
        } catch (java.lang.reflect.InvocationTargetException e3) {
            e = e3;
            throw new java.lang.AssertionError("unable to determine cleartext support", e);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public javax.net.ssl.SSLContext mo5541() {
        try {
            return javax.net.ssl.SSLContext.getInstance("TLS");
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new java.lang.IllegalStateException("No TLS provider", e);
        }
    }
}
