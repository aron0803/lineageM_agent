package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0253 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0316<?> f1120;

    public C0253(androidx.fragment.app.AbstractC0316<?> abstractC0316) {
        this.f1120 = abstractC0316;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static androidx.fragment.app.C0253 m1160(androidx.fragment.app.AbstractC0316<?> abstractC0316) {
        return new androidx.fragment.app.C0253((androidx.fragment.app.AbstractC0316) p132.C2588.m9308(abstractC0316, "callbacks == null"));
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m1161() {
        this.f1120.f1359.m1256();
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m1162() {
        this.f1120.f1359.m1293();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m1163() {
        this.f1120.f1359.m1225();
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public android.os.Parcelable m1164() {
        return this.f1120.f1359.m1250();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m1165(android.view.Menu menu) {
        return this.f1120.f1359.m1241(menu);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m1166() {
        this.f1120.f1359.m1273();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m1167(boolean z) {
        this.f1120.f1359.m1260(z);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public android.view.View m1168(android.view.View view, java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet) {
        return this.f1120.f1359.m1238().onCreateView(view, str, context, attributeSet);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m1169() {
        this.f1120.f1359.m1212();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m1170() {
        this.f1120.f1359.m1283();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m1171(android.os.Parcelable parcelable) {
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1120;
        if (!(abstractC0316 instanceof androidx.lifecycle.InterfaceC0350)) {
            throw new java.lang.IllegalStateException("Your FragmentHostCallback must implement ViewModelStoreOwner to call restoreSaveState(). Call restoreAllState()  if you're still using retainNestedNonConfig().");
        }
        abstractC0316.f1359.m1227(parcelable);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m1172(androidx.fragment.app.Fragment fragment) {
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1120;
        abstractC0316.f1359.m1290(abstractC0316, abstractC0316, fragment);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m1173() {
        return this.f1120.f1359.m1216(true);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0254 m1174() {
        return this.f1120.f1359;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m1175(android.view.Menu menu, android.view.MenuInflater menuInflater) {
        return this.f1120.f1359.m1208(menu, menuInflater);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m1176() {
        this.f1120.f1359.m1254();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m1177(android.view.MenuItem menuItem) {
        return this.f1120.f1359.m1268(menuItem);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m1178(android.content.res.Configuration configuration) {
        this.f1120.f1359.m1191(configuration);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m1179(android.view.Menu menu) {
        this.f1120.f1359.m1230(menu);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m1180() {
        this.f1120.f1359.m1198();
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m1181(boolean z) {
        this.f1120.f1359.m1261(z);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m1182() {
        this.f1120.f1359.m1214();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m1183(android.view.MenuItem menuItem) {
        return this.f1120.f1359.m1294(menuItem);
    }
}
