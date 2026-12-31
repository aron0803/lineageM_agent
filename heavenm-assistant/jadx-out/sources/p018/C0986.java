package p018;

/* JADX INFO: renamed from: ఓ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0986 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p137.C2615<java.lang.String, p018.C0987> f4539 = new p137.C2615<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p137.C2615<java.lang.String, android.animation.PropertyValuesHolder[]> f4538 = new p137.C2615<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p018.C0986 m4890(android.content.Context context, android.content.res.TypedArray typedArray, int i) {
        int resourceId;
        if (!typedArray.hasValue(i) || (resourceId = typedArray.getResourceId(i, 0)) == 0) {
            return null;
        }
        return m4891(context, resourceId);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p018.C0986 m4891(android.content.Context context, int i) {
        try {
            android.animation.Animator animatorLoadAnimator = android.animation.AnimatorInflater.loadAnimator(context, i);
            if (animatorLoadAnimator instanceof android.animation.AnimatorSet) {
                return m4893(((android.animation.AnimatorSet) animatorLoadAnimator).getChildAnimations());
            }
            if (animatorLoadAnimator == null) {
                return null;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            arrayList.add(animatorLoadAnimator);
            return m4893(arrayList);
        } catch (java.lang.Exception unused) {
            java.lang.Integer.toHexString(i);
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m4892(p018.C0986 c0986, android.animation.Animator animator) {
        if (animator instanceof android.animation.ObjectAnimator) {
            android.animation.ObjectAnimator objectAnimator = (android.animation.ObjectAnimator) animator;
            c0986.m4894(objectAnimator.getPropertyName(), objectAnimator.getValues());
            c0986.m4895(objectAnimator.getPropertyName(), p018.C0987.m4899(objectAnimator));
        } else {
            throw new java.lang.IllegalArgumentException("Animator must be an ObjectAnimator: " + animator);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p018.C0986 m4893(java.util.List<android.animation.Animator> list) {
        p018.C0986 c0986 = new p018.C0986();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            m4892(c0986, list.get(i));
        }
        return c0986;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p018.C0986) {
            return this.f4539.equals(((p018.C0986) obj).f4539);
        }
        return false;
    }

    public int hashCode() {
        return this.f4539.hashCode();
    }

    public java.lang.String toString() {
        return '\n' + getClass().getName() + '{' + java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)) + " timings: " + this.f4539 + "}\n";
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m4894(java.lang.String str, android.animation.PropertyValuesHolder[] propertyValuesHolderArr) {
        this.f4538.put(str, propertyValuesHolderArr);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m4895(java.lang.String str, p018.C0987 c0987) {
        this.f4539.put(str, c0987);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public long m4896() {
        int size = this.f4539.size();
        long jMax = 0;
        for (int i = 0; i < size; i++) {
            p018.C0987 c0987M9398 = this.f4539.m9398(i);
            jMax = java.lang.Math.max(jMax, c0987M9398.m4902() + c0987M9398.m4905());
        }
        return jMax;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m4897(java.lang.String str) {
        return this.f4539.get(str) != null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p018.C0987 m4898(java.lang.String str) {
        if (m4897(str)) {
            return this.f4539.get(str);
        }
        throw new java.lang.IllegalArgumentException();
    }
}
