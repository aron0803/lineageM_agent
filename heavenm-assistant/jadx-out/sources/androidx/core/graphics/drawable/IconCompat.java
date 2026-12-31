package androidx.core.graphics.drawable;

/* JADX INFO: loaded from: classes.dex */
public class IconCompat extends androidx.versionedparcelable.CustomVersionedParcelable {

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final android.graphics.PorterDuff.Mode f833 = android.graphics.PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f834;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.String f835;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.Object f836;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public byte[] f837;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f838;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f839;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.content.res.ColorStateList f840;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.os.Parcelable f841;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String f842;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f843;

    public IconCompat() {
        this.f839 = -1;
        this.f837 = null;
        this.f841 = null;
        this.f843 = 0;
        this.f838 = 0;
        this.f840 = null;
        this.f834 = f833;
        this.f835 = null;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static android.net.Uri m772(android.graphics.drawable.Icon icon) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return icon.getUri();
        }
        try {
            return (android.net.Uri) icon.getClass().getMethod("getUri", null).invoke(icon, null);
        } catch (java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static java.lang.String m773(int i) {
        switch (i) {
            case 1:
                return "BITMAP";
            case 2:
                return "RESOURCE";
            case 3:
                return "DATA";
            case 4:
                return "URI";
            case 5:
                return "BITMAP_MASKABLE";
            case 6:
                return "URI_MASKABLE";
            default:
                return "UNKNOWN";
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static androidx.core.graphics.drawable.IconCompat m774(android.content.res.Resources resources, java.lang.String str, int i) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("Package must not be null.");
        }
        if (i == 0) {
            throw new java.lang.IllegalArgumentException("Drawable resource ID must not be 0");
        }
        androidx.core.graphics.drawable.IconCompat iconCompat = new androidx.core.graphics.drawable.IconCompat(2);
        iconCompat.f843 = i;
        if (resources != null) {
            try {
                iconCompat.f836 = resources.getResourceName(i);
            } catch (android.content.res.Resources.NotFoundException unused) {
                throw new java.lang.IllegalArgumentException("Icon resource cannot be found");
            }
        } else {
            iconCompat.f836 = str;
        }
        iconCompat.f842 = str;
        return iconCompat;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m775(android.graphics.drawable.Icon icon) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return icon.getResPackage();
        }
        try {
            return (java.lang.String) icon.getClass().getMethod("getResPackage", null).invoke(icon, null);
        } catch (java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.graphics.Bitmap m776(android.graphics.Bitmap bitmap, boolean z) {
        int iMin = (int) (java.lang.Math.min(bitmap.getWidth(), bitmap.getHeight()) * 0.6666667f);
        android.graphics.Bitmap bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(iMin, iMin, android.graphics.Bitmap.Config.ARGB_8888);
        android.graphics.Canvas canvas = new android.graphics.Canvas(bitmapCreateBitmap);
        android.graphics.Paint paint = new android.graphics.Paint(3);
        float f = iMin;
        float f2 = 0.5f * f;
        float f3 = 0.9166667f * f2;
        if (z) {
            float f4 = 0.010416667f * f;
            paint.setColor(0);
            paint.setShadowLayer(f4, 0.0f, f * 0.020833334f, 1023410176);
            canvas.drawCircle(f2, f2, f3, paint);
            paint.setShadowLayer(f4, 0.0f, 0.0f, 503316480);
            canvas.drawCircle(f2, f2, f3, paint);
            paint.clearShadowLayer();
        }
        paint.setColor(-16777216);
        android.graphics.Shader.TileMode tileMode = android.graphics.Shader.TileMode.CLAMP;
        android.graphics.BitmapShader bitmapShader = new android.graphics.BitmapShader(bitmap, tileMode, tileMode);
        android.graphics.Matrix matrix = new android.graphics.Matrix();
        matrix.setTranslate((-(bitmap.getWidth() - iMin)) / 2, (-(bitmap.getHeight() - iMin)) / 2);
        bitmapShader.setLocalMatrix(matrix);
        paint.setShader(bitmapShader);
        canvas.drawCircle(f2, f2, f3, paint);
        canvas.setBitmap(null);
        return bitmapCreateBitmap;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m777(android.graphics.drawable.Icon icon) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return icon.getResId();
        }
        try {
            return ((java.lang.Integer) icon.getClass().getMethod("getResId", null).invoke(icon, null)).intValue();
        } catch (java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused) {
            return 0;
        }
    }

    public java.lang.String toString() {
        if (this.f839 == -1) {
            return java.lang.String.valueOf(this.f836);
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder("Icon(typ=");
        sb.append(m773(this.f839));
        switch (this.f839) {
            case 1:
            case 5:
                sb.append(" size=");
                sb.append(((android.graphics.Bitmap) this.f836).getWidth());
                sb.append("x");
                sb.append(((android.graphics.Bitmap) this.f836).getHeight());
                break;
            case 2:
                sb.append(" pkg=");
                sb.append(this.f842);
                sb.append(" id=");
                sb.append(java.lang.String.format("0x%08x", java.lang.Integer.valueOf(m779())));
                break;
            case 3:
                sb.append(" len=");
                sb.append(this.f843);
                if (this.f838 != 0) {
                    sb.append(" off=");
                    sb.append(this.f838);
                }
                break;
            case 4:
            case 6:
                sb.append(" uri=");
                sb.append(this.f836);
                break;
        }
        if (this.f840 != null) {
            sb.append(" tint=");
            sb.append(this.f840);
        }
        if (this.f834 != f833) {
            sb.append(" mode=");
            sb.append(this.f834);
        }
        sb.append(")");
        return sb.toString();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.io.InputStream m778(android.content.Context context) {
        android.net.Uri uriM780 = m780();
        java.lang.String scheme = uriM780.getScheme();
        if ("content".equals(scheme) || "file".equals(scheme)) {
            try {
                return context.getContentResolver().openInputStream(uriM780);
            } catch (java.lang.Exception unused) {
                uriM780.toString();
                return null;
            }
        }
        try {
            return new java.io.FileInputStream(new java.io.File((java.lang.String) this.f836));
        } catch (java.io.FileNotFoundException unused2) {
            uriM780.toString();
            return null;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m779() {
        int i = this.f839;
        if (i == -1) {
            return m777((android.graphics.drawable.Icon) this.f836);
        }
        if (i == 2) {
            return this.f843;
        }
        throw new java.lang.IllegalStateException("called getResId() on " + this);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.net.Uri m780() {
        int i = this.f839;
        if (i == -1) {
            return m772((android.graphics.drawable.Icon) this.f836);
        }
        if (i == 4 || i == 6) {
            return android.net.Uri.parse((java.lang.String) this.f836);
        }
        throw new java.lang.IllegalStateException("called getUri() on " + this);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m781(boolean z) {
        this.f835 = this.f834.name();
        switch (this.f839) {
            case -1:
                if (z) {
                    throw new java.lang.IllegalArgumentException("Can't serialize Icon created with IconCompat#createFromIcon");
                }
                this.f841 = (android.os.Parcelable) this.f836;
                return;
            case 0:
            default:
                return;
            case 1:
            case 5:
                if (!z) {
                    this.f841 = (android.os.Parcelable) this.f836;
                    return;
                }
                android.graphics.Bitmap bitmap = (android.graphics.Bitmap) this.f836;
                java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
                bitmap.compress(android.graphics.Bitmap.CompressFormat.PNG, 90, byteArrayOutputStream);
                this.f837 = byteArrayOutputStream.toByteArray();
                return;
            case 2:
                this.f837 = ((java.lang.String) this.f836).getBytes(java.nio.charset.Charset.forName("UTF-16"));
                return;
            case 3:
                this.f837 = (byte[]) this.f836;
                return;
            case 4:
            case 6:
                this.f837 = this.f836.toString().getBytes(java.nio.charset.Charset.forName("UTF-16"));
                return;
        }
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.graphics.drawable.Icon m782() {
        return m784(null);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m783() {
        this.f834 = android.graphics.PorterDuff.Mode.valueOf(this.f835);
        switch (this.f839) {
            case -1:
                android.os.Parcelable parcelable = this.f841;
                if (parcelable == null) {
                    throw new java.lang.IllegalArgumentException("Invalid icon");
                }
                this.f836 = parcelable;
                return;
            case 0:
            default:
                return;
            case 1:
            case 5:
                android.os.Parcelable parcelable2 = this.f841;
                if (parcelable2 != null) {
                    this.f836 = parcelable2;
                    return;
                }
                byte[] bArr = this.f837;
                this.f836 = bArr;
                this.f839 = 3;
                this.f843 = 0;
                this.f838 = bArr.length;
                return;
            case 2:
            case 4:
            case 6:
                java.lang.String str = new java.lang.String(this.f837, java.nio.charset.Charset.forName("UTF-16"));
                this.f836 = str;
                if (this.f839 == 2 && this.f842 == null) {
                    this.f842 = str.split(":", -1)[0];
                    return;
                }
                return;
            case 3:
                this.f836 = this.f837;
                return;
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.graphics.drawable.Icon m784(android.content.Context context) {
        android.graphics.drawable.Icon iconCreateWithBitmap;
        switch (this.f839) {
            case -1:
                return (android.graphics.drawable.Icon) this.f836;
            case 0:
            default:
                throw new java.lang.IllegalArgumentException("Unknown type");
            case 1:
                iconCreateWithBitmap = android.graphics.drawable.Icon.createWithBitmap((android.graphics.Bitmap) this.f836);
                break;
            case 2:
                iconCreateWithBitmap = android.graphics.drawable.Icon.createWithResource(m785(), this.f843);
                break;
            case 3:
                iconCreateWithBitmap = android.graphics.drawable.Icon.createWithData((byte[]) this.f836, this.f843, this.f838);
                break;
            case 4:
                iconCreateWithBitmap = android.graphics.drawable.Icon.createWithContentUri((java.lang.String) this.f836);
                break;
            case 5:
                iconCreateWithBitmap = android.os.Build.VERSION.SDK_INT < 26 ? android.graphics.drawable.Icon.createWithBitmap(m776((android.graphics.Bitmap) this.f836, false)) : android.graphics.drawable.Icon.createWithAdaptiveBitmap((android.graphics.Bitmap) this.f836);
                break;
            case 6:
                int i = android.os.Build.VERSION.SDK_INT;
                if (i >= 30) {
                    iconCreateWithBitmap = android.graphics.drawable.Icon.createWithAdaptiveBitmapContentUri(m780());
                } else {
                    if (context == null) {
                        throw new java.lang.IllegalArgumentException("Context is required to resolve the file uri of the icon: " + m780());
                    }
                    java.io.InputStream inputStreamM778 = m778(context);
                    if (inputStreamM778 == null) {
                        throw new java.lang.IllegalStateException("Cannot load adaptive icon from uri: " + m780());
                    }
                    if (i < 26) {
                        iconCreateWithBitmap = android.graphics.drawable.Icon.createWithBitmap(m776(android.graphics.BitmapFactory.decodeStream(inputStreamM778), false));
                    } else {
                        iconCreateWithBitmap = android.graphics.drawable.Icon.createWithAdaptiveBitmap(android.graphics.BitmapFactory.decodeStream(inputStreamM778));
                    }
                }
                break;
        }
        android.content.res.ColorStateList colorStateList = this.f840;
        if (colorStateList != null) {
            iconCreateWithBitmap.setTintList(colorStateList);
        }
        android.graphics.PorterDuff.Mode mode = this.f834;
        if (mode != f833) {
            iconCreateWithBitmap.setTintMode(mode);
        }
        return iconCreateWithBitmap;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m785() {
        int i = this.f839;
        if (i == -1) {
            return m775((android.graphics.drawable.Icon) this.f836);
        }
        if (i == 2) {
            return android.text.TextUtils.isEmpty(this.f842) ? ((java.lang.String) this.f836).split(":", -1)[0] : this.f842;
        }
        throw new java.lang.IllegalStateException("called getResPackage() on " + this);
    }

    public IconCompat(int i) {
        this.f837 = null;
        this.f841 = null;
        this.f843 = 0;
        this.f838 = 0;
        this.f840 = null;
        this.f834 = f833;
        this.f835 = null;
        this.f839 = i;
    }
}
