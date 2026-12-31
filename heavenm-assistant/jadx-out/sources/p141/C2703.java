package p141;

/* JADX INFO: renamed from: 䆛.Ⲵ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2703 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m9633(android.view.View view, java.lang.CharSequence charSequence) {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            view.setTooltipText(charSequence);
        } else {
            p141.ViewOnLongClickListenerC2705.m9641(view, charSequence);
        }
    }
}
