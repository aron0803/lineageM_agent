package p116;

/* JADX INFO: renamed from: 㳪.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2464 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p116.C2464.InterfaceC2466 f11015;

    /* JADX INFO: renamed from: 㳪.わ$ᡋ, reason: contains not printable characters */
    public static class C2465 implements p116.C2464.InterfaceC2466 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.GestureDetector f11016;

        public C2465(android.content.Context context, android.view.GestureDetector.OnGestureListener onGestureListener, android.os.Handler handler) {
            this.f11016 = new android.view.GestureDetector(context, onGestureListener, handler);
        }

        @Override // p116.C2464.InterfaceC2466
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean mo8926(android.view.MotionEvent motionEvent) {
            return this.f11016.onTouchEvent(motionEvent);
        }
    }

    /* JADX INFO: renamed from: 㳪.わ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2466 {
        /* JADX INFO: renamed from: Ⲩ */
        boolean mo8926(android.view.MotionEvent motionEvent);
    }

    public C2464(android.content.Context context, android.view.GestureDetector.OnGestureListener onGestureListener) {
        this(context, onGestureListener, null);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m8925(android.view.MotionEvent motionEvent) {
        return this.f11015.mo8926(motionEvent);
    }

    public C2464(android.content.Context context, android.view.GestureDetector.OnGestureListener onGestureListener, android.os.Handler handler) {
        this.f11015 = new p116.C2464.C2465(context, onGestureListener, handler);
    }
}
