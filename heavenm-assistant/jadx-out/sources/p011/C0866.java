package p011;

/* JADX INFO: renamed from: ݻ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0866 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final byte[] f3762;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final java.lang.reflect.Method f3764;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p103.AbstractC2133 f3765;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final java.util.regex.Pattern f3766;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p103.AbstractC2129 f3768;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.String[] f3759 = new java.lang.String[0];

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p103.C2136 f3760 = p103.C2136.m7777(new java.lang.String[0]);

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p027.C1084 f3761 = p027.C1084.m5205(p027.C1066.m5166("efbbbf"), p027.C1066.m5166("feff"), p027.C1066.m5166("fffe"), p027.C1066.m5166("0000ffff"), p027.C1066.m5166("ffff0000"));

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.nio.charset.Charset f3763 = java.nio.charset.Charset.forName("UTF-32BE");

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final java.nio.charset.Charset f3757 = java.nio.charset.Charset.forName("UTF-32LE");

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final java.util.TimeZone f3758 = java.util.TimeZone.getTimeZone("GMT");

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final java.util.Comparator<java.lang.String> f3767 = new java.util.Comparator() { // from class: ݻ.ⰼ
        @Override // java.util.Comparator
        public final int compare(java.lang.Object obj, java.lang.Object obj2) {
            return ((java.lang.String) obj).compareTo((java.lang.String) obj2);
        }
    };

    static {
        byte[] bArr = new byte[0];
        f3762 = bArr;
        java.lang.reflect.Method declaredMethod = null;
        f3765 = p103.AbstractC2133.m7769(null, bArr);
        f3768 = p103.AbstractC2129.m7758(null, bArr);
        try {
            declaredMethod = java.lang.Throwable.class.getDeclaredMethod("addSuppressed", java.lang.Throwable.class);
        } catch (java.lang.Exception unused) {
        }
        f3764 = declaredMethod;
        f3766 = java.util.regex.Pattern.compile("([0-9a-fA-F]*:[0-9a-fA-F:.]*)|([\\d.]+)");
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static java.lang.String[] m4450(java.util.Comparator<? super java.lang.String> comparator, java.lang.String[] strArr, java.lang.String[] strArr2) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (java.lang.String str : strArr) {
            for (java.lang.String str2 : strArr2) {
                if (comparator.compare(str, str2) == 0) {
                    arrayList.add(str);
                    break;
                }
            }
        }
        return (java.lang.String[]) arrayList.toArray(new java.lang.String[arrayList.size()]);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m4451(java.net.Socket socket) {
        if (socket != null) {
            try {
                socket.close();
            } catch (java.lang.AssertionError e) {
                if (!m4486(e)) {
                    throw e;
                }
            } catch (java.lang.RuntimeException e2) {
                throw e2;
            } catch (java.lang.Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static java.lang.String m4452(byte[] bArr) {
        int i = -1;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (i3 < bArr.length) {
            int i5 = i3;
            while (i5 < 16 && bArr[i5] == 0 && bArr[i5 + 1] == 0) {
                i5 += 2;
            }
            int i6 = i5 - i3;
            if (i6 > i4 && i6 >= 4) {
                i = i3;
                i4 = i6;
            }
            i3 = i5 + 2;
        }
        p027.C1065 c1065 = new p027.C1065();
        while (i2 < bArr.length) {
            if (i2 == i) {
                c1065.writeByte(58);
                i2 += i4;
                if (i2 == 16) {
                    c1065.writeByte(58);
                }
            } else {
                if (i2 > 0) {
                    c1065.writeByte(58);
                }
                c1065.mo5126(((bArr[i2] & 255) << 8) | (bArr[i2 + 1] & 255));
                i2 += 2;
            }
        }
        return c1065.m5157();
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static boolean m4453(p027.InterfaceC1072 interfaceC1072, int i, java.util.concurrent.TimeUnit timeUnit) {
        try {
            return m4482(interfaceC1072, i, timeUnit);
        } catch (java.io.IOException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static java.lang.String m4454(java.lang.String str, @javax.annotation.Nullable java.lang.String str2) {
        try {
            java.lang.String property = java.lang.System.getProperty(str);
            return property != null ? property : str2;
        } catch (java.security.AccessControlException unused) {
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static javax.net.ssl.X509TrustManager m4455() {
        try {
            javax.net.ssl.TrustManagerFactory trustManagerFactory = javax.net.ssl.TrustManagerFactory.getInstance(javax.net.ssl.TrustManagerFactory.getDefaultAlgorithm());
            trustManagerFactory.init((java.security.KeyStore) null);
            javax.net.ssl.TrustManager[] trustManagers = trustManagerFactory.getTrustManagers();
            if (trustManagers.length == 1) {
                javax.net.ssl.TrustManager trustManager = trustManagers[0];
                if (trustManager instanceof javax.net.ssl.X509TrustManager) {
                    return (javax.net.ssl.X509TrustManager) trustManager;
                }
            }
            throw new java.lang.IllegalStateException("Unexpected default trust managers:" + java.util.Arrays.toString(trustManagers));
        } catch (java.security.GeneralSecurityException e) {
            throw new java.lang.AssertionError("No System TLS", e);
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public static java.lang.String m4456(java.lang.String str, int i, int i2) {
        int iM4478 = m4478(str, i, i2);
        return str.substring(iM4478, m4472(str, iM4478, i2));
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static int m4457(java.lang.String str) {
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt <= 31 || cCharAt >= 127) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public static boolean m4458(java.lang.String str) {
        return f3766.matcher(str).matches();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static int m4459(java.lang.String str, int i, int i2, java.lang.String str2) {
        while (i < i2) {
            if (str2.indexOf(str.charAt(i)) != -1) {
                return i;
            }
            i++;
        }
        return i2;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public static java.util.concurrent.ThreadFactory m4460(final java.lang.String str, final boolean z) {
        return new java.util.concurrent.ThreadFactory() { // from class: ݻ.㷘
            @Override // java.util.concurrent.ThreadFactory
            public final java.lang.Thread newThread(java.lang.Runnable runnable) {
                return p011.C0866.m4469(str, z, runnable);
            }
        };
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static java.lang.String[] m4461(java.lang.String[] strArr, java.lang.String str) {
        int length = strArr.length;
        java.lang.String[] strArr2 = new java.lang.String[length + 1];
        java.lang.System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
        strArr2[length] = str;
        return strArr2;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static int m4462(java.lang.String str, int i, int i2, char c) {
        while (i < i2) {
            if (str.charAt(i) == c) {
                return i;
            }
            i++;
        }
        return i2;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m4463(java.lang.Throwable th, java.lang.Throwable th2) {
        java.lang.reflect.Method method = f3764;
        if (method != null) {
            try {
                method.invoke(th, th2);
            } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public static p103.C2136 m4464(java.util.List<p046.C1270> list) {
        p103.C2136.C2137 c2137 = new p103.C2136.C2137();
        for (p046.C1270 c1270 : list) {
            p011.AbstractC0864.f3754.mo4443(c2137, c1270.f6132.mo5089(), c1270.f6130.mo5089());
        }
        return c2137.m7789();
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static <K, V> java.util.Map<K, V> m4465(java.util.Map<K, V> map) {
        return map.isEmpty() ? java.util.Collections.EMPTY_MAP : java.util.Collections.unmodifiableMap(new java.util.LinkedHashMap(map));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.nio.charset.Charset m4466(p027.InterfaceC1085 interfaceC1085, java.nio.charset.Charset charset) {
        int iMo5107 = interfaceC1085.mo5107(f3761);
        if (iMo5107 == -1) {
            return charset;
        }
        if (iMo5107 == 0) {
            return java.nio.charset.StandardCharsets.UTF_8;
        }
        if (iMo5107 == 1) {
            return java.nio.charset.StandardCharsets.UTF_16BE;
        }
        if (iMo5107 == 2) {
            return java.nio.charset.StandardCharsets.UTF_16LE;
        }
        if (iMo5107 == 3) {
            return f3763;
        }
        if (iMo5107 == 4) {
            return f3757;
        }
        throw new java.lang.AssertionError();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m4467(long j, long j2, long j3) {
        if ((j2 | j3) < 0 || j2 > j || j - j2 < j3) {
            throw new java.lang.ArrayIndexOutOfBoundsException();
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static int m4468(java.util.Comparator<java.lang.String> comparator, java.lang.String[] strArr, java.lang.String str) {
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            if (comparator.compare(strArr[i], str) == 0) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ java.lang.Thread m4469(java.lang.String str, boolean z, java.lang.Runnable runnable) {
        java.lang.Thread thread = new java.lang.Thread(runnable, str);
        thread.setDaemon(z);
        return thread;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static java.lang.String m4470(p103.C2118 c2118, boolean z) {
        java.lang.String strM7704;
        if (c2118.m7704().contains(":")) {
            strM7704 = "[" + c2118.m7704() + "]";
        } else {
            strM7704 = c2118.m7704();
        }
        if (!z && c2118.m7693() == p103.C2118.m7688(c2118.m7692())) {
            return strM7704;
        }
        return strM7704 + ":" + c2118.m7693();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public static boolean m4471(p103.C2118 c2118, p103.C2118 c2119) {
        return c2118.m7704().equals(c2119.m7704()) && c2118.m7693() == c2119.m7693() && c2118.m7692().equals(c2119.m7692());
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static int m4472(java.lang.String str, int i, int i2) {
        for (int i3 = i2 - 1; i3 >= i; i3--) {
            char cCharAt = str.charAt(i3);
            if (cCharAt != '\t' && cCharAt != '\n' && cCharAt != '\f' && cCharAt != '\r' && cCharAt != ' ') {
                return i3 + 1;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static <T> java.util.List<T> m4473(java.util.List<T> list) {
        return java.util.Collections.unmodifiableList(new java.util.ArrayList(list));
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static java.util.List<p046.C1270> m4474(p103.C2136 c2136) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (int i = 0; i < c2136.m7779(); i++) {
            arrayList.add(new p046.C1270(c2136.m7784(i), c2136.m7780(i)));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m4475(java.io.Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (java.lang.RuntimeException e) {
                throw e;
            } catch (java.lang.Exception unused) {
            }
        }
    }

    @java.lang.SafeVarargs
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static <T> java.util.List<T> m4476(T... tArr) {
        return java.util.Collections.unmodifiableList(java.util.Arrays.asList((java.lang.Object[]) tArr.clone()));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static int m4477(char c) {
        if (c >= '0' && c <= '9') {
            return c - '0';
        }
        if (c >= 'a' && c <= 'f') {
            return c - 'W';
        }
        if (c < 'A' || c > 'F') {
            return -1;
        }
        return c - '7';
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static int m4478(java.lang.String str, int i, int i2) {
        while (i < i2) {
            char cCharAt = str.charAt(i);
            if (cCharAt != '\t' && cCharAt != '\n' && cCharAt != '\f' && cCharAt != '\r' && cCharAt != ' ') {
                return i;
            }
            i++;
        }
        return i2;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m4479(java.lang.String str) {
        if (!str.contains(":")) {
            try {
                java.lang.String lowerCase = java.net.IDN.toASCII(str).toLowerCase(java.util.Locale.US);
                if (lowerCase.isEmpty() || m4484(lowerCase)) {
                    return null;
                }
                return lowerCase;
            } catch (java.lang.IllegalArgumentException unused) {
                return null;
            }
        }
        java.net.InetAddress inetAddressM4485 = (str.startsWith("[") && str.endsWith("]")) ? m4485(str, 1, str.length() - 1) : m4485(str, 0, str.length());
        if (inetAddressM4485 == null) {
            return null;
        }
        byte[] address = inetAddressM4485.getAddress();
        if (address.length == 16) {
            return m4452(address);
        }
        if (address.length == 4) {
            return inetAddressM4485.getHostAddress();
        }
        throw new java.lang.AssertionError("Invalid IPv6 address: '" + str + "'");
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public static boolean m4480(java.util.Comparator<java.lang.String> comparator, java.lang.String[] strArr, java.lang.String[] strArr2) {
        if (strArr != null && strArr2 != null && strArr.length != 0 && strArr2.length != 0) {
            for (java.lang.String str : strArr) {
                for (java.lang.String str2 : strArr2) {
                    if (comparator.compare(str, str2) == 0) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static boolean m4481(java.lang.String str, int i, int i2, byte[] bArr, int i3) {
        int i4 = i3;
        while (i < i2) {
            if (i4 == bArr.length) {
                return false;
            }
            if (i4 != i3) {
                if (str.charAt(i) != '.') {
                    return false;
                }
                i++;
            }
            int i5 = i;
            int i6 = 0;
            while (i5 < i2) {
                char cCharAt = str.charAt(i5);
                if (cCharAt < '0' || cCharAt > '9') {
                    break;
                }
                if ((i6 == 0 && i != i5) || (i6 = ((i6 * 10) + cCharAt) - 48) > 255) {
                    return false;
                }
                i5++;
            }
            if (i5 - i == 0) {
                return false;
            }
            bArr[i4] = (byte) i6;
            i4++;
            i = i5;
        }
        return i4 == i3 + 4;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public static boolean m4482(p027.InterfaceC1072 interfaceC1072, int i, java.util.concurrent.TimeUnit timeUnit) {
        long jNanoTime = java.lang.System.nanoTime();
        long jMo5117 = interfaceC1072.mo4333().mo5123() ? interfaceC1072.mo4333().mo5117() - jNanoTime : Long.MAX_VALUE;
        interfaceC1072.mo4333().mo5121(java.lang.Math.min(jMo5117, timeUnit.toNanos(i)) + jNanoTime);
        try {
            p027.C1065 c1065 = new p027.C1065();
            while (interfaceC1072.mo4334(c1065, 8192L) != -1) {
                c1065.m5151();
            }
            if (jMo5117 == Long.MAX_VALUE) {
                interfaceC1072.mo4333().mo5119();
                return true;
            }
            interfaceC1072.mo4333().mo5121(jNanoTime + jMo5117);
            return true;
        } catch (java.io.InterruptedIOException unused) {
            if (jMo5117 == Long.MAX_VALUE) {
                interfaceC1072.mo4333().mo5119();
                return false;
            }
            interfaceC1072.mo4333().mo5121(jNanoTime + jMo5117);
            return false;
        } catch (java.lang.Throwable th) {
            if (jMo5117 == Long.MAX_VALUE) {
                interfaceC1072.mo4333().mo5119();
            } else {
                interfaceC1072.mo4333().mo5121(jNanoTime + jMo5117);
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static java.lang.String m4483(java.lang.String str, java.lang.Object... objArr) {
        return java.lang.String.format(java.util.Locale.US, str, objArr);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static boolean m4484(java.lang.String str) {
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt <= 31 || cCharAt >= 127 || " #%/:?@[\\]".indexOf(cCharAt) != -1) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x004f  */
    /* JADX WARN: Code duplicated, block: B:34:0x005a A[LOOP:1: B:30:0x004d->B:34:0x005a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:59:0x0060 A[EDGE_INSN: B:59:0x0060->B:35:0x0060 BREAK  A[LOOP:1: B:30:0x004d->B:34:0x005a], SYNTHETIC] */
    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static java.net.InetAddress m4485(java.lang.String str, int i, int i2) {
        int i3;
        int i4;
        int iM4477;
        byte[] bArr = new byte[16];
        int i5 = 0;
        int i6 = -1;
        int i7 = -1;
        while (i < i2) {
            if (i5 == 16) {
                return null;
            }
            int i8 = i + 2;
            if (i8 <= i2 && str.regionMatches(i, "::", 0, 2)) {
                if (i6 != -1) {
                    return null;
                }
                i5 += 2;
                i6 = i5;
                if (i8 == i2) {
                    break;
                }
                i7 = i8;
                i3 = 0;
                i = i7;
                while (i < i2) {
                    iM4477 = m4477(str.charAt(i));
                    if (iM4477 == -1) {
                        break;
                        break;
                    }
                    i3 = (i3 << 4) + iM4477;
                    i++;
                }
                i4 = i - i7;
                if (i4 != 0) {
                }
                return null;
            }
            if (i5 != 0) {
                if (!str.regionMatches(i, ":", 0, 1)) {
                    if (!str.regionMatches(i, ".", 0, 1) || !m4481(str, i7, i2, bArr, i5 - 2)) {
                        return null;
                    }
                    i5 += 2;
                    break;
                }
                i++;
            }
            i7 = i;
            i3 = 0;
            i = i7;
            while (i < i2) {
                iM4477 = m4477(str.charAt(i));
                if (iM4477 == -1) {
                    break;
                }
                i3 = (i3 << 4) + iM4477;
                i++;
            }
            i4 = i - i7;
            if (i4 != 0 || i4 > 4) {
                return null;
            }
            int i9 = i5 + 1;
            bArr[i5] = (byte) ((i3 >>> 8) & 255);
            i5 += 2;
            bArr[i9] = (byte) (i3 & 255);
        }
        if (i5 != 16) {
            if (i6 == -1) {
                return null;
            }
            int i10 = i5 - i6;
            java.lang.System.arraycopy(bArr, i6, bArr, 16 - i10, i10);
            java.util.Arrays.fill(bArr, i6, (16 - i5) + i6, (byte) 0);
        }
        try {
            return java.net.InetAddress.getByAddress(bArr);
        } catch (java.net.UnknownHostException unused) {
            throw new java.lang.AssertionError();
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static boolean m4486(java.lang.AssertionError assertionError) {
        return (assertionError.getCause() == null || assertionError.getMessage() == null || !assertionError.getMessage().contains("getsockname failed")) ? false : true;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m4487(java.lang.String str, long j, java.util.concurrent.TimeUnit timeUnit) {
        if (j < 0) {
            throw new java.lang.IllegalArgumentException(str + " < 0");
        }
        if (timeUnit == null) {
            throw new java.lang.NullPointerException("unit == null");
        }
        long millis = timeUnit.toMillis(j);
        if (millis > 2147483647L) {
            throw new java.lang.IllegalArgumentException(str + " too large.");
        }
        if (millis != 0 || j <= 0) {
            return (int) millis;
        }
        throw new java.lang.IllegalArgumentException(str + " too small.");
    }
}
