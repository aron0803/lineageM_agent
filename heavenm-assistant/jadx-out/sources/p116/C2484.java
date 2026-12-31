package p116;

/* JADX INFO: renamed from: 㳪.㳪, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2484 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m8960(android.view.MenuItem menuItem, char c, int i) {
        if (menuItem instanceof p000.InterfaceMenuItemC0813) {
            ((p000.InterfaceMenuItemC0813) menuItem).setAlphabeticShortcut(c, i);
        } else if (android.os.Build.VERSION.SDK_INT >= 26) {
            menuItem.setAlphabeticShortcut(c, i);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8961(android.view.MenuItem menuItem, java.lang.CharSequence charSequence) {
        if (menuItem instanceof p000.InterfaceMenuItemC0813) {
            ((p000.InterfaceMenuItemC0813) menuItem).setContentDescription(charSequence);
        } else if (android.os.Build.VERSION.SDK_INT >= 26) {
            menuItem.setContentDescription(charSequence);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m8962(android.view.MenuItem menuItem, char c, int i) {
        if (menuItem instanceof p000.InterfaceMenuItemC0813) {
            ((p000.InterfaceMenuItemC0813) menuItem).setNumericShortcut(c, i);
        } else if (android.os.Build.VERSION.SDK_INT >= 26) {
            menuItem.setNumericShortcut(c, i);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.view.MenuItem m8963(android.view.MenuItem menuItem, p116.AbstractC2410 abstractC2410) {
        return menuItem instanceof p000.InterfaceMenuItemC0813 ? ((p000.InterfaceMenuItemC0813) menuItem).mo316(abstractC2410) : menuItem;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m8964(android.view.MenuItem menuItem, java.lang.CharSequence charSequence) {
        if (menuItem instanceof p000.InterfaceMenuItemC0813) {
            ((p000.InterfaceMenuItemC0813) menuItem).setTooltipText(charSequence);
        } else if (android.os.Build.VERSION.SDK_INT >= 26) {
            menuItem.setTooltipText(charSequence);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m8965(android.view.MenuItem menuItem, android.content.res.ColorStateList colorStateList) {
        if (menuItem instanceof p000.InterfaceMenuItemC0813) {
            ((p000.InterfaceMenuItemC0813) menuItem).setIconTintList(colorStateList);
        } else if (android.os.Build.VERSION.SDK_INT >= 26) {
            menuItem.setIconTintList(colorStateList);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m8966(android.view.MenuItem menuItem, android.graphics.PorterDuff.Mode mode) {
        if (menuItem instanceof p000.InterfaceMenuItemC0813) {
            ((p000.InterfaceMenuItemC0813) menuItem).setIconTintMode(mode);
        } else if (android.os.Build.VERSION.SDK_INT >= 26) {
            menuItem.setIconTintMode(mode);
        }
    }
}
