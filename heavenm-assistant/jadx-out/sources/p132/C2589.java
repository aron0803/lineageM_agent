package p132;

/* JADX INFO: renamed from: 䀻.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2589 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m9311(java.lang.Object obj, java.lang.StringBuilder sb) {
        int iLastIndexOf;
        if (obj == null) {
            sb.append("null");
            return;
        }
        java.lang.String simpleName = obj.getClass().getSimpleName();
        if (simpleName.length() <= 0 && (iLastIndexOf = (simpleName = obj.getClass().getName()).lastIndexOf(46)) > 0) {
            simpleName = simpleName.substring(iLastIndexOf + 1);
        }
        sb.append(simpleName);
        sb.append('{');
        sb.append(java.lang.Integer.toHexString(java.lang.System.identityHashCode(obj)));
    }
}
