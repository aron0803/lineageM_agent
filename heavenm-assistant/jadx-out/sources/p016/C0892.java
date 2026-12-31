package p016;

/* JADX INFO: renamed from: ଡ଼.ϖ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0892 extends p107.AbstractC2215<com.lineagem.botv3.model.C0727> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4340;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0727> f4341 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ଡ଼.ϖ$ᡋ, reason: contains not printable characters */
    public static class C0893 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.widget.TextView f4342;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.widget.TextView f4343;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.widget.TextView f4344;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.widget.TextView f4345;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4346;
    }

    /* JADX INFO: renamed from: ଡ଼.ϖ$Ⲩ, reason: contains not printable characters */
    public class C0894 extends android.view.GestureDetector.SimpleOnGestureListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ int f4348;

        public C0894(int i) {
            this.f4348 = i;
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onDoubleTap(android.view.MotionEvent motionEvent) {
            p016.C0892.this.f4341.remove(this.f4348);
            p016.C0892.this.notifyDataSetChanged();
            return true;
        }
    }

    public C0892(android.content.Context context) {
        this.f4340 = new java.lang.ref.WeakReference<>(context);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static /* synthetic */ boolean m4688(p116.C2464 c2464, android.view.View view, android.view.MotionEvent motionEvent) {
        c2464.m8925(motionEvent);
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static /* synthetic */ int m4689(com.lineagem.botv3.model.C0727 c0727, com.lineagem.botv3.model.C0727 c0728) {
        if (c0727.m3620() > c0728.m3620()) {
            return 1;
        }
        return c0727.m3620() < c0728.m3620() ? -1 : 0;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public java.lang.CharSequence[] getAutofillOptions() {
        return new java.lang.CharSequence[0];
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4341.size();
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    @android.annotation.SuppressLint({"ClickableViewAccessibility"})
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.view.View viewInflate;
        p016.C0892.C0893 c0893;
        android.content.Context context = this.f4340.get();
        if (context == null) {
            return null;
        }
        android.view.LayoutInflater layoutInflaterFrom = android.view.LayoutInflater.from(context);
        if (view == null) {
            c0893 = new p016.C0892.C0893();
            viewInflate = layoutInflaterFrom.inflate(com.lineagem.botv3.R.layout.item_replenish, (android.view.ViewGroup) null);
            c0893.f4344 = (android.widget.TextView) viewInflate.findViewById(com.lineagem.botv3.R.id.tv_action);
            c0893.f4342 = (android.widget.TextView) viewInflate.findViewById(com.lineagem.botv3.R.id.tv_item_name);
            c0893.f4343 = (android.widget.TextView) viewInflate.findViewById(com.lineagem.botv3.R.id.tv_purchase_amount);
            c0893.f4345 = (android.widget.TextView) viewInflate.findViewById(com.lineagem.botv3.R.id.tv_purchase_weight);
            c0893.f4346 = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_check_amount);
            viewInflate.setTag(c0893);
        } else {
            viewInflate = view;
            c0893 = (p016.C0892.C0893) view.getTag();
        }
        java.lang.String[] stringArray = context.getResources().getStringArray(com.lineagem.botv3.R.array.replenish_action_list);
        java.lang.String[] stringArray2 = context.getResources().getStringArray(com.lineagem.botv3.R.array.replenish_purchase_weight_list);
        final com.lineagem.botv3.model.C0727 item = getItem(i);
        if (item == null) {
            return null;
        }
        c0893.f4344.setText(stringArray[item.m3620()]);
        c0893.f4342.setText(item.m3617());
        c0893.f4343.setText(java.lang.String.valueOf(item.m3618()));
        if (!item.m3615()) {
            c0893.f4345.setText(p067.C1497.m6528("Sw==\n", "Zj5U2QrKvvoeFwbStiwWAf0k31gxFsEyXGcLtirVuY0=\n"));
        } else if (item.m3626()) {
            c0893.f4345.setText(stringArray2[item.m3623()]);
        } else {
            c0893.f4345.setText(p067.C1497.m6528("Sg==\n", "Z15jxFZqVLtK0xd0Jopxeo1dvHsbmZEHKPo5rVW4WXc=\n"));
        }
        c0893.f4346.setOnCheckedChangeListener(null);
        if (item.m3615() || item.m3622() || item.m3619()) {
            c0893.f4346.setChecked(item.m3628());
        } else {
            c0893.f4346.setChecked(false);
        }
        if (item.m3615() || item.m3622() || item.m3619()) {
            c0893.f4346.setEnabled(true);
            c0893.f4346.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.ⲏ
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                    item.m3627(z);
                }
            });
        } else {
            c0893.f4346.setEnabled(false);
        }
        final p116.C2464 c2464 = new p116.C2464(context, new p016.C0892.C0894(i));
        viewInflate.setOnTouchListener(new android.view.View.OnTouchListener() { // from class: ଡ଼.ᐂ
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(android.view.View view2, android.view.MotionEvent motionEvent) {
                return p016.C0892.m4688(c2464, view2, motionEvent);
            }
        });
        return viewInflate;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.lineagem.botv3.model.C0727 getItem(int i) {
        if (this.f4341.size() > 0) {
            return this.f4341.get(i);
        }
        return null;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m4693(com.lineagem.botv3.model.C0727 c0727) {
        this.f4341.add(c0727);
        java.util.Collections.sort(this.f4341, new java.util.Comparator() { // from class: ଡ଼.Ṝ
            @Override // java.util.Comparator
            public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                return p016.C0892.m4689((com.lineagem.botv3.model.C0727) obj, (com.lineagem.botv3.model.C0727) obj2);
            }
        });
        notifyDataSetChanged();
    }

    @Override // p107.AbstractC2215
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0727> mo4694() {
        return this.f4341;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m4695() {
        this.f4341.clear();
        notifyDataSetChanged();
    }
}
