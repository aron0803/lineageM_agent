package p080;

/* JADX INFO: renamed from: Ⲩ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1720 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.view.Display f8930;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.String[] f8932 = {android.widget.GridView.class.getName(), android.widget.GridLayout.class.getName(), android.widget.ListView.class.getName(), android.widget.TableLayout.class.getName()};

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.app.UiAutomation f8931 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.os.HandlerThread f8933 = new android.os.HandlerThread("XMLService");

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m7021(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo, p135.C2601 c2601, int i) {
        p135.C2601 c2602 = new p135.C2601();
        c2602.m9325(accessibilityNodeInfo.getText());
        c2602.m9327(accessibilityNodeInfo.getViewIdResourceName());
        c2602.m9322(accessibilityNodeInfo.getClassName());
        android.graphics.Rect rect = new android.graphics.Rect();
        accessibilityNodeInfo.getBoundsInScreen(rect);
        c2602.m9323(rect.left);
        c2602.m9320(rect.top);
        c2602.m9326(rect.right - rect.left);
        c2602.m9324(rect.bottom - rect.top);
        c2601.m9321(c2602);
        int childCount = accessibilityNodeInfo.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            android.view.accessibility.AccessibilityNodeInfo child = accessibilityNodeInfo.getChild(i2);
            if (child == null) {
                java.lang.String.format("Null child %d/%d, parent: %s", java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(childCount), accessibilityNodeInfo.toString());
            } else if (child.isVisibleToUser()) {
                m7021(child, c2602, i2);
                child.recycle();
            } else {
                java.lang.String.format("Skipping invisible child: %s", child.toString());
            }
        }
    }

    @android.annotation.SuppressLint({"WrongConstant"})
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m7022() {
        android.view.accessibility.AccessibilityNodeInfo rootInActiveWindow;
        try {
            if (f8931 == null) {
                f8933.start();
                android.app.UiAutomation uiAutomation = (android.app.UiAutomation) android.app.UiAutomation.class.getConstructor(android.os.Looper.class, java.lang.Class.forName("android.app.IUiAutomationConnection")).newInstance(f8933.getLooper(), java.lang.Class.forName("android.app.UiAutomationConnection").getConstructor(null).newInstance(null));
                android.app.UiAutomation.class.getMethod("connect", null).invoke(uiAutomation, null);
                f8931 = uiAutomation;
            }
            android.app.UiAutomation uiAutomation2 = f8931;
            if (uiAutomation2 == null || (rootInActiveWindow = uiAutomation2.getRootInActiveWindow()) == null) {
                return null;
            }
            rootInActiveWindow.getClassName().toString();
            android.view.Display displayM7023 = m7023();
            int rotation = displayM7023.getRotation();
            displayM7023.getRealSize(new android.graphics.Point());
            org.xmlpull.v1.XmlSerializer xmlSerializerNewSerializer = android.util.Xml.newSerializer();
            xmlSerializerNewSerializer.setOutput(new java.io.StringWriter());
            xmlSerializerNewSerializer.startDocument("UTF-8", java.lang.Boolean.TRUE);
            xmlSerializerNewSerializer.startTag("", "hierarchy");
            xmlSerializerNewSerializer.attribute("", "rotation", java.lang.Integer.toString(rotation));
            p135.C2601 c2601 = new p135.C2601();
            m7021(rootInActiveWindow, c2601, 0);
            xmlSerializerNewSerializer.endTag("", "hierarchy");
            xmlSerializerNewSerializer.endDocument();
            return p086.C1742.m7106(c2601);
        } catch (java.lang.Exception e) {
            e.toString();
            e.getCause().toString();
        }
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.view.Display m7023() {
        android.view.Display display = f8930;
        if (display != null) {
            return display;
        }
        try {
            java.lang.Class<?> cls = java.lang.Class.forName("android.hardware.display.DisplayManagerGlobal");
            java.lang.Object objInvoke = cls.getMethod("getInstance", null).invoke(null, null);
            if (objInvoke != null) {
                f8930 = (android.view.Display) cls.getMethod("getRealDisplay", java.lang.Integer.TYPE).invoke(objInvoke, 0);
            }
        } catch (java.lang.ClassNotFoundException | java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException e) {
            e.printStackTrace();
        }
        return f8930;
    }
}
