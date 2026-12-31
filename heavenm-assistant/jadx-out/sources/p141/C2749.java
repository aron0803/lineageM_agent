package p141;

/* JADX INFO: renamed from: 䆛.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2749 extends android.widget.ImageButton {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f11801;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2684 f11802;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f11803;

    public C2749(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8515);
    }

    @Override // android.widget.ImageView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            c2684.m9549();
        }
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    public android.content.res.ColorStateList getSupportImageTintList() {
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            return c2684.m9554();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportImageTintMode() {
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            return c2684.m9557();
        }
        return null;
    }

    @Override // android.widget.ImageView, android.view.View
    public boolean hasOverlappingRendering() {
        return this.f11802.m9550() && super.hasOverlappingRendering();
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.ImageView
    public void setImageBitmap(android.graphics.Bitmap bitmap) {
        super.setImageBitmap(bitmap);
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            c2684.m9549();
        }
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(android.graphics.drawable.Drawable drawable) {
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null && drawable != null && !this.f11803) {
            c2684.m9546(drawable);
        }
        super.setImageDrawable(drawable);
        p141.C2684 c2685 = this.f11802;
        if (c2685 != null) {
            c2685.m9549();
            if (this.f11803) {
                return;
            }
            this.f11802.m9548();
        }
    }

    @Override // android.widget.ImageView
    public void setImageLevel(int i) {
        super.setImageLevel(i);
        this.f11803 = true;
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i) {
        this.f11802.m9547(i);
    }

    @Override // android.widget.ImageView
    public void setImageURI(android.net.Uri uri) {
        super.setImageURI(uri);
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            c2684.m9549();
        }
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11801;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    public void setSupportImageTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            c2684.m9556(colorStateList);
        }
    }

    public void setSupportImageTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2684 c2684 = this.f11802;
        if (c2684 != null) {
            c2684.m9553(mode);
        }
    }

    public C2749(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        this.f11803 = false;
        p141.C2748.m9801(this, getContext());
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11801 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2684 c2684 = new p141.C2684(this);
        this.f11802 = c2684;
        c2684.m9552(attributeSet, i);
    }
}
