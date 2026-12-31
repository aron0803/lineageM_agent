package p079;

/* JADX INFO: renamed from: ⲏ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1708 {

    /* JADX INFO: renamed from: ⲏ.㷘$ᡋ, reason: contains not printable characters */
    public static final class C1709 implements p079.C1708.InterfaceC1711 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p079.C1708.C1710[] f8906;

        public C1709(p079.C1708.C1710[] c1710Arr) {
            this.f8906 = c1710Arr;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p079.C1708.C1710[] m6984() {
            return this.f8906;
        }
    }

    /* JADX INFO: renamed from: ⲏ.㷘$ⰼ, reason: contains not printable characters */
    public static final class C1710 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f8907;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f8908;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f8909;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.String f8910;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.String f8911;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f8912;

        public C1710(java.lang.String str, int i, boolean z, java.lang.String str2, int i2, int i3) {
            this.f8910 = str;
            this.f8907 = i;
            this.f8908 = z;
            this.f8911 = str2;
            this.f8912 = i2;
            this.f8909 = i3;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m6985() {
            return this.f8909;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m6986() {
            return this.f8912;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean m6987() {
            return this.f8908;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m6988() {
            return this.f8910;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.String m6989() {
            return this.f8911;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int m6990() {
            return this.f8907;
        }
    }

    /* JADX INFO: renamed from: ⲏ.㷘$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC1711 {
    }

    /* JADX INFO: renamed from: ⲏ.㷘$㷘, reason: contains not printable characters */
    public static final class C1712 implements p079.C1708.InterfaceC1711 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f8913;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f8914;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p021.C1016 f8915;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final java.lang.String f8916;

        public C1712(p021.C1016 c1016, int i, int i2, java.lang.String str) {
            this.f8915 = c1016;
            this.f8914 = i;
            this.f8913 = i2;
            this.f8916 = str;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p021.C1016 m6991() {
            return this.f8915;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.String m6992() {
            return this.f8916;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m6993() {
            return this.f8914;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m6994() {
            return this.f8913;
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.util.List<byte[]> m6976(java.lang.String[] strArr) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (java.lang.String str : strArr) {
            arrayList.add(android.util.Base64.decode(str, 0));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p079.C1708.InterfaceC1711 m6977(org.xmlpull.v1.XmlPullParser xmlPullParser, android.content.res.Resources resources) {
        int next;
        do {
            next = xmlPullParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next == 2) {
            return m6982(xmlPullParser, resources);
        }
        throw new org.xmlpull.v1.XmlPullParserException("No start tag found");
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.List<java.util.List<byte[]>> m6978(android.content.res.Resources resources, int i) {
        if (i == 0) {
            return java.util.Collections.EMPTY_LIST;
        }
        android.content.res.TypedArray typedArrayObtainTypedArray = resources.obtainTypedArray(i);
        try {
            if (typedArrayObtainTypedArray.length() == 0) {
                return java.util.Collections.EMPTY_LIST;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            if (m6980(typedArrayObtainTypedArray, 0) == 1) {
                for (int i2 = 0; i2 < typedArrayObtainTypedArray.length(); i2++) {
                    int resourceId = typedArrayObtainTypedArray.getResourceId(i2, 0);
                    if (resourceId != 0) {
                        arrayList.add(m6976(resources.getStringArray(resourceId)));
                    }
                }
            } else {
                arrayList.add(m6976(resources.getStringArray(i)));
            }
            return arrayList;
        } finally {
            typedArrayObtainTypedArray.recycle();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p079.C1708.C1710 m6979(org.xmlpull.v1.XmlPullParser xmlPullParser, android.content.res.Resources resources) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        android.content.res.TypedArray typedArrayObtainAttributes = resources.obtainAttributes(android.util.Xml.asAttributeSet(xmlPullParser), p109.C2222.f10419);
        int i = p109.C2222.f10418;
        if (!typedArrayObtainAttributes.hasValue(i)) {
            i = p109.C2222.f10420;
        }
        int i2 = typedArrayObtainAttributes.getInt(i, 400);
        int i3 = p109.C2222.f10429;
        if (!typedArrayObtainAttributes.hasValue(i3)) {
            i3 = p109.C2222.f10431;
        }
        boolean z = 1 == typedArrayObtainAttributes.getInt(i3, 0);
        int i4 = p109.C2222.f10416;
        if (!typedArrayObtainAttributes.hasValue(i4)) {
            i4 = p109.C2222.f10432;
        }
        int i5 = p109.C2222.f10421;
        if (!typedArrayObtainAttributes.hasValue(i5)) {
            i5 = p109.C2222.f10434;
        }
        java.lang.String string = typedArrayObtainAttributes.getString(i5);
        int i6 = typedArrayObtainAttributes.getInt(i4, 0);
        int i7 = p109.C2222.f10426;
        if (!typedArrayObtainAttributes.hasValue(i7)) {
            i7 = p109.C2222.f10439;
        }
        int resourceId = typedArrayObtainAttributes.getResourceId(i7, 0);
        java.lang.String string2 = typedArrayObtainAttributes.getString(i7);
        typedArrayObtainAttributes.recycle();
        while (xmlPullParser.next() != 3) {
            m6981(xmlPullParser);
        }
        return new p079.C1708.C1710(string2, i2, z, string, i6, resourceId);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m6980(android.content.res.TypedArray typedArray, int i) {
        return typedArray.getType(i);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m6981(org.xmlpull.v1.XmlPullParser xmlPullParser) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        int i = 1;
        while (i > 0) {
            int next = xmlPullParser.next();
            if (next == 2) {
                i++;
            } else if (next == 3) {
                i--;
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p079.C1708.InterfaceC1711 m6982(org.xmlpull.v1.XmlPullParser xmlPullParser, android.content.res.Resources resources) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        xmlPullParser.require(2, null, "font-family");
        if (xmlPullParser.getName().equals("font-family")) {
            return m6983(xmlPullParser, resources);
        }
        m6981(xmlPullParser);
        return null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p079.C1708.InterfaceC1711 m6983(org.xmlpull.v1.XmlPullParser xmlPullParser, android.content.res.Resources resources) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        android.content.res.TypedArray typedArrayObtainAttributes = resources.obtainAttributes(android.util.Xml.asAttributeSet(xmlPullParser), p109.C2222.f10417);
        java.lang.String string = typedArrayObtainAttributes.getString(p109.C2222.f10423);
        java.lang.String string2 = typedArrayObtainAttributes.getString(p109.C2222.f10441);
        java.lang.String string3 = typedArrayObtainAttributes.getString(p109.C2222.f10424);
        int resourceId = typedArrayObtainAttributes.getResourceId(p109.C2222.f10440, 0);
        int integer = typedArrayObtainAttributes.getInteger(p109.C2222.f10435, 1);
        int integer2 = typedArrayObtainAttributes.getInteger(p109.C2222.f10438, 500);
        java.lang.String string4 = typedArrayObtainAttributes.getString(p109.C2222.f10422);
        typedArrayObtainAttributes.recycle();
        if (string != null && string2 != null && string3 != null) {
            while (xmlPullParser.next() != 3) {
                m6981(xmlPullParser);
            }
            return new p079.C1708.C1712(new p021.C1016(string, string2, string3, m6978(resources, resourceId)), integer, integer2, string4);
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        while (xmlPullParser.next() != 3) {
            if (xmlPullParser.getEventType() == 2) {
                if (xmlPullParser.getName().equals("font")) {
                    arrayList.add(m6979(xmlPullParser, resources));
                } else {
                    m6981(xmlPullParser);
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return new p079.C1708.C1709((p079.C1708.C1710[]) arrayList.toArray(new p079.C1708.C1710[arrayList.size()]));
    }
}
