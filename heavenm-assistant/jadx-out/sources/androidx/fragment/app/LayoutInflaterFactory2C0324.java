package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class LayoutInflaterFactory2C0324 implements android.view.LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0254 f1386;

    /* JADX INFO: renamed from: androidx.fragment.app.㿊$Ⲩ, reason: contains not printable characters */
    public class ViewOnAttachStateChangeListenerC0325 implements android.view.View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0311 f1387;

        public ViewOnAttachStateChangeListenerC0325(androidx.fragment.app.C0311 c0311) {
            this.f1387 = c0311;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
            androidx.fragment.app.Fragment fragmentM1411 = this.f1387.m1411();
            this.f1387.m1416();
            androidx.fragment.app.AbstractC0237.m1127((android.view.ViewGroup) fragmentM1411.f1002.getParent(), androidx.fragment.app.LayoutInflaterFactory2C0324.this.f1386).m1141();
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
        }
    }

    public LayoutInflaterFactory2C0324(androidx.fragment.app.AbstractC0254 abstractC0254) {
        this.f1386 = abstractC0254;
    }

    @Override // android.view.LayoutInflater.Factory
    public android.view.View onCreateView(java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }

    @Override // android.view.LayoutInflater.Factory2
    public android.view.View onCreateView(android.view.View view, java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet) {
        androidx.fragment.app.C0311 c0311M1270;
        if (androidx.fragment.app.C0233.class.getName().equals(str)) {
            return new androidx.fragment.app.C0233(context, attributeSet, this.f1386);
        }
        if (!"fragment".equals(str)) {
            return null;
        }
        java.lang.String attributeValue = attributeSet.getAttributeValue(null, "class");
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p014.C0880.f4248);
        if (attributeValue == null) {
            attributeValue = typedArrayObtainStyledAttributes.getString(p014.C0880.f4251);
        }
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(p014.C0880.f4244, -1);
        java.lang.String string = typedArrayObtainStyledAttributes.getString(p014.C0880.f4246);
        typedArrayObtainStyledAttributes.recycle();
        if (attributeValue == null || !androidx.fragment.app.C0329.m1479(context.getClassLoader(), attributeValue)) {
            return null;
        }
        int id = view != null ? view.getId() : 0;
        if (id == -1 && resourceId == -1 && string == null) {
            throw new java.lang.IllegalArgumentException(attributeSet.getPositionDescription() + ": Must specify unique android:id, android:tag, or have a parent with an id for " + attributeValue);
        }
        androidx.fragment.app.Fragment fragmentM1282 = resourceId != -1 ? this.f1386.m1282(resourceId) : null;
        if (fragmentM1282 == null && string != null) {
            fragmentM1282 = this.f1386.m1291(string);
        }
        if (fragmentM1282 == null && id != -1) {
            fragmentM1282 = this.f1386.m1282(id);
        }
        if (fragmentM1282 == null) {
            fragmentM1282 = this.f1386.m1248().mo1313(context.getClassLoader(), attributeValue);
            fragmentM1282.f980 = true;
            fragmentM1282.f977 = resourceId != 0 ? resourceId : id;
            fragmentM1282.f969 = id;
            fragmentM1282.f967 = string;
            fragmentM1282.f971 = true;
            androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1386;
            fragmentM1282.f1001 = abstractC0254;
            fragmentM1282.f1004 = abstractC0254.m1194();
            fragmentM1282.m1045(this.f1386.m1194().m1447(), attributeSet, fragmentM1282.f993);
            c0311M1270 = this.f1386.m1269(fragmentM1282);
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                fragmentM1282.toString();
                java.lang.Integer.toHexString(resourceId);
            }
        } else {
            if (fragmentM1282.f971) {
                throw new java.lang.IllegalArgumentException(attributeSet.getPositionDescription() + ": Duplicate id 0x" + java.lang.Integer.toHexString(resourceId) + ", tag " + string + ", or parent id 0x" + java.lang.Integer.toHexString(id) + " with another fragment for " + attributeValue);
            }
            fragmentM1282.f971 = true;
            androidx.fragment.app.AbstractC0254 abstractC0255 = this.f1386;
            fragmentM1282.f1001 = abstractC0255;
            fragmentM1282.f1004 = abstractC0255.m1194();
            fragmentM1282.m1045(this.f1386.m1194().m1447(), attributeSet, fragmentM1282.f993);
            c0311M1270 = this.f1386.m1270(fragmentM1282);
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                fragmentM1282.toString();
                java.lang.Integer.toHexString(resourceId);
            }
        }
        fragmentM1282.f981 = (android.view.ViewGroup) view;
        c0311M1270.m1416();
        c0311M1270.m1415();
        android.view.View view2 = fragmentM1282.f1002;
        if (view2 == null) {
            throw new java.lang.IllegalStateException("Fragment " + attributeValue + " did not create a view.");
        }
        if (resourceId != 0) {
            view2.setId(resourceId);
        }
        if (fragmentM1282.f1002.getTag() == null) {
            fragmentM1282.f1002.setTag(string);
        }
        fragmentM1282.f1002.addOnAttachStateChangeListener(new androidx.fragment.app.LayoutInflaterFactory2C0324.ViewOnAttachStateChangeListenerC0325(c0311M1270));
        return fragmentM1282.f1002;
    }
}
