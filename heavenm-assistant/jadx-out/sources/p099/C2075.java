package p099;

/* JADX INFO: renamed from: 㚠.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2075 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m7466(android.view.View view, java.lang.String str) {
        java.lang.Object tag = view.getTag();
        if (!(tag instanceof java.lang.String)) {
            return false;
        }
        java.lang.String str2 = (java.lang.String) tag;
        return str2.equals(str) || p099.C2069.m7451(str2.split(p067.C1497.m6528("Os4=\n", "ZrJoRSEq3sCNtyTdcWBCak8lZconL1okBWWnr1Kix2U=\n")), str);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.ArrayList<android.view.View> m7467(android.view.ViewGroup viewGroup, java.lang.String str) {
        java.util.ArrayList<android.view.View> arrayList = new java.util.ArrayList<>();
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof android.view.ViewGroup) {
                arrayList.addAll(m7467((android.view.ViewGroup) childAt, str));
            }
            java.lang.Object tag = childAt.getTag();
            if (tag instanceof java.lang.String) {
                java.lang.String str2 = (java.lang.String) tag;
                if (str2.equals(str)) {
                    arrayList.add(childAt);
                } else if (p099.C2069.m7451(str2.split(p067.C1497.m6528("qZ4=\n", "9eJb9LMBmkUN7B81lY9wMV0qqpMV5wB7T7LAOcIpXrY=\n")), str)) {
                    arrayList.add(childAt);
                }
            }
        }
        return arrayList;
    }
}
