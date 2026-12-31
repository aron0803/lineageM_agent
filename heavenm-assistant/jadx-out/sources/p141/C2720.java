package p141;

/* JADX INFO: renamed from: 䆛.㜿, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2720 extends android.content.res.Resources {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.res.Resources f11692;

    public C2720(android.content.res.Resources resources) {
        super(resources.getAssets(), resources.getDisplayMetrics(), resources.getConfiguration());
        this.f11692 = resources;
    }

    @Override // android.content.res.Resources
    public android.content.res.XmlResourceParser getAnimation(int i) {
        return this.f11692.getAnimation(i);
    }

    @Override // android.content.res.Resources
    public boolean getBoolean(int i) {
        return this.f11692.getBoolean(i);
    }

    @Override // android.content.res.Resources
    public int getColor(int i) {
        return this.f11692.getColor(i);
    }

    @Override // android.content.res.Resources
    public android.content.res.ColorStateList getColorStateList(int i) {
        return this.f11692.getColorStateList(i);
    }

    @Override // android.content.res.Resources
    public android.content.res.Configuration getConfiguration() {
        return this.f11692.getConfiguration();
    }

    @Override // android.content.res.Resources
    public float getDimension(int i) {
        return this.f11692.getDimension(i);
    }

    @Override // android.content.res.Resources
    public int getDimensionPixelOffset(int i) {
        return this.f11692.getDimensionPixelOffset(i);
    }

    @Override // android.content.res.Resources
    public int getDimensionPixelSize(int i) {
        return this.f11692.getDimensionPixelSize(i);
    }

    @Override // android.content.res.Resources
    public android.util.DisplayMetrics getDisplayMetrics() {
        return this.f11692.getDisplayMetrics();
    }

    @Override // android.content.res.Resources
    public android.graphics.drawable.Drawable getDrawable(int i, android.content.res.Resources.Theme theme) {
        return p079.C1696.m6947(this.f11692, i, theme);
    }

    @Override // android.content.res.Resources
    public android.graphics.drawable.Drawable getDrawableForDensity(int i, int i2) {
        return p079.C1696.m6951(this.f11692, i, i2, null);
    }

    @Override // android.content.res.Resources
    public float getFraction(int i, int i2, int i3) {
        return this.f11692.getFraction(i, i2, i3);
    }

    @Override // android.content.res.Resources
    public int getIdentifier(java.lang.String str, java.lang.String str2, java.lang.String str3) {
        return this.f11692.getIdentifier(str, str2, str3);
    }

    @Override // android.content.res.Resources
    public int[] getIntArray(int i) {
        return this.f11692.getIntArray(i);
    }

    @Override // android.content.res.Resources
    public int getInteger(int i) {
        return this.f11692.getInteger(i);
    }

    @Override // android.content.res.Resources
    public android.content.res.XmlResourceParser getLayout(int i) {
        return this.f11692.getLayout(i);
    }

    @Override // android.content.res.Resources
    public android.graphics.Movie getMovie(int i) {
        return this.f11692.getMovie(i);
    }

    @Override // android.content.res.Resources
    public java.lang.String getQuantityString(int i, int i2, java.lang.Object... objArr) {
        return this.f11692.getQuantityString(i, i2, objArr);
    }

    @Override // android.content.res.Resources
    public java.lang.CharSequence getQuantityText(int i, int i2) {
        return this.f11692.getQuantityText(i, i2);
    }

    @Override // android.content.res.Resources
    public java.lang.String getResourceEntryName(int i) {
        return this.f11692.getResourceEntryName(i);
    }

    @Override // android.content.res.Resources
    public java.lang.String getResourceName(int i) {
        return this.f11692.getResourceName(i);
    }

    @Override // android.content.res.Resources
    public java.lang.String getResourcePackageName(int i) {
        return this.f11692.getResourcePackageName(i);
    }

    @Override // android.content.res.Resources
    public java.lang.String getResourceTypeName(int i) {
        return this.f11692.getResourceTypeName(i);
    }

    @Override // android.content.res.Resources
    public java.lang.String getString(int i) {
        return this.f11692.getString(i);
    }

    @Override // android.content.res.Resources
    public java.lang.String[] getStringArray(int i) {
        return this.f11692.getStringArray(i);
    }

    @Override // android.content.res.Resources
    public java.lang.CharSequence getText(int i) {
        return this.f11692.getText(i);
    }

    @Override // android.content.res.Resources
    public java.lang.CharSequence[] getTextArray(int i) {
        return this.f11692.getTextArray(i);
    }

    @Override // android.content.res.Resources
    public void getValue(int i, android.util.TypedValue typedValue, boolean z) {
        this.f11692.getValue(i, typedValue, z);
    }

    @Override // android.content.res.Resources
    public void getValueForDensity(int i, int i2, android.util.TypedValue typedValue, boolean z) {
        p139.C2652.m9461(this.f11692, i, i2, typedValue, z);
    }

    @Override // android.content.res.Resources
    public android.content.res.XmlResourceParser getXml(int i) {
        return this.f11692.getXml(i);
    }

    @Override // android.content.res.Resources
    public android.content.res.TypedArray obtainAttributes(android.util.AttributeSet attributeSet, int[] iArr) {
        return this.f11692.obtainAttributes(attributeSet, iArr);
    }

    @Override // android.content.res.Resources
    public android.content.res.TypedArray obtainTypedArray(int i) {
        return this.f11692.obtainTypedArray(i);
    }

    @Override // android.content.res.Resources
    public java.io.InputStream openRawResource(int i) {
        return this.f11692.openRawResource(i);
    }

    @Override // android.content.res.Resources
    public android.content.res.AssetFileDescriptor openRawResourceFd(int i) {
        return this.f11692.openRawResourceFd(i);
    }

    @Override // android.content.res.Resources
    public void parseBundleExtra(java.lang.String str, android.util.AttributeSet attributeSet, android.os.Bundle bundle) throws org.xmlpull.v1.XmlPullParserException {
        this.f11692.parseBundleExtra(str, attributeSet, bundle);
    }

    @Override // android.content.res.Resources
    public void parseBundleExtras(android.content.res.XmlResourceParser xmlResourceParser, android.os.Bundle bundle) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        this.f11692.parseBundleExtras(xmlResourceParser, bundle);
    }

    @Override // android.content.res.Resources
    public void updateConfiguration(android.content.res.Configuration configuration, android.util.DisplayMetrics displayMetrics) {
        super.updateConfiguration(configuration, displayMetrics);
        android.content.res.Resources resources = this.f11692;
        if (resources != null) {
            resources.updateConfiguration(configuration, displayMetrics);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9684(int i) {
        return super.getDrawable(i);
    }

    @Override // android.content.res.Resources
    public android.graphics.drawable.Drawable getDrawableForDensity(int i, int i2, android.content.res.Resources.Theme theme) {
        return p079.C1696.m6951(this.f11692, i, i2, theme);
    }

    @Override // android.content.res.Resources
    public java.lang.String getQuantityString(int i, int i2) {
        return this.f11692.getQuantityString(i, i2);
    }

    @Override // android.content.res.Resources
    public java.lang.String getString(int i, java.lang.Object... objArr) {
        return this.f11692.getString(i, objArr);
    }

    @Override // android.content.res.Resources
    public java.lang.CharSequence getText(int i, java.lang.CharSequence charSequence) {
        return this.f11692.getText(i, charSequence);
    }

    @Override // android.content.res.Resources
    public void getValue(java.lang.String str, android.util.TypedValue typedValue, boolean z) {
        this.f11692.getValue(str, typedValue, z);
    }

    @Override // android.content.res.Resources
    public java.io.InputStream openRawResource(int i, android.util.TypedValue typedValue) {
        return this.f11692.openRawResource(i, typedValue);
    }
}
