package p081;

/* JADX INFO: renamed from: Ⲵ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractServiceC1721 extends android.app.Service implements android.view.View.OnClickListener {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.widget.TextView f8934;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.view.WindowManager f8937;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.view.WindowManager.LayoutParams f8939;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p107.C2214 f8940;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.ViewGroup f8942;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.widget.ImageView f8943;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.widget.TextView f8946;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.view.View f8948;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.ViewGroup f8949;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.View f8950;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public androidx.viewpager.widget.ViewPager f8952;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.WindowManager.LayoutParams f8953;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.ImageView f8954;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.List<android.view.View> f8938 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.os.Handler f8935 = new android.os.Handler();

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public long f8951 = 0;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public long f8936 = 0;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean f8944 = false;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f8945 = false;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f8947 = false;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f8941 = false;

    /* JADX INFO: renamed from: Ⲵ.Խ$ᡋ, reason: contains not printable characters */
    public static /* synthetic */ class C1722 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f8955;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f8956;

        static {
            int[] iArr = new int[p081.EnumC1724.values().length];
            f8955 = iArr;
            try {
                iArr[p081.EnumC1724.TOP_RIGHT.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f8955[p081.EnumC1724.BOTTOM.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[p081.EnumC1731.values().length];
            f8956 = iArr2;
            try {
                iArr2[p081.EnumC1731.Default.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                f8956[p081.EnumC1731.Window.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
            try {
                f8956[p081.EnumC1731.iOS.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused5) {
            }
        }
    }

    /* JADX INFO: renamed from: Ⲵ.Խ$Ⲩ, reason: contains not printable characters */
    public class C1723 extends androidx.viewpager.widget.ViewPager.C0528 {
        public C1723() {
        }

        @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
        /* JADX INFO: renamed from: ⰼ */
        public void mo2533(int i) {
            if (i <= 0) {
                android.widget.TextView textView = p081.AbstractServiceC1721.this.f8946;
                if (textView != null) {
                    textView.setText(com.gamebot.sdk.C0542.f2339);
                }
                android.view.View view = p081.AbstractServiceC1721.this.f8950;
                if (view != null) {
                    view.setVisibility(8);
                }
                android.widget.TextView textView2 = p081.AbstractServiceC1721.this.f8934;
                if (textView2 != null) {
                    textView2.setVisibility(0);
                    return;
                }
                return;
            }
            p081.AbstractServiceC1721.this.f8952.m2492(i, false);
            p081.AbstractServiceC1721 abstractServiceC1721 = p081.AbstractServiceC1721.this;
            android.widget.TextView textView3 = abstractServiceC1721.f8946;
            if (textView3 != null) {
                textView3.setText(abstractServiceC1721.f8940.mo6499(i));
            }
            android.view.View view2 = p081.AbstractServiceC1721.this.f8950;
            if (view2 != null) {
                view2.setVisibility(0);
            }
            android.widget.TextView textView4 = p081.AbstractServiceC1721.this.f8934;
            if (textView4 != null) {
                textView4.setVisibility(8);
            }
        }
    }

    @Override // android.app.Service
    public android.os.IBinder onBind(android.content.Intent intent) {
        return null;
    }

    public void onClick(android.view.View view) {
        if (view.getId() != 16908314) {
            return;
        }
        this.f8952.m2492(0, false);
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        int i = p081.AbstractServiceC1721.C1722.f8956[m7045().ordinal()];
        if (i == 1 || i == 2) {
            setTheme(com.gamebot.sdk.C0536.f2200);
        } else if (i == 3) {
            setTheme(com.gamebot.sdk.C0536.f2201);
        }
        mo4250();
        m7051();
        p086.C1745.m7114(android.provider.Settings.Secure.getString(getContentResolver(), "default_input_method"));
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        this.f8937.removeView(this.f8942);
        this.f8937.removeView(this.f8949);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public android.widget.ImageView m7036(int i) {
        android.widget.ImageView imageView = new android.widget.ImageView(this);
        imageView.setBackground(getResources().getDrawable(i));
        this.f8942.addView(imageView);
        android.widget.LinearLayout.LayoutParams layoutParams = (android.widget.LinearLayout.LayoutParams) imageView.getLayoutParams();
        layoutParams.setMargins(0, ((int) getResources().getDisplayMetrics().density) * 8, 0, 0);
        layoutParams.width = this.f8943.getLayoutParams().width;
        layoutParams.height = this.f8943.getLayoutParams().height;
        layoutParams.gravity = 5;
        imageView.setVisibility(8);
        this.f8938.add(imageView);
        return imageView;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m7037() {
        while (true) {
            int iM7107 = p086.C1743.m7107(p086.C1743.m7108());
            if (iM7107 <= 0) {
                return;
            }
            p005.AbstractC0836.m4363("kill " + iM7107).mo4369();
        }
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public void m7038(boolean z) {
        this.f8947 = z;
    }

    /* JADX INFO: renamed from: ܟ */
    public int mo4145() {
        return 160;
    }

    /* JADX INFO: renamed from: ࠇ */
    public abstract void mo4147();

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public java.lang.String m7039() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (android.content.pm.PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return "";
        }
    }

    /* JADX INFO: renamed from: མ */
    public abstract void mo4159();

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m7040() {
        if (this.f8945) {
            this.f8942.findViewById(com.gamebot.sdk.C0544.f2345).setVisibility(8);
            this.f8945 = false;
            this.f8951 = java.lang.System.currentTimeMillis();
        }
    }

    /* JADX INFO: renamed from: ሧ */
    public abstract int mo4165();

    /* JADX INFO: renamed from: ᑯ */
    public void mo4169() {
        m7056(this.f8949);
        this.f8949.setVisibility(8);
    }

    /* JADX INFO: renamed from: ᓕ */
    public abstract int mo4171();

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final /* synthetic */ void m7041(android.view.View view) {
        if (this.f8947) {
            m7050();
        } else {
            mo4259();
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public android.view.ViewGroup m7042() {
        return this.f8942;
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final /* synthetic */ void m7043(android.view.View view) {
        this.f8949.setVisibility(0);
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final /* synthetic */ void m7044() {
        if (java.lang.System.currentTimeMillis() - this.f8951 >= 3000) {
            m7040();
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public p081.EnumC1731 m7045() {
        return p081.EnumC1731.Default;
    }

    /* JADX INFO: renamed from: ᯤ */
    public abstract int mo4186();

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public void m7046(final java.lang.String str, final java.lang.String str2) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: Ⲵ.㫗
            @Override // java.lang.Runnable
            public final void run() {
                this.f8966.m7055(str, str2);
            }
        });
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final /* synthetic */ void m7047(android.view.View view) {
        mo4169();
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final /* synthetic */ boolean m7048(android.view.View view, android.view.MotionEvent motionEvent) {
        int action = motionEvent.getAction() & 255;
        if ((action == 0 || action == 5) && this.f8947) {
            if (this.f8941) {
                this.f8943.setImageResource(mo4186());
                mo4159();
                this.f8941 = false;
            } else {
                this.f8943.setImageResource(mo4165());
                mo4205();
                this.f8941 = true;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public android.view.ViewGroup m7049() {
        return this.f8949;
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public void m7050() {
        mo4248();
        this.f8954.setImageResource(mo4227());
        android.view.View view = this.f8948;
        if (view instanceof android.widget.Button) {
            ((android.widget.Button) view).setText(com.gamebot.sdk.C0542.f2336);
        }
        this.f8943.setImageResource(mo4186());
        this.f8943.setVisibility(8);
        java.util.Iterator<android.view.View> it = this.f8938.iterator();
        while (it.hasNext()) {
            it.next().setVisibility(8);
        }
        this.f8941 = false;
        if (this.f8936 > 0) {
            java.lang.System.currentTimeMillis();
            this.f8936 = 0L;
        }
    }

    /* JADX INFO: renamed from: ⲻ */
    public abstract void mo4205();

    @android.annotation.SuppressLint({"ClickableViewAccessibility"})
    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m7051() {
        this.f8937 = (android.view.WindowManager) getApplication().getSystemService("window");
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        this.f8953 = layoutParams;
        layoutParams.type = com.gamebot.sdk.Constant.OVERLAY_TYPE;
        layoutParams.format = 1;
        layoutParams.flags = 8;
        layoutParams.gravity = 53;
        layoutParams.x = 0;
        layoutParams.y = mo4145();
        android.view.WindowManager.LayoutParams layoutParams2 = this.f8953;
        layoutParams2.width = -2;
        layoutParams2.height = -2;
        android.view.WindowManager.LayoutParams layoutParams3 = new android.view.WindowManager.LayoutParams();
        this.f8939 = layoutParams3;
        layoutParams3.type = com.gamebot.sdk.Constant.OVERLAY_TYPE;
        layoutParams3.format = 1;
        layoutParams3.flags = 1056;
        layoutParams3.gravity = 51;
        layoutParams3.x = 0;
        layoutParams3.y = 0;
        layoutParams3.width = -1;
        layoutParams3.height = -1;
        android.view.LayoutInflater layoutInflaterFrom = android.view.LayoutInflater.from(this);
        this.f8942 = (android.view.ViewGroup) layoutInflaterFrom.inflate(com.gamebot.sdk.C0540.f2333, (android.view.ViewGroup) null);
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) layoutInflaterFrom.inflate(m7053(), (android.view.ViewGroup) null);
        this.f8949 = viewGroup;
        viewGroup.setVisibility(8);
        this.f8937.addView(this.f8942, this.f8953);
        this.f8937.addView(this.f8949, this.f8939);
        android.widget.ImageView imageView = (android.widget.ImageView) this.f8942.findViewById(com.gamebot.sdk.C0544.f2346);
        this.f8954 = imageView;
        imageView.setImageResource(mo4227());
        android.view.ViewGroup viewGroup2 = this.f8942;
        int i = com.gamebot.sdk.C0544.f2344;
        this.f8948 = viewGroup2.findViewById(i);
        this.f8943 = (android.widget.ImageView) this.f8942.findViewById(com.gamebot.sdk.C0544.f2347);
        this.f8954.setOnClickListener(new android.view.View.OnClickListener() { // from class: Ⲵ.Ⲩ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f8965.m7052(view);
            }
        });
        this.f8943.setOnTouchListener(new android.view.View.OnTouchListener() { // from class: Ⲵ.ᡋ
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
                return this.f8962.m7048(view, motionEvent);
            }
        });
        this.f8942.findViewById(com.gamebot.sdk.C0544.f2348).setOnClickListener(new android.view.View.OnClickListener() { // from class: Ⲵ.ⰼ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f8963.m7043(view);
            }
        });
        this.f8942.findViewById(i).setOnClickListener(new android.view.View.OnClickListener() { // from class: Ⲵ.㷘
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f8969.m7041(view);
            }
        });
        this.f8940 = new p107.C2214();
        mo4236(layoutInflaterFrom);
        androidx.viewpager.widget.ViewPager viewPager = (androidx.viewpager.widget.ViewPager) this.f8949.findViewById(android.R.id.tabcontent);
        this.f8952 = viewPager;
        viewPager.setAdapter(this.f8940);
        this.f8952.setOffscreenPageLimit(15);
        com.flyco.tablayout.SlidingTabLayout slidingTabLayout = (com.flyco.tablayout.SlidingTabLayout) this.f8949.findViewById(android.R.id.tabs);
        if (slidingTabLayout != null) {
            slidingTabLayout.setViewPager(this.f8952);
        }
        this.f8949.findViewById(android.R.id.button1).setOnClickListener(new android.view.View.OnClickListener() { // from class: Ⲵ.䊌
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f8974.m7047(view);
            }
        });
        if (m7045() == p081.EnumC1731.iOS) {
            this.f8946 = (android.widget.TextView) this.f8949.findViewById(android.R.id.title);
            this.f8934 = (android.widget.TextView) this.f8949.findViewById(android.R.id.text1);
            android.view.View viewFindViewById = this.f8949.findViewById(android.R.id.button2);
            this.f8950 = viewFindViewById;
            viewFindViewById.setOnClickListener(this);
            this.f8952.m2499(new p081.AbstractServiceC1721.C1723());
            android.view.View view = this.f8950;
            if (view != null) {
                view.setVisibility(8);
            }
            android.widget.TextView textView = this.f8946;
            if (textView != null) {
                textView.setText(com.gamebot.sdk.C0542.f2339);
            }
            this.f8934.setText(getString(com.gamebot.sdk.C0542.f2340, m7039()));
        }
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final /* synthetic */ void m7052(android.view.View view) {
        this.f8944 = false;
        if (this.f8945) {
            m7040();
            return;
        }
        this.f8951 = java.lang.System.currentTimeMillis();
        this.f8945 = true;
        this.f8942.findViewById(com.gamebot.sdk.C0544.f2345).setVisibility(0);
        this.f8935.postDelayed(new java.lang.Runnable() { // from class: Ⲵ.ⱍ
            @Override // java.lang.Runnable
            public final void run() {
                this.f8964.m7044();
            }
        }, 3500L);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public int m7053() {
        int i = p081.AbstractServiceC1721.C1722.f8956[m7045().ordinal()];
        if (i == 1) {
            int i2 = p081.AbstractServiceC1721.C1722.f8955[m7060().ordinal()];
            if (i2 == 1) {
                return com.gamebot.sdk.C0540.f2331;
            }
            if (i2 == 2) {
                return com.gamebot.sdk.C0540.f2334;
            }
        } else {
            if (i == 2) {
                return com.gamebot.sdk.C0540.f2335;
            }
            if (i == 3) {
                return com.gamebot.sdk.C0540.f2332;
            }
        }
        return com.gamebot.sdk.C0540.f2331;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final int m7054() {
        int iNextInt = new java.util.Random().nextInt(4000) + 6000;
        while (true) {
            try {
                new java.net.ServerSocket(iNextInt).close();
                return iNextInt;
            } catch (java.io.IOException e) {
                e.printStackTrace();
                iNextInt++;
            }
        }
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final /* synthetic */ void m7055(java.lang.String str, java.lang.String str2) {
        android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(this).setTitle(str).setMessage(str2).setCancelable(false).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).create();
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            alertDialogCreate.getWindow().setType(2038);
        } else {
            alertDialogCreate.getWindow().setType(2003);
        }
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public final void m7056(android.view.ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.KeyEvent.Callback childAt = viewGroup.getChildAt(i);
            if (childAt instanceof p104.InterfaceC2155) {
                ((p104.InterfaceC2155) childAt).mo2588();
            } else if (childAt instanceof android.view.ViewGroup) {
                m7056((android.view.ViewGroup) childAt);
            }
        }
    }

    /* JADX INFO: renamed from: 㨒 */
    public abstract int mo4227();

    /* JADX INFO: renamed from: 㳪 */
    public abstract void mo4236(android.view.LayoutInflater layoutInflater);

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public void m7057(boolean z) {
        if (z) {
            this.f8942.setVisibility(0);
        } else {
            this.f8942.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public boolean m7058() {
        return this.f8947;
    }

    /* JADX INFO: renamed from: 㾪 */
    public abstract void mo4248();

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m7059(java.lang.String str, android.view.View view) {
        this.f8940.m7952(str, view);
    }

    /* JADX INFO: renamed from: 䀻 */
    public abstract void mo4250();

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public p081.EnumC1724 m7060() {
        return p081.EnumC1724.TOP_RIGHT;
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public boolean m7061() {
        java.lang.String str = getApplicationInfo().nativeLibraryDir + "/libengine.so";
        com.gamebot.sdk.C0539.m2599(m7054());
        java.lang.String strM7108 = p086.C1743.m7108();
        try {
            java.io.DataOutputStream dataOutputStream = new java.io.DataOutputStream(java.lang.Runtime.getRuntime().exec("su").getOutputStream());
            dataOutputStream.writeBytes("export CLASSPATH=" + getApplicationInfo().sourceDir + "; exec " + strM7108 + " /system/bin " + com.gamebot.sdk.core.CoreService.CLASS_NAME + " " + str + " " + com.gamebot.sdk.C0539.m2598() + " " + com.gamebot.sdk.C0539.m2596() + " " + com.gamebot.sdk.C0539.m2600() + " " + android.os.Process.myPid() + " " + com.gamebot.sdk.C0539.m2595());
            dataOutputStream.flush();
            dataOutputStream.close();
            return true;
        } catch (java.io.IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public int m7062(java.lang.String str) {
        try {
            return java.lang.Integer.parseInt(str.trim());
        } catch (java.lang.NumberFormatException unused) {
            return 0;
        }
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public androidx.viewpager.widget.ViewPager m7063() {
        return this.f8952;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m7064(int i, android.view.View view) {
        m7059(getString(i), view);
    }

    /* JADX INFO: renamed from: 䈻 */
    public void mo4259() {
        this.f8936 = java.lang.System.currentTimeMillis();
        this.f8954.setImageResource(mo4171());
        this.f8943.setImageResource(mo4186());
        this.f8943.setVisibility(0);
        java.util.Iterator<android.view.View> it = this.f8938.iterator();
        while (it.hasNext()) {
            it.next().setVisibility(0);
        }
        android.view.View view = this.f8948;
        if (view instanceof android.widget.Button) {
            ((android.widget.Button) view).setText(com.gamebot.sdk.C0542.f2337);
        }
        m7038(true);
        m7040();
        m7037();
        mo4147();
    }
}
