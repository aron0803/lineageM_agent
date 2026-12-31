package p112;

/* JADX INFO: renamed from: 㫗.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2283 {

    /* JADX INFO: renamed from: 㫗.Ⲩ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC2284 {
        void onMenuVisibilityChanged(boolean z);
    }

    /* JADX INFO: renamed from: 㫗.Ⲩ$ⰼ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static abstract class AbstractC2285 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public abstract android.view.View m8332();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public abstract android.graphics.drawable.Drawable m8333();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract java.lang.CharSequence m8334();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public abstract java.lang.CharSequence m8335();

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public abstract void m8336();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public abstract boolean mo8317();

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m8318(android.view.KeyEvent keyEvent) {
        return false;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public abstract void mo8319(boolean z);

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public abstract boolean mo8320(int i, android.view.KeyEvent keyEvent);

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public abstract void mo8321(boolean z);

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public abstract void mo8323(boolean z);

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public abstract void mo8324(java.lang.CharSequence charSequence);

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m8325() {
        return false;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public abstract p114.AbstractC2369 mo8326(p114.AbstractC2369.InterfaceC2370 interfaceC2370);

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public abstract android.content.Context mo8327();

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m8328() {
        return false;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m8329() {
        return false;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public abstract int mo8330();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public abstract void mo8331(android.content.res.Configuration configuration);

    /* JADX INFO: renamed from: 㫗.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C2286 extends android.view.ViewGroup.MarginLayoutParams {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f10632;

        public C2286(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f10632 = 0;
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8758);
            this.f10632 = typedArrayObtainStyledAttributes.getInt(p078.C1691.f8763, 0);
            typedArrayObtainStyledAttributes.recycle();
        }

        public C2286(int i, int i2) {
            super(i, i2);
            this.f10632 = 8388627;
        }

        public C2286(p112.AbstractC2283.C2286 c2286) {
            super((android.view.ViewGroup.MarginLayoutParams) c2286);
            this.f10632 = 0;
            this.f10632 = c2286.f10632;
        }

        public C2286(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f10632 = 0;
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m8322() {
    }
}
