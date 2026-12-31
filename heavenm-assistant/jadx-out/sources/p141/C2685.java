package p141;

/* JADX INFO: renamed from: 䆛.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2685 extends android.graphics.drawable.Drawable {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.appcompat.widget.ActionBarContainer f11574;

    public C2685(androidx.appcompat.widget.ActionBarContainer actionBarContainer) {
        this.f11574 = actionBarContainer;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(android.graphics.Canvas canvas) {
        androidx.appcompat.widget.ActionBarContainer actionBarContainer = this.f11574;
        if (actionBarContainer.f433) {
            android.graphics.drawable.Drawable drawable = actionBarContainer.f432;
            if (drawable != null) {
                drawable.draw(canvas);
                return;
            }
            return;
        }
        android.graphics.drawable.Drawable drawable2 = actionBarContainer.f436;
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        androidx.appcompat.widget.ActionBarContainer actionBarContainer2 = this.f11574;
        android.graphics.drawable.Drawable drawable3 = actionBarContainer2.f437;
        if (drawable3 == null || !actionBarContainer2.f440) {
            return;
        }
        drawable3.draw(canvas);
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return 0;
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(android.graphics.Outline outline) {
        androidx.appcompat.widget.ActionBarContainer actionBarContainer = this.f11574;
        if (actionBarContainer.f433) {
            android.graphics.drawable.Drawable drawable = actionBarContainer.f432;
            if (drawable != null) {
                drawable.getOutline(outline);
                return;
            }
            return;
        }
        android.graphics.drawable.Drawable drawable2 = actionBarContainer.f436;
        if (drawable2 != null) {
            drawable2.getOutline(outline);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(android.graphics.ColorFilter colorFilter) {
    }
}
