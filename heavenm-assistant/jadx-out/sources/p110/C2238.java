package p110;

/* JADX INFO: renamed from: 㨒.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2238 extends p110.AbstractViewOnTouchListenerC2235 {

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final android.widget.ListView f10478;

    public C2238(android.widget.ListView listView) {
        super(listView);
        this.f10478 = listView;
    }

    @Override // p110.AbstractViewOnTouchListenerC2235
    /* JADX INFO: renamed from: ᡋ */
    public boolean mo7999(int i) {
        android.widget.ListView listView = this.f10478;
        int count = listView.getCount();
        if (count == 0) {
            return false;
        }
        int childCount = listView.getChildCount();
        int firstVisiblePosition = listView.getFirstVisiblePosition();
        int i2 = firstVisiblePosition + childCount;
        if (i > 0) {
            if (i2 >= count && listView.getChildAt(childCount - 1).getBottom() <= listView.getHeight()) {
                return false;
            }
        } else {
            if (i >= 0) {
                return false;
            }
            if (firstVisiblePosition <= 0 && listView.getChildAt(0).getTop() >= 0) {
                return false;
            }
        }
        return true;
    }

    @Override // p110.AbstractViewOnTouchListenerC2235
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo8002(int i) {
        return false;
    }

    @Override // p110.AbstractViewOnTouchListenerC2235
    /* JADX INFO: renamed from: 䅮 */
    public void mo8011(int i, int i2) {
        p110.C2224.m7968(this.f10478, i2);
    }
}
