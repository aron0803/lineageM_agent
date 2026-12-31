package p060;

/* JADX INFO: renamed from: ᯤ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1414 extends android.widget.BaseAdapter implements android.widget.Filterable, p060.C1411.InterfaceC1412 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.database.DataSetObserver f6468;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p060.C1411 f6469;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f6470;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f6471;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f6472;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p060.AbstractC1414.C1416 f6473;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.database.Cursor f6474;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.content.Context f6475;

    /* JADX INFO: renamed from: ᯤ.Ⲩ$ᡋ, reason: contains not printable characters */
    public class C1415 extends android.database.DataSetObserver {
        public C1415() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            p060.AbstractC1414 abstractC1414 = p060.AbstractC1414.this;
            abstractC1414.f6470 = true;
            abstractC1414.notifyDataSetChanged();
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            p060.AbstractC1414 abstractC1414 = p060.AbstractC1414.this;
            abstractC1414.f6470 = false;
            abstractC1414.notifyDataSetInvalidated();
        }
    }

    /* JADX INFO: renamed from: ᯤ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1416 extends android.database.ContentObserver {
        public C1416() {
            super(new android.os.Handler());
        }

        @Override // android.database.ContentObserver
        public boolean deliverSelfNotifications() {
            return true;
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean z) {
            p060.AbstractC1414.this.m6281();
        }
    }

    public AbstractC1414(android.content.Context context, android.database.Cursor cursor, boolean z) {
        m6284(context, cursor, z ? 1 : 2);
    }

    @Override // p060.C1411.InterfaceC1412
    public abstract java.lang.CharSequence convertToString(android.database.Cursor cursor);

    @Override // android.widget.Adapter
    public int getCount() {
        android.database.Cursor cursor;
        if (!this.f6470 || (cursor = this.f6474) == null) {
            return 0;
        }
        return cursor.getCount();
    }

    @Override // android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public android.view.View getDropDownView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        if (!this.f6470) {
            return null;
        }
        this.f6474.moveToPosition(i);
        if (view == null) {
            view = mo6279(this.f6475, this.f6474, viewGroup);
        }
        mo6283(view, this.f6475, this.f6474);
        return view;
    }

    @Override // android.widget.Filterable
    public android.widget.Filter getFilter() {
        if (this.f6469 == null) {
            this.f6469 = new p060.C1411(this);
        }
        return this.f6469;
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        android.database.Cursor cursor;
        if (!this.f6470 || (cursor = this.f6474) == null) {
            return null;
        }
        cursor.moveToPosition(i);
        return this.f6474;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        android.database.Cursor cursor;
        if (this.f6470 && (cursor = this.f6474) != null && cursor.moveToPosition(i)) {
            return this.f6474.getLong(this.f6472);
        }
        return 0L;
    }

    @Override // android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        if (!this.f6470) {
            throw new java.lang.IllegalStateException("this should only be called when the cursor is valid");
        }
        if (this.f6474.moveToPosition(i)) {
            if (view == null) {
                view = mo6280(this.f6475, this.f6474, viewGroup);
            }
            mo6283(view, this.f6475, this.f6474);
            return view;
        }
        throw new java.lang.IllegalStateException("couldn't move cursor to position " + i);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m6281() {
        android.database.Cursor cursor;
        if (!this.f6471 || (cursor = this.f6474) == null || cursor.isClosed()) {
            return;
        }
        this.f6470 = this.f6474.requery();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.database.Cursor m6282(android.database.Cursor cursor) {
        android.database.Cursor cursor2 = this.f6474;
        if (cursor == cursor2) {
            return null;
        }
        if (cursor2 != null) {
            p060.AbstractC1414.C1416 c1416 = this.f6473;
            if (c1416 != null) {
                cursor2.unregisterContentObserver(c1416);
            }
            android.database.DataSetObserver dataSetObserver = this.f6468;
            if (dataSetObserver != null) {
                cursor2.unregisterDataSetObserver(dataSetObserver);
            }
        }
        this.f6474 = cursor;
        if (cursor == null) {
            this.f6472 = -1;
            this.f6470 = false;
            notifyDataSetInvalidated();
            return cursor2;
        }
        p060.AbstractC1414.C1416 c1417 = this.f6473;
        if (c1417 != null) {
            cursor.registerContentObserver(c1417);
        }
        android.database.DataSetObserver dataSetObserver2 = this.f6468;
        if (dataSetObserver2 != null) {
            cursor.registerDataSetObserver(dataSetObserver2);
        }
        this.f6472 = cursor.getColumnIndexOrThrow("_id");
        this.f6470 = true;
        notifyDataSetChanged();
        return cursor2;
    }

    @Override // p060.C1411.InterfaceC1412
    /* JADX INFO: renamed from: ᡋ */
    public android.database.Cursor mo6276() {
        return this.f6474;
    }

    /* JADX INFO: renamed from: ⱍ */
    public abstract android.view.View mo6279(android.content.Context context, android.database.Cursor cursor, android.view.ViewGroup viewGroup);

    @Override // p060.C1411.InterfaceC1412
    /* JADX INFO: renamed from: Ⲩ */
    public void mo6278(android.database.Cursor cursor) {
        android.database.Cursor cursorM6282 = m6282(cursor);
        if (cursorM6282 != null) {
            cursorM6282.close();
        }
    }

    /* JADX INFO: renamed from: 㫗 */
    public abstract android.view.View mo6280(android.content.Context context, android.database.Cursor cursor, android.view.ViewGroup viewGroup);

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public abstract void mo6283(android.view.View view, android.content.Context context, android.database.Cursor cursor);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m6284(android.content.Context context, android.database.Cursor cursor, int i) {
        if ((i & 1) == 1) {
            i |= 2;
            this.f6471 = true;
        } else {
            this.f6471 = false;
        }
        boolean z = cursor != null;
        this.f6474 = cursor;
        this.f6470 = z;
        this.f6475 = context;
        this.f6472 = z ? cursor.getColumnIndexOrThrow("_id") : -1;
        if ((i & 2) == 2) {
            this.f6473 = new p060.AbstractC1414.C1416();
            this.f6468 = new p060.AbstractC1414.C1415();
        } else {
            this.f6473 = null;
            this.f6468 = null;
        }
        if (z) {
            p060.AbstractC1414.C1416 c1416 = this.f6473;
            if (c1416 != null) {
                cursor.registerContentObserver(c1416);
            }
            android.database.DataSetObserver dataSetObserver = this.f6468;
            if (dataSetObserver != null) {
                cursor.registerDataSetObserver(dataSetObserver);
            }
        }
    }
}
