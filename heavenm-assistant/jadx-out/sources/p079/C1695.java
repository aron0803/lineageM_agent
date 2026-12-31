package p079;

/* JADX INFO: renamed from: ⲏ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1695 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<android.util.TypedValue> f8882 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6932(android.content.res.Resources resources, org.xmlpull.v1.XmlPullParser xmlPullParser, android.util.AttributeSet attributeSet, android.content.res.Resources.Theme theme) throws org.xmlpull.v1.XmlPullParserException {
        java.lang.String name = xmlPullParser.getName();
        if (name.equals("selector")) {
            return m6937(resources, xmlPullParser, attributeSet, theme);
        }
        throw new org.xmlpull.v1.XmlPullParserException(xmlPullParser.getPositionDescription() + ": invalid color state list tag " + name);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.util.TypedValue m6933() {
        java.lang.ThreadLocal<android.util.TypedValue> threadLocal = f8882;
        android.util.TypedValue typedValue = threadLocal.get();
        if (typedValue != null) {
            return typedValue;
        }
        android.util.TypedValue typedValue2 = new android.util.TypedValue();
        threadLocal.set(typedValue2);
        return typedValue2;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m6934(int i, float f, float f2) {
        boolean z = f2 >= 0.0f && f2 <= 100.0f;
        if (f == 1.0f && !z) {
            return i;
        }
        int iM9805 = p143.C2758.m9805((int) ((android.graphics.Color.alpha(i) * f) + 0.5f), 0, 255);
        if (z) {
            p079.C1706 c1706M6961 = p079.C1706.m6961(i);
            i = p079.C1706.m6964(c1706M6961.m6974(), c1706M6961.m6969(), f2);
        }
        return (i & 16777215) | (iM9805 << 24);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6935(android.content.res.Resources resources, org.xmlpull.v1.XmlPullParser xmlPullParser, android.content.res.Resources.Theme theme) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        int next;
        android.util.AttributeSet attributeSetAsAttributeSet = android.util.Xml.asAttributeSet(xmlPullParser);
        do {
            next = xmlPullParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next == 2) {
            return m6932(resources, xmlPullParser, attributeSetAsAttributeSet, theme);
        }
        throw new org.xmlpull.v1.XmlPullParserException("No start tag found");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static android.content.res.TypedArray m6936(android.content.res.Resources resources, android.content.res.Resources.Theme theme, android.util.AttributeSet attributeSet, int[] iArr) {
        return theme == null ? resources.obtainAttributes(attributeSet, iArr) : theme.obtainStyledAttributes(attributeSet, iArr, 0, 0);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0095  */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6937(android.content.res.Resources resources, org.xmlpull.v1.XmlPullParser xmlPullParser, android.util.AttributeSet attributeSet, android.content.res.Resources.Theme theme) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        int depth;
        int color;
        float f;
        int i = 1;
        int depth2 = xmlPullParser.getDepth() + 1;
        int[][] iArr = new int[20][];
        int[] iArrM6997 = new int[20];
        int i2 = 0;
        while (true) {
            int next = xmlPullParser.next();
            if (next == i || ((depth = xmlPullParser.getDepth()) < depth2 && next == 3)) {
                break;
            }
            if (next == 2 && depth <= depth2 && xmlPullParser.getName().equals("item")) {
                android.content.res.TypedArray typedArrayM6936 = m6936(resources, theme, attributeSet, p109.C2222.f10425);
                int i3 = p109.C2222.f10427;
                int resourceId = typedArrayM6936.getResourceId(i3, -1);
                if (resourceId == -1 || m6938(resources, resourceId)) {
                    color = typedArrayM6936.getColor(i3, -65281);
                } else {
                    try {
                        color = m6935(resources, resources.getXml(resourceId), theme).getDefaultColor();
                    } catch (java.lang.Exception unused) {
                        color = typedArrayM6936.getColor(p109.C2222.f10427, -65281);
                    }
                }
                int i4 = p109.C2222.f10436;
                float f2 = 1.0f;
                if (typedArrayM6936.hasValue(i4)) {
                    f2 = typedArrayM6936.getFloat(i4, 1.0f);
                } else {
                    int i5 = p109.C2222.f10428;
                    if (typedArrayM6936.hasValue(i5)) {
                        f2 = typedArrayM6936.getFloat(i5, 1.0f);
                    }
                }
                if (p129.C2574.m9285()) {
                    int i6 = p109.C2222.f10443;
                    if (typedArrayM6936.hasValue(i6)) {
                        f = typedArrayM6936.getFloat(i6, -1.0f);
                    } else {
                        f = typedArrayM6936.getFloat(p109.C2222.f10433, -1.0f);
                    }
                } else {
                    f = typedArrayM6936.getFloat(p109.C2222.f10433, -1.0f);
                }
                typedArrayM6936.recycle();
                int attributeCount = attributeSet.getAttributeCount();
                int[] iArr2 = new int[attributeCount];
                int i7 = 0;
                for (int i8 = 0; i8 < attributeCount; i8++) {
                    int attributeNameResource = attributeSet.getAttributeNameResource(i8);
                    if (attributeNameResource != 16843173 && attributeNameResource != 16843551 && attributeNameResource != p109.C2223.f10446 && attributeNameResource != p109.C2223.f10444) {
                        int i9 = i7 + 1;
                        if (!attributeSet.getAttributeBooleanValue(i8, false)) {
                            attributeNameResource = -attributeNameResource;
                        }
                        iArr2[i7] = attributeNameResource;
                        i7 = i9;
                    }
                }
                int[] iArrTrimStateSet = android.util.StateSet.trimStateSet(iArr2, i7);
                iArrM6997 = p079.C1713.m6997(iArrM6997, i2, m6934(color, f2, f));
                iArr = (int[][]) p079.C1713.m6995(iArr, i2, iArrTrimStateSet);
                i2++;
            }
            i = 1;
        }
        int[] iArr3 = new int[i2];
        int[][] iArr4 = new int[i2][];
        java.lang.System.arraycopy(iArrM6997, 0, iArr3, 0, i2);
        java.lang.System.arraycopy(iArr, 0, iArr4, 0, i2);
        return new android.content.res.ColorStateList(iArr4, iArr3);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m6938(android.content.res.Resources resources, int i) {
        android.util.TypedValue typedValueM6933 = m6933();
        resources.getValue(i, typedValueM6933, true);
        int i2 = typedValueM6933.type;
        return i2 >= 28 && i2 <= 31;
    }
}
