package p017;

/* JADX INFO: renamed from: எ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0977 extends java.util.ArrayList<java.lang.String> {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m4851(com.lineagem.botv3.model.C0744 c0744) {
        p062.C1437.C1438 c1438M6365;
        java.util.regex.Pattern patternCompile = java.util.regex.Pattern.compile(p067.C1497.m6528("vDIPFLqb0wbWpY/iog==\n", "4hohP5PHiC74jqa/hkgixntx+m/S9gHc5Jtl+Rh73Xo=\n"));
        int size = size();
        int i = 0;
        while (i < size) {
            java.lang.String str = get(i);
            i++;
            java.lang.String str2 = str;
            java.util.regex.Matcher matcher = patternCompile.matcher(str2);
            if (matcher.find()) {
                java.lang.String strGroup = matcher.group(1);
                java.lang.String strGroup2 = matcher.group(2);
                if (strGroup.equals(c0744.m3797()) && (c1438M6365 = p062.C1437.m6365(c0744.m3791())) != null && strGroup2.equals(c1438M6365.m6367())) {
                    return true;
                }
            } else if (str2.equals(c0744.m3797())) {
                return true;
            }
        }
        return false;
    }
}
