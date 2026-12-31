package okhttp3.internal.publicsuffix;

/* JADX INFO: loaded from: classes.dex */
public final class PublicSuffixDatabase {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public byte[] f3652;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public byte[] f3654;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final byte[] f3650 = {42};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.String[] f3648 = new java.lang.String[0];

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.lang.String[] f3649 = {"*"};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final okhttp3.internal.publicsuffix.PublicSuffixDatabase f3647 = new okhttp3.internal.publicsuffix.PublicSuffixDatabase();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.concurrent.atomic.AtomicBoolean f3653 = new java.util.concurrent.atomic.AtomicBoolean(false);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.concurrent.CountDownLatch f3651 = new java.util.concurrent.CountDownLatch(1);

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static okhttp3.internal.publicsuffix.PublicSuffixDatabase m4298() {
        return f3647;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m4299(byte[] bArr, byte[][] bArr2, int i) {
        int i2;
        boolean z;
        int i3;
        int i4;
        int length = bArr.length;
        int i5 = 0;
        while (i5 < length) {
            int i6 = (i5 + length) / 2;
            while (i6 > -1 && bArr[i6] != 10) {
                i6--;
            }
            int i7 = i6 + 1;
            int i8 = 1;
            while (true) {
                i2 = i7 + i8;
                if (bArr[i2] == 10) {
                    break;
                }
                i8++;
            }
            int i9 = i2 - i7;
            int i10 = i;
            boolean z2 = false;
            int i11 = 0;
            int i12 = 0;
            while (true) {
                if (z2) {
                    i3 = 46;
                    z = false;
                } else {
                    z = z2;
                    i3 = bArr2[i10][i11] & 255;
                }
                i4 = i3 - (bArr[i7 + i12] & 255);
                if (i4 == 0) {
                    i12++;
                    i11++;
                    if (i12 == i9) {
                        break;
                    }
                    if (bArr2[i10].length != i11) {
                        z2 = z;
                    } else {
                        if (i10 == bArr2.length - 1) {
                            break;
                        }
                        i10++;
                        i11 = -1;
                        z2 = true;
                    }
                } else {
                    break;
                }
            }
            if (i4 >= 0) {
                if (i4 <= 0) {
                    int i13 = i9 - i12;
                    int length2 = bArr2[i10].length - i11;
                    while (true) {
                        i10++;
                        if (i10 >= bArr2.length) {
                            break;
                        }
                        length2 += bArr2[i10].length;
                    }
                    if (length2 >= i13) {
                        if (length2 <= i13) {
                            return new java.lang.String(bArr, i7, i9, java.nio.charset.StandardCharsets.UTF_8);
                        }
                    }
                }
                i5 = i2 + 1;
            }
            length = i6;
        }
        return null;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String[] m4300(java.lang.String[] strArr) {
        java.lang.String str;
        java.lang.String strM4299;
        java.lang.String strM42910;
        if (this.f3653.get() || !this.f3653.compareAndSet(false, true)) {
            try {
                this.f3651.await();
            } catch (java.lang.InterruptedException unused) {
                java.lang.Thread.currentThread().interrupt();
            }
        } else {
            m4301();
        }
        synchronized (this) {
            if (this.f3652 == null) {
                throw new java.lang.IllegalStateException("Unable to load publicsuffixes.gz resource from the classpath.");
            }
        }
        int length = strArr.length;
        byte[][] bArr = new byte[length][];
        for (int i = 0; i < strArr.length; i++) {
            bArr[i] = strArr[i].getBytes(java.nio.charset.StandardCharsets.UTF_8);
        }
        int i2 = 0;
        while (true) {
            str = null;
            if (i2 >= length) {
                strM4299 = null;
                break;
            }
            strM4299 = m4299(this.f3652, bArr, i2);
            if (strM4299 != null) {
                break;
            }
            i2++;
        }
        if (length <= 1) {
            strM42910 = null;
            break;
        }
        byte[][] bArr2 = (byte[][]) bArr.clone();
        int i3 = 0;
        while (true) {
            if (i3 >= bArr2.length - 1) {
                strM42910 = null;
                break;
            }
            bArr2[i3] = f3650;
            strM42910 = m4299(this.f3652, bArr2, i3);
            if (strM42910 != null) {
                break;
            }
            i3++;
        }
        if (strM42910 != null) {
            for (int i4 = 0; i4 < length - 1; i4++) {
                java.lang.String strM42911 = m4299(this.f3654, bArr, i4);
                if (strM42911 != null) {
                    str = strM42911;
                    break;
                }
            }
        }
        if (str != null) {
            return ("!" + str).split("\\.");
        }
        if (strM4299 == null && strM42910 == null) {
            return f3649;
        }
        java.lang.String[] strArrSplit = strM4299 != null ? strM4299.split("\\.") : f3648;
        java.lang.String[] strArrSplit2 = strM42910 != null ? strM42910.split("\\.") : f3648;
        return strArrSplit.length > strArrSplit2.length ? strArrSplit : strArrSplit2;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m4301() {
        boolean z = false;
        while (true) {
            try {
                try {
                    m4303();
                    break;
                } catch (java.io.InterruptedIOException unused) {
                    java.lang.Thread.interrupted();
                    z = true;
                } catch (java.io.IOException e) {
                    p035.C1175.m5557().mo5536(5, "Failed to read public suffix list", e);
                    if (!z) {
                        return;
                    }
                }
            } catch (java.lang.Throwable th) {
                if (z) {
                    java.lang.Thread.currentThread().interrupt();
                }
                throw th;
            }
        }
        if (!z) {
            return;
        }
        java.lang.Thread.currentThread().interrupt();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.String m4302(java.lang.String str) {
        int length;
        int length2;
        if (str == null) {
            throw new java.lang.NullPointerException("domain == null");
        }
        java.lang.String[] strArrSplit = java.net.IDN.toUnicode(str).split("\\.");
        java.lang.String[] strArrM4300 = m4300(strArrSplit);
        if (strArrSplit.length == strArrM4300.length && strArrM4300[0].charAt(0) != '!') {
            return null;
        }
        if (strArrM4300[0].charAt(0) == '!') {
            length = strArrSplit.length;
            length2 = strArrM4300.length;
        } else {
            length = strArrSplit.length;
            length2 = strArrM4300.length + 1;
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        java.lang.String[] strArrSplit2 = str.split("\\.");
        for (int i = length - length2; i < strArrSplit2.length; i++) {
            sb.append(strArrSplit2[i]);
            sb.append('.');
        }
        sb.deleteCharAt(sb.length() - 1);
        return sb.toString();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m4303() {
        java.io.InputStream resourceAsStream = okhttp3.internal.publicsuffix.PublicSuffixDatabase.class.getResourceAsStream("publicsuffixes.gz");
        if (resourceAsStream == null) {
            return;
        }
        p027.InterfaceC1085 interfaceC1085M5188 = p027.C1078.m5188(new p027.C1083(p027.C1078.m5186(resourceAsStream)));
        try {
            byte[] bArr = new byte[interfaceC1085M5188.readInt()];
            interfaceC1085M5188.readFully(bArr);
            byte[] bArr2 = new byte[interfaceC1085M5188.readInt()];
            interfaceC1085M5188.readFully(bArr2);
            interfaceC1085M5188.close();
            synchronized (this) {
                this.f3652 = bArr;
                this.f3654 = bArr2;
            }
            this.f3651.countDown();
        } catch (java.lang.Throwable th) {
            try {
                throw th;
            } catch (java.lang.Throwable th2) {
                if (interfaceC1085M5188 != null) {
                    try {
                        interfaceC1085M5188.close();
                    } catch (java.lang.Throwable th3) {
                        th.addSuppressed(th3);
                    }
                }
                throw th2;
            }
        }
    }
}
