package p111;

/* JADX INFO: renamed from: 㪕.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2266 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.concurrent.ConcurrentHashMap<java.lang.String, p111.C2249> f10533 = new java.util.concurrent.ConcurrentHashMap<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.util.concurrent.atomic.AtomicReferenceArray<p111.C2249> f10532 = new java.util.concurrent.atomic.AtomicReferenceArray<>(25);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p111.C2249 m8159(java.lang.String str) {
        return m8161(str);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0013 A[RETURN] */
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m8160(java.lang.String str) {
        int length = str.length();
        if (length > 0) {
            switch (str.charAt(0)) {
                case 'C':
                case 'D':
                case 'F':
                case 'H':
                case 'K':
                case 'S':
                case 'W':
                case 'Y':
                case 'c':
                case 'd':
                case 'e':
                case 'h':
                case 'k':
                case 'm':
                case 's':
                case 'w':
                case 'x':
                case 'y':
                    return true;
                case 'M':
                    if (length <= 2) {
                        return true;
                    }
                    break;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p111.C2249 m8161(java.lang.String str) {
        p111.C2249 c2249PutIfAbsent;
        if (str == null || str.length() == 0) {
            throw new java.lang.IllegalArgumentException("Invalid pattern specification: Pattern is null or empty");
        }
        java.util.concurrent.ConcurrentHashMap<java.lang.String, p111.C2249> concurrentHashMap = f10533;
        p111.C2249 c2249M8125 = concurrentHashMap.get(str);
        if (c2249M8125 == null) {
            p111.C2250 c2250 = new p111.C2250();
            m8162(c2250, str);
            c2249M8125 = c2250.m8125();
            if (concurrentHashMap.size() < 500 && (c2249PutIfAbsent = concurrentHashMap.putIfAbsent(str, c2249M8125)) != null) {
                return c2249PutIfAbsent;
            }
        }
        return c2249M8125;
    }

    /* JADX WARN: Code duplicated, block: B:135:0x018c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:59:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:62:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:64:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:65:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:66:0x010c  */
    /* JADX WARN: Code duplicated, block: B:68:0x0112  */
    /* JADX WARN: Code duplicated, block: B:70:0x0121  */
    /* JADX WARN: Code duplicated, block: B:73:0x0129 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x012b  */
    /* JADX WARN: Code duplicated, block: B:77:0x0131  */
    /* JADX WARN: Code duplicated, block: B:78:0x0135  */
    /* JADX WARN: Code duplicated, block: B:79:0x0139  */
    /* JADX WARN: Switch 'out' block B:57:0x00cd for B:37:0x005d already processed. Defaulting to fallback option. */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m8162(p111.C2250 c2250, java.lang.String str) {
        int i;
        boolean z;
        int length = str.length();
        int[] iArr = new int[1];
        int i2 = 0;
        while (i2 < length) {
            iArr[0] = i2;
            java.lang.String strM8163 = m8163(str, iArr);
            int i3 = iArr[0];
            int length2 = strM8163.length();
            if (length2 == 0) {
                return;
            }
            char cCharAt = strM8163.charAt(0);
            if (cCharAt == '\'') {
                java.lang.String strSubstring = strM8163.substring(1);
                if (strSubstring.length() == 1) {
                    c2250.m8101(strSubstring.charAt(0));
                } else {
                    c2250.m8093(new java.lang.String(strSubstring));
                }
            } else if (cCharAt == 'K') {
                c2250.m8118(length2);
            } else if (cCharAt != 'M') {
                if (cCharAt == 'S') {
                    c2250.m8126(length2, length2);
                } else if (cCharAt == 'a') {
                    c2250.m8129();
                } else if (cCharAt == 'h') {
                    c2250.m8092(length2);
                } else if (cCharAt == 'k') {
                    c2250.m8128(length2);
                } else if (cCharAt == 'm') {
                    c2250.m8091(length2);
                } else if (cCharAt == 's') {
                    c2250.m8136(length2);
                } else if (cCharAt == 'G') {
                    c2250.m8104();
                } else if (cCharAt == 'H') {
                    c2250.m8114(length2);
                } else if (cCharAt == 'Y') {
                    if (length2 != 2) {
                        if (i3 + 1 < length) {
                            iArr[0] = iArr[0] + 1;
                            z = !m8160(m8163(str, iArr));
                            iArr[0] = iArr[0] - 1;
                        } else {
                            z = true;
                        }
                        if (cCharAt == 'x') {
                            c2250.m8097(new p145.C2773().m7960() - 30, z);
                        } else {
                            c2250.m8115(new p145.C2773().m7962() - 30, z);
                        }
                    } else {
                        i = 9;
                        if (i3 + 1 < length) {
                            iArr[0] = iArr[0] + 1;
                            i = m8160(m8163(str, iArr)) ? length2 : 9;
                            iArr[0] = iArr[0] - 1;
                        }
                        if (cCharAt != 'Y') {
                            c2250.m8133(length2, i);
                        } else if (cCharAt != 'x') {
                            c2250.m8137(length2, i);
                        } else if (cCharAt != 'y') {
                            c2250.m8111(length2, i);
                        }
                    }
                } else if (cCharAt != 'Z') {
                    if (cCharAt == 'd') {
                        c2250.m8106(length2);
                    } else if (cCharAt != 'e') {
                        switch (cCharAt) {
                            case 'C':
                                c2250.m8117(length2, length2);
                                continue;
                            case 'D':
                                c2250.m8140(length2);
                                continue;
                            case 'E':
                                if (length2 < 4) {
                                    c2250.m8130();
                                } else {
                                    c2250.m8135();
                                    continue;
                                }
                                break;
                            default:
                                switch (cCharAt) {
                                    case 'w':
                                        c2250.m8096(length2);
                                        break;
                                    case 'x':
                                    case 'y':
                                        if (length2 != 2) {
                                            i = 9;
                                            if (i3 + 1 < length) {
                                                iArr[0] = iArr[0] + 1;
                                                if (m8160(m8163(str, iArr))) {
                                                }
                                                iArr[0] = iArr[0] - 1;
                                            }
                                            if (cCharAt != 'Y') {
                                                c2250.m8133(length2, i);
                                            } else if (cCharAt != 'x') {
                                                c2250.m8137(length2, i);
                                            } else if (cCharAt != 'y') {
                                                c2250.m8111(length2, i);
                                            }
                                        } else {
                                            if (i3 + 1 < length) {
                                                iArr[0] = iArr[0] + 1;
                                                z = !m8160(m8163(str, iArr));
                                                iArr[0] = iArr[0] - 1;
                                            } else {
                                                z = true;
                                            }
                                            if (cCharAt == 'x') {
                                                c2250.m8115(new p145.C2773().m7962() - 30, z);
                                            } else {
                                                c2250.m8097(new p145.C2773().m7960() - 30, z);
                                            }
                                        }
                                        break;
                                    case 'z':
                                        if (length2 < 4) {
                                            c2250.m8123(null);
                                        } else {
                                            c2250.m8112();
                                            continue;
                                        }
                                        break;
                                    default:
                                        throw new java.lang.IllegalArgumentException("Illegal pattern component: " + strM8163);
                                }
                                break;
                        }
                    } else {
                        c2250.m8139(length2);
                    }
                } else if (length2 == 1) {
                    c2250.m8100(null, "Z", false, 2, 2);
                } else if (length2 == 2) {
                    c2250.m8100(null, "Z", true, 2, 2);
                } else {
                    c2250.m8127();
                }
            } else if (length2 < 3) {
                c2250.m8141(length2);
            } else if (length2 >= 4) {
                c2250.m8099();
            } else {
                c2250.m8134();
            }
            i2 = i3 + 1;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.String m8163(java.lang.String str, int[] iArr) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        int i = iArr[0];
        int length = str.length();
        char cCharAt = str.charAt(i);
        if ((cCharAt < 'A' || cCharAt > 'Z') && (cCharAt < 'a' || cCharAt > 'z')) {
            sb.append('\'');
            boolean z = false;
            while (i < length) {
                char cCharAt2 = str.charAt(i);
                if (cCharAt2 != '\'') {
                    if (!z && ((cCharAt2 >= 'A' && cCharAt2 <= 'Z') || (cCharAt2 >= 'a' && cCharAt2 <= 'z'))) {
                        i--;
                        break;
                    }
                    sb.append(cCharAt2);
                } else {
                    int i2 = i + 1;
                    if (i2 >= length || str.charAt(i2) != '\'') {
                        z = !z;
                    } else {
                        sb.append(cCharAt2);
                        i = i2;
                    }
                }
                i++;
            }
        } else {
            sb.append(cCharAt);
            while (true) {
                int i3 = i + 1;
                if (i3 >= length || str.charAt(i3) != cCharAt) {
                    break;
                }
                sb.append(cCharAt);
                i = i3;
            }
        }
        iArr[0] = i;
        return sb.toString();
    }
}
