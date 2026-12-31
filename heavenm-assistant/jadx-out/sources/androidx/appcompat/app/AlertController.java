package androidx.appcompat.app;

/* JADX INFO: loaded from: classes.dex */
public class AlertController {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f126;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.view.View f127;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public android.os.Message f128;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.lang.CharSequence f129;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public int f131;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f132;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f133;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public int f134;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public java.lang.CharSequence f135;

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public int f136;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.widget.Button f137;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public android.widget.ListAdapter f138;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f139;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p112.DialogC2287 f141;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public int f143;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f144;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public int f145;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.view.Window f146;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.CharSequence f147;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public android.widget.Button f148;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f149;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public android.widget.Button f150;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public android.widget.ImageView f151;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public int f152;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public android.view.View f153;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public java.lang.CharSequence f154;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.widget.ListView f156;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.os.Message f157;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f158;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public android.widget.TextView f159;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f160;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f162;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public android.widget.TextView f163;

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public android.os.Handler f164;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.os.Message f165;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f166;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f167;

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean f168;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public androidx.core.widget.NestedScrollView f169;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.CharSequence f170;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f140 = false;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public int f161 = 0;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public int f155 = -1;

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public int f130 = 0;

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final android.view.View.OnClickListener f142 = new androidx.appcompat.app.AlertController.ViewOnClickListenerC0058();

    public static class RecycleListView extends android.widget.ListView {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f171;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f172;

        public RecycleListView(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8704);
            this.f172 = typedArrayObtainStyledAttributes.getDimensionPixelOffset(p078.C1691.f8706, -1);
            this.f171 = typedArrayObtainStyledAttributes.getDimensionPixelOffset(p078.C1691.f8785, -1);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m181(boolean z, boolean z2) {
            if (z2 && z) {
                return;
            }
            setPadding(getPaddingLeft(), z ? getPaddingTop() : this.f171, getPaddingRight(), z2 ? getPaddingBottom() : this.f172);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$ᡋ, reason: contains not printable characters */
    public static class C0052 {

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public android.view.View f173;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public java.lang.CharSequence f174;

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public int f175;

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public android.graphics.drawable.Drawable f176;

        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public int f179;

        /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
        public android.database.Cursor f180;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public android.content.DialogInterface.OnClickListener f181;

        /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
        public java.lang.String f182;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public java.lang.CharSequence f183;

        /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
        public boolean f184;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public java.lang.CharSequence f185;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public android.content.DialogInterface.OnClickListener f186;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.view.LayoutInflater f187;

        /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
        public android.content.DialogInterface.OnMultiChoiceClickListener f188;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public java.lang.CharSequence[] f189;

        /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
        public android.widget.AdapterView.OnItemSelectedListener f190;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public java.lang.CharSequence f192;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.ListAdapter f193;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.Context f194;

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public android.content.DialogInterface.OnCancelListener f195;

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public int f196;

        /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
        public java.lang.String f197;

        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public boolean f198;

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public android.content.DialogInterface.OnDismissListener f199;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public android.view.View f201;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public android.content.DialogInterface.OnKeyListener f202;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public android.content.DialogInterface.OnClickListener f203;

        /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
        public boolean[] f204;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.graphics.drawable.Drawable f205;

        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public int f206;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public java.lang.CharSequence f207;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public android.content.DialogInterface.OnClickListener f209;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public android.graphics.drawable.Drawable f210;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public android.graphics.drawable.Drawable f211;

        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public int f212;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f191 = 0;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f213 = 0;

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public boolean f208 = false;

        /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
        public int f200 = -1;

        /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
        public boolean f177 = true;

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public boolean f178 = true;

        /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$ᡋ$ᡋ, reason: contains not printable characters */
        public class C0053 extends android.widget.CursorAdapter {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final int f214;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final int f215;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.app.AlertController.RecycleListView f217;

            /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.app.AlertController f218;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C0053(android.content.Context context, android.database.Cursor cursor, boolean z, androidx.appcompat.app.AlertController.RecycleListView recycleListView, androidx.appcompat.app.AlertController alertController) {
                super(context, cursor, z);
                this.f217 = recycleListView;
                this.f218 = alertController;
                android.database.Cursor cursor2 = getCursor();
                this.f214 = cursor2.getColumnIndexOrThrow(androidx.appcompat.app.AlertController.C0052.this.f182);
                this.f215 = cursor2.getColumnIndexOrThrow(androidx.appcompat.app.AlertController.C0052.this.f197);
            }

            @Override // android.widget.CursorAdapter
            public void bindView(android.view.View view, android.content.Context context, android.database.Cursor cursor) {
                ((android.widget.CheckedTextView) view.findViewById(android.R.id.text1)).setText(cursor.getString(this.f214));
                this.f217.setItemChecked(cursor.getPosition(), cursor.getInt(this.f215) == 1);
            }

            @Override // android.widget.CursorAdapter
            public android.view.View newView(android.content.Context context, android.database.Cursor cursor, android.view.ViewGroup viewGroup) {
                return androidx.appcompat.app.AlertController.C0052.this.f187.inflate(this.f218.f152, viewGroup, false);
            }
        }

        /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$ᡋ$ⰼ, reason: contains not printable characters */
        public class C0054 implements android.widget.AdapterView.OnItemClickListener {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.app.AlertController f219;

            public C0054(androidx.appcompat.app.AlertController alertController) {
                this.f219 = alertController;
            }

            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
                androidx.appcompat.app.AlertController.C0052.this.f181.onClick(this.f219.f141, i);
                if (androidx.appcompat.app.AlertController.C0052.this.f184) {
                    return;
                }
                this.f219.f141.dismiss();
            }
        }

        /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$ᡋ$Ⲩ, reason: contains not printable characters */
        public class C0055 extends android.widget.ArrayAdapter<java.lang.CharSequence> {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.app.AlertController.RecycleListView f221;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C0055(android.content.Context context, int i, int i2, java.lang.CharSequence[] charSequenceArr, androidx.appcompat.app.AlertController.RecycleListView recycleListView) {
                super(context, i, i2, charSequenceArr);
                this.f221 = recycleListView;
            }

            @Override // android.widget.ArrayAdapter, android.widget.Adapter
            public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
                android.view.View view2 = super.getView(i, view, viewGroup);
                boolean[] zArr = androidx.appcompat.app.AlertController.C0052.this.f204;
                if (zArr != null && zArr[i]) {
                    this.f221.setItemChecked(i, true);
                }
                return view2;
            }
        }

