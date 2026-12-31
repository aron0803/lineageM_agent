package p035;

/* JADX INFO: renamed from: ᑲ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1163 extends p035.C1175 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.reflect.Method f5059;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.Class<?> f5060;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.Class<?> f5061;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.reflect.Method f5062;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.reflect.Method f5063;

    /* JADX INFO: renamed from: ᑲ.Խ$Ⲩ, reason: contains not printable characters */
    public static class C1164 implements java.lang.reflect.InvocationHandler {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f5064;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.String f5065;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.List<java.lang.String> f5066;

        public C1164(java.util.List<java.lang.String> list) {
            this.f5066 = list;
        }

        @Override // java.lang.reflect.InvocationHandler
        public java.lang.Object invoke(java.lang.Object obj, java.lang.reflect.Method method, java.lang.Object[] objArr) {
            java.lang.String name = method.getName();
            java.lang.Class<?> returnType = method.getReturnType();
            if (objArr == null) {
                objArr = p011.C0866.f3759;
            }
            if (name.equals("supports") && java.lang.Boolean.TYPE == returnType) {
                return java.lang.Boolean.TRUE;
            }
            if (name.equals("unsupported") && java.lang.Void.TYPE == returnType) {
                this.f5064 = true;
                return null;
            }
            if (name.equals("protocols") && objArr.length == 0) {
                return this.f5066;
            }
            if ((name.equals("selectProtocol") || name.equals("select")) && java.lang.String.class == returnType && objArr.length == 1) {
                java.lang.Object obj2 = objArr[0];
                if (obj2 instanceof java.util.List) {
                    java.util.List list = (java.util.List) obj2;
                    int size = list.size();
                    for (int i = 0; i < size; i++) {
                        java.lang.String str = (java.lang.String) list.get(i);
                        if (this.f5066.contains(str)) {
                            this.f5065 = str;
                            return str;
                        }
                    }
                    java.lang.String str2 = this.f5066.get(0);
                    this.f5065 = str2;
                    return str2;
                }
            }
            if ((!name.equals("protocolSelected") && !name.equals("selected")) || objArr.length != 1) {
                return method.invoke(this, objArr);
            }
            this.f5065 = (java.lang.String) objArr[0];
            return null;
        }
    }

    public C1163(java.lang.reflect.Method method, java.lang.reflect.Method method2, java.lang.reflect.Method method3, java.lang.Class<?> cls, java.lang.Class<?> cls2) {
        this.f5059 = method;
        this.f5062 = method2;
        this.f5063 = method3;
        this.f5060 = cls;
        this.f5061 = cls2;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static p035.C1175 m5523() {
        try {
            java.lang.Class<?> cls = java.lang.Class.forName("org.eclipse.jetty.alpn.ALPN", true, null);
            java.lang.Class<?> cls2 = java.lang.Class.forName("org.eclipse.jetty.alpn.ALPN$Provider", true, null);
            return new p035.C1163(cls.getMethod("put", javax.net.ssl.SSLSocket.class, cls2), cls.getMethod("get", javax.net.ssl.SSLSocket.class), cls.getMethod("remove", javax.net.ssl.SSLSocket.class), java.lang.Class.forName("org.eclipse.jetty.alpn.ALPN$ClientProvider", true, null), java.lang.Class.forName("org.eclipse.jetty.alpn.ALPN$ServerProvider", true, null));
        } catch (java.lang.ClassNotFoundException | java.lang.NoSuchMethodException unused) {
            return null;
        }
    }

    @Override // p035.C1175
    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.String mo5524(javax.net.ssl.SSLSocket sSLSocket) {
        try {
            p035.C1163.C1164 c1164 = (p035.C1163.C1164) java.lang.reflect.Proxy.getInvocationHandler(this.f5062.invoke(null, sSLSocket));
            boolean z = c1164.f5064;
            if (!z && c1164.f5065 == null) {
                p035.C1175.m5557().mo5536(4, "ALPN callback dropped: HTTP/2 is disabled. Is alpn-boot on the boot class path?", null);
                return null;
            }
            if (z) {
                return null;
            }
            return c1164.f5065;
        } catch (java.lang.IllegalAccessException e) {
            e = e;
            throw new java.lang.AssertionError("failed to get ALPN selected protocol", e);
        } catch (java.lang.reflect.InvocationTargetException e2) {
            e = e2;
            throw new java.lang.AssertionError("failed to get ALPN selected protocol", e);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo5525(javax.net.ssl.SSLSocket sSLSocket) {
        try {
            this.f5063.invoke(null, sSLSocket);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.AssertionError("failed to remove ALPN", e);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo5526(javax.net.ssl.SSLSocket sSLSocket, java.lang.String str, java.util.List<p103.EnumC2152> list) {
        try {
            this.f5059.invoke(null, sSLSocket, java.lang.reflect.Proxy.newProxyInstance(p035.C1175.class.getClassLoader(), new java.lang.Class[]{this.f5060, this.f5061}, new p035.C1163.C1164(p035.C1175.m5555(list))));
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.AssertionError("failed to set ALPN", e);
        }
    }
}
