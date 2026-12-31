package p018;

/* JADX INFO: renamed from: ఓ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0989 implements android.animation.TypeEvaluator<java.lang.Integer> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p018.C0989 f4545 = new p018.C0989();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p018.C0989 m4908() {
        return f4545;
    }

    @Override // android.animation.TypeEvaluator
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Integer evaluate(float f, java.lang.Integer num, java.lang.Integer num2) {
        int iIntValue = num.intValue();
        float f2 = ((iIntValue >> 24) & 255) / 255.0f;
        int iIntValue2 = num2.intValue();
        float fPow = (float) java.lang.Math.pow(((iIntValue >> 16) & 255) / 255.0f, 2.2d);
        float fPow2 = (float) java.lang.Math.pow(((iIntValue >> 8) & 255) / 255.0f, 2.2d);
        float fPow3 = (float) java.lang.Math.pow((iIntValue & 255) / 255.0f, 2.2d);
        float fPow4 = (float) java.lang.Math.pow(((iIntValue2 >> 16) & 255) / 255.0f, 2.2d);
        float f3 = f2 + (((((iIntValue2 >> 24) & 255) / 255.0f) - f2) * f);
        float fPow5 = fPow2 + ((((float) java.lang.Math.pow(((iIntValue2 >> 8) & 255) / 255.0f, 2.2d)) - fPow2) * f);
        float fPow6 = fPow3 + (f * (((float) java.lang.Math.pow((iIntValue2 & 255) / 255.0f, 2.2d)) - fPow3));
        return java.lang.Integer.valueOf((java.lang.Math.round(((float) java.lang.Math.pow(fPow + ((fPow4 - fPow) * f), 0.45454545454545453d)) * 255.0f) << 16) | (java.lang.Math.round(f3 * 255.0f) << 24) | (java.lang.Math.round(((float) java.lang.Math.pow(fPow5, 0.45454545454545453d)) * 255.0f) << 8) | java.lang.Math.round(((float) java.lang.Math.pow(fPow6, 0.45454545454545453d)) * 255.0f));
    }
}