        /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$ᡋ$㷘, reason: contains not printable characters */
        public class C0056 implements android.widget.AdapterView.OnItemClickListener {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.app.AlertController.RecycleListView f223;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.app.AlertController f224;

            public C0056(androidx.appcompat.app.AlertController.RecycleListView recycleListView, androidx.appcompat.app.AlertController alertController) {
                this.f223 = recycleListView;
                this.f224 = alertController;
            }

            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
                boolean[] zArr = androidx.appcompat.app.AlertController.C0052.this.f204;
                if (zArr != null) {
                    zArr[i] = this.f223.isItemChecked(i);
                }
                androidx.appcompat.app.AlertController.C0052.this.f188.onClick(this.f224.f141, i, this.f223.isItemChecked(i));
            }
        }

        public C0052(android.content.Context context) {
            this.f194 = context;
            this.f187 = (android.view.LayoutInflater) context.getSystemService("layout_inflater");
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m182(androidx.appcompat.app.AlertController alertController) {
            androidx.appcompat.app.AlertController.C0052 c0052;
            androidx.appcompat.app.AlertController alertController2;
            android.widget.ListAdapter c0059;
            androidx.appcompat.app.AlertController.RecycleListView recycleListView = (androidx.appcompat.app.AlertController.RecycleListView) this.f187.inflate(alertController.f136, (android.view.ViewGroup) null);
            if (!this.f198) {
                c0052 = this;
                alertController2 = alertController;
                int i = c0052.f184 ? alertController2.f145 : alertController2.f131;
                if (c0052.f180 != null) {
                    c0059 = new android.widget.SimpleCursorAdapter(c0052.f194, i, c0052.f180, new java.lang.String[]{c0052.f182}, new int[]{android.R.id.text1});
                } else {
                    c0059 = c0052.f193;
                    if (c0059 == null) {
                        c0059 = new androidx.appcompat.app.AlertController.C0059(c0052.f194, i, android.R.id.text1, c0052.f189);
                    }
                }
            } else if (this.f180 == null) {
                c0052 = this;
                c0059 = c0052.new C0055(this.f194, alertController.f152, android.R.id.text1, this.f189, recycleListView);
                recycleListView = recycleListView;
                alertController2 = alertController;
            } else {
                c0052 = this;
                alertController2 = alertController;
                c0059 = c0052.new C0053(c0052.f194, c0052.f180, false, recycleListView, alertController2);
            }
            alertController2.f138 = c0059;
            alertController2.f155 = c0052.f200;
            if (c0052.f181 != null) {
                recycleListView.setOnItemClickListener(new androidx.appcompat.app.AlertController.C0052.C0054(alertController2));
            } else if (c0052.f188 != null) {
                recycleListView.setOnItemClickListener(new androidx.appcompat.app.AlertController.C0052.C0056(recycleListView, alertController2));
            }
            android.widget.AdapterView.OnItemSelectedListener onItemSelectedListener = c0052.f190;
            if (onItemSelectedListener != null) {
                recycleListView.setOnItemSelectedListener(onItemSelectedListener);
            }
            if (c0052.f184) {
                recycleListView.setChoiceMode(1);
            } else if (c0052.f198) {
                recycleListView.setChoiceMode(2);
            }
            alertController2.f156 = recycleListView;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m183(androidx.appcompat.app.AlertController alertController) {
            androidx.appcompat.app.AlertController alertController2;
            android.view.View view = this.f201;
            if (view != null) {
                alertController.m174(view);
            } else {
                java.lang.CharSequence charSequence = this.f192;
                if (charSequence != null) {
                    alertController.m159(charSequence);
                }
                android.graphics.drawable.Drawable drawable = this.f205;
                if (drawable != null) {
                    alertController.m179(drawable);
                }
                int i = this.f191;
                if (i != 0) {
                    alertController.m176(i);
                }
                int i2 = this.f213;
                if (i2 != 0) {
                    alertController.m176(alertController.m167(i2));
                }
            }
            java.lang.CharSequence charSequence2 = this.f174;
            if (charSequence2 != null) {
                alertController.m164(charSequence2);
            }
            java.lang.CharSequence charSequence3 = this.f185;
            if (charSequence3 == null && this.f210 == null) {
                alertController2 = alertController;
            } else {
                alertController.m178(-1, charSequence3, this.f203, null, this.f210);
                alertController2 = alertController;
            }
            java.lang.CharSequence charSequence4 = this.f207;
            if (charSequence4 != null || this.f211 != null) {
                alertController2.m178(-2, charSequence4, this.f186, null, this.f211);
            }
            java.lang.CharSequence charSequence5 = this.f183;
            if (charSequence5 != null || this.f176 != null) {
                alertController2.m178(-3, charSequence5, this.f209, null, this.f176);
            }
            if (this.f189 != null || this.f180 != null || this.f193 != null) {
                m182(alertController2);
            }
            android.view.View view2 = this.f173;
            if (view2 != null) {
                if (this.f208) {
                    alertController2.m170(view2, this.f212, this.f206, this.f179, this.f196);
                    return;
                } else {
                    alertController2.m160(view2);
                    return;
                }
            }
            int i3 = this.f175;
            if (i3 != 0) {
                alertController2.m177(i3);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$ⰼ, reason: contains not printable characters */
    public static final class HandlerC0057 extends android.os.Handler {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.ref.WeakReference<android.content.DialogInterface> f226;

        public HandlerC0057(android.content.DialogInterface dialogInterface) {
            this.f226 = new java.lang.ref.WeakReference<>(dialogInterface);
        }

        @Override // android.os.Handler
        public void handleMessage(android.os.Message message) {
            int i = message.what;
            if (i == -3 || i == -2 || i == -1) {
                ((android.content.DialogInterface.OnClickListener) message.obj).onClick(this.f226.get(), message.what);
            } else {
                if (i != 1) {
                    return;
                }
                ((android.content.DialogInterface) message.obj).dismiss();
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$Ⲩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0058 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0058() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            android.os.Message messageObtain;
            android.os.Message message;
            android.os.Message message2;
            android.os.Message message3;
            androidx.appcompat.app.AlertController alertController = androidx.appcompat.app.AlertController.this;
            if (view == alertController.f137 && (message3 = alertController.f165) != null) {
                messageObtain = android.os.Message.obtain(message3);
            } else if (view != alertController.f150 || (message2 = alertController.f157) == null) {
                messageObtain = (view != alertController.f148 || (message = alertController.f128) == null) ? null : android.os.Message.obtain(message);
            } else {
                messageObtain = android.os.Message.obtain(message2);
            }
            if (messageObtain != null) {
                messageObtain.sendToTarget();
            }
            androidx.appcompat.app.AlertController alertController2 = androidx.appcompat.app.AlertController.this;
            alertController2.f164.obtainMessage(1, alertController2.f141).sendToTarget();
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.AlertController$㷘, reason: contains not printable characters */
    public static class C0059 extends android.widget.ArrayAdapter<java.lang.CharSequence> {
        public C0059(android.content.Context context, int i, int i2, java.lang.CharSequence[] charSequenceArr) {
            super(context, i, i2, charSequenceArr);
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.BaseAdapter, android.widget.Adapter
        public boolean hasStableIds() {
            return true;
        }
    }

    public AlertController(android.content.Context context, p112.DialogC2287 dialogC2287, android.view.Window window) {
        this.f149 = context;
        this.f141 = dialogC2287;
        this.f146 = window;
        this.f164 = new androidx.appcompat.app.AlertController.HandlerC0057(dialogC2287);
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, p078.C1691.f8773, p078.C1688.f8522, 0);
        this.f143 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8737, 0);
        this.f134 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8759, 0);
        this.f136 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8630, 0);
        this.f152 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8641, 0);
        this.f145 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8695, 0);
        this.f131 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8672, 0);
        this.f168 = typedArrayObtainStyledAttributes.getBoolean(p078.C1691.f8735, true);
        this.f160 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p078.C1691.f8653, 0);
        typedArrayObtainStyledAttributes.recycle();
        dialogC2287.m8340(1);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static boolean m156(android.content.Context context) {
        android.util.TypedValue typedValue = new android.util.TypedValue();
        context.getTheme().resolveAttribute(p078.C1688.f8547, typedValue, true);
        return typedValue.data != 0;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m157(android.view.View view) {
        if (view.onCheckIsTextEditor()) {
            return true;
        }
        if (!(view instanceof android.view.ViewGroup)) {
            return false;
        }
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        while (childCount > 0) {
            childCount--;
            if (m157(viewGroup.getChildAt(childCount))) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.view.ViewGroup m158(android.view.View view, android.view.View view2) {
        if (view == null) {
            if (view2 instanceof android.view.ViewStub) {
                view2 = ((android.view.ViewStub) view2).inflate();
            }
            return (android.view.ViewGroup) view2;
        }
        if (view2 != null) {
            android.view.ViewParent parent = view2.getParent();
            if (parent instanceof android.view.ViewGroup) {
                ((android.view.ViewGroup) parent).removeView(view2);
            }
        }
        if (view instanceof android.view.ViewStub) {
            view = ((android.view.ViewStub) view).inflate();
        }
        return (android.view.ViewGroup) view;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m159(java.lang.CharSequence charSequence) {
        this.f170 = charSequence;
        android.widget.TextView textView = this.f163;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m160(android.view.View view) {
        this.f127 = view;
        this.f139 = 0;
        this.f140 = false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m161() {
        android.view.View viewFindViewById;
        android.widget.ListAdapter listAdapter;
        android.view.View viewFindViewById2;
        android.view.View viewFindViewById3 = this.f146.findViewById(p078.C1687.f8494);
        int i = p078.C1687.f8507;
        android.view.View viewFindViewById4 = viewFindViewById3.findViewById(i);
        int i2 = p078.C1687.f8506;
        android.view.View viewFindViewById5 = viewFindViewById3.findViewById(i2);
        int i3 = p078.C1687.f8498;
        android.view.View viewFindViewById6 = viewFindViewById3.findViewById(i3);
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) viewFindViewById3.findViewById(p078.C1687.f8478);
        m166(viewGroup);
        android.view.View viewFindViewById7 = viewGroup.findViewById(i);
        android.view.View viewFindViewById8 = viewGroup.findViewById(i2);
        android.view.View viewFindViewById9 = viewGroup.findViewById(i3);
        android.view.ViewGroup viewGroupM158 = m158(viewFindViewById7, viewFindViewById4);
        android.view.ViewGroup viewGroupM159 = m158(viewFindViewById8, viewFindViewById5);
        android.view.ViewGroup viewGroupM1510 = m158(viewFindViewById9, viewFindViewById6);
        m173(viewGroupM159);
        m171(viewGroupM1510);
        m169(viewGroupM158);
        boolean z = viewGroup.getVisibility() != 8;
        boolean z2 = (viewGroupM158 == null || viewGroupM158.getVisibility() == 8) ? 0 : 1;
        boolean z3 = (viewGroupM1510 == null || viewGroupM1510.getVisibility() == 8) ? false : true;
        if (!z3 && viewGroupM159 != null && (viewFindViewById2 = viewGroupM159.findViewById(p078.C1687.f8475)) != null) {
            viewFindViewById2.setVisibility(0);
        }
        if (z2 != 0) {
            androidx.core.widget.NestedScrollView nestedScrollView = this.f169;
            if (nestedScrollView != null) {
                nestedScrollView.setClipToPadding(true);
            }
            android.view.View viewFindViewById10 = (this.f147 == null && this.f156 == null) ? null : viewGroupM158.findViewById(p078.C1687.f8485);
            if (viewFindViewById10 != null) {
                viewFindViewById10.setVisibility(0);
            }
        } else if (viewGroupM159 != null && (viewFindViewById = viewGroupM159.findViewById(p078.C1687.f8477)) != null) {
            viewFindViewById.setVisibility(0);
        }
        android.widget.ListView listView = this.f156;
        if (listView instanceof androidx.appcompat.app.AlertController.RecycleListView) {
            ((androidx.appcompat.app.AlertController.RecycleListView) listView).m181(z2, z3);
        }
        if (!z) {
            android.view.View view = this.f156;
            if (view == null) {
                view = this.f169;
            }
            if (view != null) {
                m162(viewGroupM159, view, z2 | (z3 ? 2 : 0), 3);
            }
        }
        android.widget.ListView listView2 = this.f156;
        if (listView2 == null || (listAdapter = this.f138) == null) {
            return;
        }
        listView2.setAdapter(listAdapter);
        int i4 = this.f155;
        if (i4 > -1) {
            listView2.setItemChecked(i4, true);
            listView2.setSelection(i4);
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final void m162(android.view.ViewGroup viewGroup, android.view.View view, int i, int i2) {
        android.view.View viewFindViewById = this.f146.findViewById(p078.C1687.f8484);
        android.view.View viewFindViewById2 = this.f146.findViewById(p078.C1687.f8497);
        p116.C2415.m8674(view, i, i2);
        if (viewFindViewById != null) {
            viewGroup.removeView(viewFindViewById);
        }
        if (viewFindViewById2 != null) {
            viewGroup.removeView(viewFindViewById2);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int m163() {
        int i = this.f134;
        if (i == 0) {
            return this.f143;
        }
        return this.f130 == 1 ? i : this.f143;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m164(java.lang.CharSequence charSequence) {
        this.f147 = charSequence;
        android.widget.TextView textView = this.f159;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m165(android.widget.Button button) {
        android.widget.LinearLayout.LayoutParams layoutParams = (android.widget.LinearLayout.LayoutParams) button.getLayoutParams();
        layoutParams.gravity = 1;
        layoutParams.weight = 0.5f;
        button.setLayoutParams(layoutParams);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m166(android.view.ViewGroup viewGroup) {
        android.view.View viewInflate = this.f127;
        if (viewInflate == null) {
            viewInflate = this.f139 != 0 ? android.view.LayoutInflater.from(this.f149).inflate(this.f139, viewGroup, false) : null;
        }
        boolean z = viewInflate != null;
        if (!z || !m157(viewInflate)) {
            this.f146.setFlags(131072, 131072);
        }
        if (!z) {
            viewGroup.setVisibility(8);
            return;
        }
        android.widget.FrameLayout frameLayout = (android.widget.FrameLayout) this.f146.findViewById(p078.C1687.f8481);
        frameLayout.addView(viewInflate, new android.view.ViewGroup.LayoutParams(-1, -1));
        if (this.f140) {
            frameLayout.setPadding(this.f166, this.f158, this.f162, this.f167);
        }
        if (this.f156 != null) {
            ((android.widget.LinearLayout.LayoutParams) ((androidx.appcompat.widget.C0143.C0144) viewGroup.getLayoutParams())).weight = 0.0f;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m167(int i) {
        android.util.TypedValue typedValue = new android.util.TypedValue();
        this.f149.getTheme().resolveAttribute(i, typedValue, true);
        return typedValue.resourceId;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m168(int i, android.view.KeyEvent keyEvent) {
        androidx.core.widget.NestedScrollView nestedScrollView = this.f169;
        return nestedScrollView != null && nestedScrollView.m822(keyEvent);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m169(android.view.ViewGroup viewGroup) {
        if (this.f153 != null) {
            viewGroup.addView(this.f153, 0, new android.view.ViewGroup.LayoutParams(-1, -2));
            this.f146.findViewById(p078.C1687.f8472).setVisibility(8);
            return;
        }
        this.f151 = (android.widget.ImageView) this.f146.findViewById(android.R.id.icon);
        if (android.text.TextUtils.isEmpty(this.f170) || !this.f168) {
            this.f146.findViewById(p078.C1687.f8472).setVisibility(8);
            this.f151.setVisibility(8);
            viewGroup.setVisibility(8);
            return;
        }
        android.widget.TextView textView = (android.widget.TextView) this.f146.findViewById(p078.C1687.f8505);
        this.f163 = textView;
        textView.setText(this.f170);
        int i = this.f161;
        if (i != 0) {
            this.f151.setImageResource(i);
            return;
        }
        android.graphics.drawable.Drawable drawable = this.f133;
        if (drawable != null) {
            this.f151.setImageDrawable(drawable);
        } else {
            this.f163.setPadding(this.f151.getPaddingLeft(), this.f151.getPaddingTop(), this.f151.getPaddingRight(), this.f151.getPaddingBottom());
            this.f151.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m170(android.view.View view, int i, int i2, int i3, int i4) {
        this.f127 = view;
        this.f139 = 0;
        this.f140 = true;
        this.f166 = i;
        this.f158 = i2;
        this.f162 = i3;
        this.f167 = i4;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m171(android.view.ViewGroup viewGroup) {
        int i;
        android.widget.Button button = (android.widget.Button) viewGroup.findViewById(android.R.id.button1);
        this.f137 = button;
        button.setOnClickListener(this.f142);
        if (android.text.TextUtils.isEmpty(this.f129) && this.f132 == null) {
            this.f137.setVisibility(8);
            i = 0;
        } else {
            this.f137.setText(this.f129);
            android.graphics.drawable.Drawable drawable = this.f132;
            if (drawable != null) {
                int i2 = this.f160;
                drawable.setBounds(0, 0, i2, i2);
                this.f137.setCompoundDrawables(this.f132, null, null, null);
            }
            this.f137.setVisibility(0);
            i = 1;
        }
        android.widget.Button button2 = (android.widget.Button) viewGroup.findViewById(android.R.id.button2);
        this.f150 = button2;
        button2.setOnClickListener(this.f142);
        if (android.text.TextUtils.isEmpty(this.f154) && this.f144 == null) {
            this.f150.setVisibility(8);
        } else {
            this.f150.setText(this.f154);
            android.graphics.drawable.Drawable drawable2 = this.f144;
            if (drawable2 != null) {
                int i3 = this.f160;
                drawable2.setBounds(0, 0, i3, i3);
                this.f150.setCompoundDrawables(this.f144, null, null, null);
            }
            this.f150.setVisibility(0);
            i |= 2;
        }
        android.widget.Button button3 = (android.widget.Button) viewGroup.findViewById(android.R.id.button3);
        this.f148 = button3;
        button3.setOnClickListener(this.f142);
        if (android.text.TextUtils.isEmpty(this.f135) && this.f126 == null) {
            this.f148.setVisibility(8);
        } else {
            this.f148.setText(this.f135);
            android.graphics.drawable.Drawable drawable3 = this.f126;
            if (drawable3 != null) {
                int i4 = this.f160;
                drawable3.setBounds(0, 0, i4, i4);
                this.f148.setCompoundDrawables(this.f126, null, null, null);
            }
            this.f148.setVisibility(0);
            i |= 4;
        }
        if (m156(this.f149)) {
            if (i == 1) {
                m165(this.f137);
            } else if (i == 2) {
                m165(this.f150);
            } else if (i == 4) {
                m165(this.f148);
            }
        }
        if (i != 0) {
            return;
        }
        viewGroup.setVisibility(8);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m172(int i, android.view.KeyEvent keyEvent) {
        androidx.core.widget.NestedScrollView nestedScrollView = this.f169;
        return nestedScrollView != null && nestedScrollView.m822(keyEvent);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final void m173(android.view.ViewGroup viewGroup) {
        androidx.core.widget.NestedScrollView nestedScrollView = (androidx.core.widget.NestedScrollView) this.f146.findViewById(p078.C1687.f8488);
        this.f169 = nestedScrollView;
        nestedScrollView.setFocusable(false);
        this.f169.setNestedScrollingEnabled(false);
        android.widget.TextView textView = (android.widget.TextView) viewGroup.findViewById(android.R.id.message);
        this.f159 = textView;
        if (textView == null) {
            return;
        }
        java.lang.CharSequence charSequence = this.f147;
        if (charSequence != null) {
            textView.setText(charSequence);
            return;
        }
        textView.setVisibility(8);
        this.f169.removeView(this.f159);
        if (this.f156 == null) {
            viewGroup.setVisibility(8);
            return;
        }
        android.view.ViewGroup viewGroup2 = (android.view.ViewGroup) this.f169.getParent();
        int iIndexOfChild = viewGroup2.indexOfChild(this.f169);
        viewGroup2.removeViewAt(iIndexOfChild);
        viewGroup2.addView(this.f156, iIndexOfChild, new android.view.ViewGroup.LayoutParams(-1, -1));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m174(android.view.View view) {
        this.f153 = view;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.widget.ListView m175() {
        return this.f156;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m176(int i) {
        this.f133 = null;
        this.f161 = i;
        android.widget.ImageView imageView = this.f151;
        if (imageView != null) {
            if (i == 0) {
                imageView.setVisibility(8);
            } else {
                imageView.setVisibility(0);
                this.f151.setImageResource(this.f161);
            }
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m177(int i) {
        this.f127 = null;
        this.f139 = i;
        this.f140 = false;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m178(int i, java.lang.CharSequence charSequence, android.content.DialogInterface.OnClickListener onClickListener, android.os.Message message, android.graphics.drawable.Drawable drawable) {
        if (message == null && onClickListener != null) {
            message = this.f164.obtainMessage(i, onClickListener);
        }
        if (i == -3) {
            this.f135 = charSequence;
            this.f128 = message;
            this.f126 = drawable;
        } else if (i == -2) {
            this.f154 = charSequence;
            this.f157 = message;
            this.f144 = drawable;
        } else {
            if (i != -1) {
                throw new java.lang.IllegalArgumentException("Button does not exist");
            }
            this.f129 = charSequence;
            this.f165 = message;
            this.f132 = drawable;
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m179(android.graphics.drawable.Drawable drawable) {
        this.f133 = drawable;
        this.f161 = 0;
        android.widget.ImageView imageView = this.f151;
        if (imageView != null) {
            if (drawable == null) {
                imageView.setVisibility(8);
            } else {
                imageView.setVisibility(0);
                this.f151.setImageDrawable(drawable);
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m180() {
        this.f141.setContentView(m163());
        m161();
    }
}
