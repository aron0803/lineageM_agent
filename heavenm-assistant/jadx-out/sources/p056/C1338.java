package p056;

/* JADX INFO: renamed from: ᨈ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1338 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int[] f6351 = {android.R.attr.stateListAnimator};

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m6149(android.view.View view, float f) {
        int integer = view.getResources().getInteger(p012.C0873.f3862);
        android.animation.StateListAnimator stateListAnimator = new android.animation.StateListAnimator();
        long j = integer;
        stateListAnimator.addState(new int[]{android.R.attr.enabled, p012.C0869.f3808, -p012.C0869.f3800}, android.animation.ObjectAnimator.ofFloat(view, "elevation", 0.0f).setDuration(j));
        stateListAnimator.addState(new int[]{android.R.attr.enabled}, android.animation.ObjectAnimator.ofFloat(view, "elevation", f).setDuration(j));
        stateListAnimator.addState(new int[0], android.animation.ObjectAnimator.ofFloat(view, "elevation", 0.0f).setDuration(0L));
        view.setStateListAnimator(stateListAnimator);
    }
}
