package p112;

/* JADX INFO: renamed from: 㫗.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2279 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Deque<java.lang.ref.WeakReference<org.xmlpull.v1.XmlPullParser>> f10628 = new java.util.ArrayDeque();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m8283(org.xmlpull.v1.XmlPullParser xmlPullParser) {
        if (xmlPullParser != null) {
            try {
                if (xmlPullParser.getEventType() != 3 && xmlPullParser.getEventType() != 1) {
                    return false;
                }
            } catch (org.xmlpull.v1.XmlPullParserException unused) {
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static org.xmlpull.v1.XmlPullParser m8284(java.util.Deque<java.lang.ref.WeakReference<org.xmlpull.v1.XmlPullParser>> deque) {
        while (!deque.isEmpty()) {
            org.xmlpull.v1.XmlPullParser xmlPullParser = deque.peek().get();
            if (!m8283(xmlPullParser)) {
                return xmlPullParser;
            }
            deque.pop();
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m8285(org.xmlpull.v1.XmlPullParser xmlPullParser, org.xmlpull.v1.XmlPullParser xmlPullParser2) {
        if (xmlPullParser2 == null || xmlPullParser == xmlPullParser2) {
            return false;
        }
        try {
            if (xmlPullParser2.getEventType() == 2) {
                return "include".equals(xmlPullParser2.getName());
            }
            return false;
        } catch (org.xmlpull.v1.XmlPullParserException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m8286(android.util.AttributeSet attributeSet) {
        if (!(attributeSet instanceof org.xmlpull.v1.XmlPullParser)) {
            return false;
        }
        org.xmlpull.v1.XmlPullParser xmlPullParser = (org.xmlpull.v1.XmlPullParser) attributeSet;
        if (xmlPullParser.getDepth() != 1) {
            return false;
        }
        org.xmlpull.v1.XmlPullParser xmlPullParserM8284 = m8284(this.f10628);
        this.f10628.push(new java.lang.ref.WeakReference<>(xmlPullParser));
        return m8285(xmlPullParser, xmlPullParserM8284);
    }
}
