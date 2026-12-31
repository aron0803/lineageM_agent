package p018;

/* JADX INFO: renamed from: ఓ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0990 extends android.util.Property<android.widget.ImageView, android.graphics.Matrix> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.Matrix f4546;

    public C0990() {
        super(android.graphics.Matrix.class, "imageMatrixProperty");
        this.f4546 = new android.graphics.Matrix();
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void set(android.widget.ImageView imageView, android.graphics.Matrix matrix) {
        imageView.setImageMatrix(matrix);
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public android.graphics.Matrix get(android.widget.ImageView imageView) {
        this.f4546.set(imageView.getImageMatrix());
        return this.f4546;
    }
}
