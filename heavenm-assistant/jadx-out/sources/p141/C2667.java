package p141;

/* JADX INFO: renamed from: 䆛.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2667 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final int[] f11536 = {android.R.attr.indeterminateDrawable, android.R.attr.progressDrawable};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.graphics.Bitmap f11537;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.ProgressBar f11538;

    /* JADX INFO: renamed from: 䆛.ฝ$Ⲩ, reason: contains not printable characters */
    public static class C2668 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m9501(android.graphics.drawable.LayerDrawable layerDrawable, android.graphics.drawable.LayerDrawable layerDrawable2, int i) {
            layerDrawable2.setLayerGravity(i, layerDrawable.getLayerGravity(i));
            layerDrawable2.setLayerWidth(i, layerDrawable.getLayerWidth(i));
            layerDrawable2.setLayerHeight(i, layerDrawable.getLayerHeight(i));
            layerDrawable2.setLayerInsetLeft(i, layerDrawable.getLayerInsetLeft(i));
            layerDrawable2.setLayerInsetRight(i, layerDrawable.getLayerInsetRight(i));
            layerDrawable2.setLayerInsetTop(i, layerDrawable.getLayerInsetTop(i));
            layerDrawable2.setLayerInsetBottom(i, layerDrawable.getLayerInsetBottom(i));
            layerDrawable2.setLayerInsetStart(i, layerDrawable.getLayerInsetStart(i));
            layerDrawable2.setLayerInsetEnd(i, layerDrawable.getLayerInsetEnd(i));
        }
    }

    public C2667(android.widget.ProgressBar progressBar) {
        this.f11538 = progressBar;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.graphics.Bitmap m9496() {
        return this.f11537;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo9497(android.util.AttributeSet attributeSet, int i) {
        p141.C2689 c2689M9561 = p141.C2689.m9561(this.f11538.getContext(), attributeSet, f11536, i, 0);
        android.graphics.drawable.Drawable drawableM9564 = c2689M9561.m9564(0);
        if (drawableM9564 != null) {
            this.f11538.setIndeterminateDrawable(m9500(drawableM9564));
        }
        android.graphics.drawable.Drawable drawableM9565 = c2689M9561.m9564(1);
        if (drawableM9565 != null) {
            this.f11538.setProgressDrawable(m9499(drawableM9565, false));
        }
        c2689M9561.m9573();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.drawable.shapes.Shape m9498() {
        return new android.graphics.drawable.shapes.RoundRectShape(new float[]{5.0f, 5.0f, 5.0f, 5.0f, 5.0f, 5.0f, 5.0f, 5.0f}, null, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m9499(android.graphics.drawable.Drawable drawable, boolean z) {
        if (drawable instanceof p003.InterfaceC0825) {
            p003.InterfaceC0825 interfaceC0825 = (p003.InterfaceC0825) drawable;
            android.graphics.drawable.Drawable drawableM4340 = interfaceC0825.m4340();
            if (drawableM4340 != null) {
                interfaceC0825.m4341(m9499(drawableM4340, z));
                return drawable;
            }
        } else {
            if (drawable instanceof android.graphics.drawable.LayerDrawable) {
                android.graphics.drawable.LayerDrawable layerDrawable = (android.graphics.drawable.LayerDrawable) drawable;
                int numberOfLayers = layerDrawable.getNumberOfLayers();
                android.graphics.drawable.Drawable[] drawableArr = new android.graphics.drawable.Drawable[numberOfLayers];
                for (int i = 0; i < numberOfLayers; i++) {
                    int id = layerDrawable.getId(i);
                    drawableArr[i] = m9499(layerDrawable.getDrawable(i), id == 16908301 || id == 16908303);
                }
                android.graphics.drawable.LayerDrawable layerDrawable2 = new android.graphics.drawable.LayerDrawable(drawableArr);
                for (int i2 = 0; i2 < numberOfLayers; i2++) {
                    layerDrawable2.setId(i2, layerDrawable.getId(i2));
                    p141.C2667.C2668.m9501(layerDrawable, layerDrawable2, i2);
                }
                return layerDrawable2;
            }
            if (drawable instanceof android.graphics.drawable.BitmapDrawable) {
                android.graphics.drawable.BitmapDrawable bitmapDrawable = (android.graphics.drawable.BitmapDrawable) drawable;
                android.graphics.Bitmap bitmap = bitmapDrawable.getBitmap();
                if (this.f11537 == null) {
                    this.f11537 = bitmap;
                }
                android.graphics.drawable.ShapeDrawable shapeDrawable = new android.graphics.drawable.ShapeDrawable(m9498());
                shapeDrawable.getPaint().setShader(new android.graphics.BitmapShader(bitmap, android.graphics.Shader.TileMode.REPEAT, android.graphics.Shader.TileMode.CLAMP));
                shapeDrawable.getPaint().setColorFilter(bitmapDrawable.getPaint().getColorFilter());
                return z ? new android.graphics.drawable.ClipDrawable(shapeDrawable, 3, 1) : shapeDrawable;
            }
        }
        return drawable;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9500(android.graphics.drawable.Drawable drawable) {
        if (!(drawable instanceof android.graphics.drawable.AnimationDrawable)) {
            return drawable;
        }
        android.graphics.drawable.AnimationDrawable animationDrawable = (android.graphics.drawable.AnimationDrawable) drawable;
        int numberOfFrames = animationDrawable.getNumberOfFrames();
        android.graphics.drawable.AnimationDrawable animationDrawable2 = new android.graphics.drawable.AnimationDrawable();
        animationDrawable2.setOneShot(animationDrawable.isOneShot());
        for (int i = 0; i < numberOfFrames; i++) {
            android.graphics.drawable.Drawable drawableM9499 = m9499(animationDrawable.getFrame(i), true);
            drawableM9499.setLevel(10000);
            animationDrawable2.addFrame(drawableM9499, animationDrawable.getDuration(i));
        }
        animationDrawable2.setLevel(10000);
        return animationDrawable2;
    }
}
