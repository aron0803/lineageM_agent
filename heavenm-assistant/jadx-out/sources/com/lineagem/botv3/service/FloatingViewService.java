package com.lineagem.botv3.service;

/* JADX INFO: loaded from: classes.dex */
public class FloatingViewService extends p081.AbstractServiceC1721 implements p087.InterfaceC1758, p015.RunnableC0887.InterfaceC0888, p087.InterfaceC1749, android.widget.CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public static p016.C0896 f3518;

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public static p016.C0896 f3519;

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public static com.lineagem.botv3.service.FloatingViewService f3520;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public p015.RunnableC0887 f3522;

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public p016.C0941 f3523;

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public p016.C0945 f3524;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public com.gamebot.sdk.view.CheckBoxEx f3525;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public android.widget.TextView f3526;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public android.view.View f3527;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public p099.C2062 f3528;

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public android.view.View f3529;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public long f3531;

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public p016.C0922 f3532;

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public com.lineagem.botv3.view.ReplenishListView f3533;

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public p016.C0945 f3534;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public com.gamebot.sdk.view.EditTextEx f3535;

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public com.lineagem.botv3.view.SwitchListView f3537;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public com.gamebot.sdk.view.EditTextEx f3538;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public android.widget.TextView f3540;

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public p016.C0892 f3541;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public com.gamebot.sdk.view.EditTextEx[] f3542;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public long f3543;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public com.gamebot.sdk.view.EditTextEx f3544;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public java.util.Timer f3545;

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public com.lineagem.botv3.view.ScheduleListViewEx f3546;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public android.view.View f3547;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public java.util.Timer f3548;

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public p016.C0945 f3549;

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public com.gamebot.sdk.view.CheckBoxEx f3550;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.widget.ImageView f3551;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f3539 = true;

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public p015.C0882 f3521 = null;

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public p138.AsyncTaskC2620 f3530 = null;

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public java.util.List<java.lang.String> f3536 = new java.util.ArrayList();

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ϖ, reason: contains not printable characters */
    public class C0776 implements androidx.viewpager.widget.ViewPager.InterfaceC0527 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.ImageButton f3552;

        public C0776(android.widget.ImageButton imageButton) {
            this.f3552 = imageButton;
        }

        @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
        /* JADX INFO: renamed from: ᡋ */
        public void mo2532(int i) {
        }

        @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
        /* JADX INFO: renamed from: ⰼ */
        public void mo2533(int i) {
            if (new boolean[]{true, true, true, false, false, true, true, true, false, true}[i]) {
                this.f3552.setVisibility(0);
            } else {
                this.f3552.setVisibility(8);
            }
        }

        @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
        /* JADX INFO: renamed from: Ⲩ */
        public void mo2534(int i, float f, int i2) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$Խ, reason: contains not printable characters */
    public class C0777 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.LinearLayout f3554;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.LinearLayout f3555;

        public C0777(android.widget.LinearLayout linearLayout, android.widget.LinearLayout linearLayout2) {
            this.f3554 = linearLayout;
            this.f3555 = linearLayout2;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            if (i == 0) {
                this.f3554.setVisibility(0);
                this.f3555.setVisibility(8);
            } else if (i == 1) {
                this.f3554.setVisibility(8);
                this.f3555.setVisibility(0);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
            this.f3554.setVisibility(0);
            this.f3555.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ܓ, reason: contains not printable characters */
    public class C0778 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f3557;

        public C0778(android.view.View view) {
            this.f3557 = view;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            if (i == 0 || i == 3) {
                ((android.widget.LinearLayout) this.f3557.findViewById(com.lineagem.botv3.R.id.ll_party_member_ex_config)).setVisibility(0);
            } else {
                ((android.widget.LinearLayout) this.f3557.findViewById(com.lineagem.botv3.R.id.ll_party_member_ex_config)).setVisibility(8);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ฝ, reason: contains not printable characters */
    public class DialogInterfaceOnClickListenerC0779 implements android.content.DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.gamebot.sdk.view.EditTextEx f3559;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ boolean[] f3560;

        public DialogInterfaceOnClickListenerC0779(com.gamebot.sdk.view.EditTextEx editTextEx, boolean[] zArr) {
            this.f3559 = editTextEx;
            this.f3560 = zArr;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(android.content.DialogInterface dialogInterface, int i) {
            this.f3559.setText(p086.C1742.m7106(this.f3560));
            p067.C1497.m6528("Q8o8E367AFA=\n", "D6NSdh/cZR1sqJcVzWcqjYCVnhFbten82PKvsT1Nb0E=\n");
            p086.C1742.m7106(this.f3560);
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ཝ, reason: contains not printable characters */
    public class C0780 implements p026.C1053.InterfaceC1055 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.EditText f3562;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatCheckBox f3563;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.EditText f3564;

        public C0780(android.widget.EditText editText, android.widget.EditText editText2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox) {
            this.f3564 = editText;
            this.f3562 = editText2;
            this.f3563 = appCompatCheckBox;
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0929) recyclerView.getAdapter()).m4731(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            com.lineagem.botv3.model.C0726 c0726M4735 = ((p016.C0929) recyclerView.getAdapter()).m4735(i);
            this.f3564.setText(c0726M4735.m3609());
            this.f3562.setText(java.lang.String.valueOf(c0726M4735.m3607()));
            this.f3563.setChecked(c0726M4735.m3608());
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ᐂ, reason: contains not printable characters */
    public class ViewOnClickListenerC0781 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0781() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            android.view.View focusedChild = com.lineagem.botv3.service.FloatingViewService.this.f8949;
            while (focusedChild instanceof android.view.ViewGroup) {
                android.view.ViewGroup viewGroup = (android.view.ViewGroup) focusedChild;
                if (viewGroup.getFocusedChild() == null) {
                    break;
                } else {
                    focusedChild = viewGroup.getFocusedChild();
                }
            }
            if (focusedChild instanceof p141.C2682) {
                p141.C2682 c2682 = (p141.C2682) focusedChild;
                c2682.requestFocus();
                c2682.setSelection(0, c2682.length());
                ((android.content.ClipboardManager) com.lineagem.botv3.service.FloatingViewService.this.getSystemService(p067.C1497.m6528("A0Vnp24wHHkt\n", "YCkO1wxffQtJPcOswAkzzpq82bmeEjD+6owk5n01OYc=\n"))).setPrimaryClip(android.content.ClipData.newPlainText(null, c2682.getText()));
                com.lineagem.botv3.service.FloatingViewService.this.m4170(p067.C1497.m6528("MNuS7hPK3PHAnEAm1ztpbMWvRXE1q27k5LEd\n", "1k0VCI9mOUZydOShP5jUiU0foPifQ9xYAwGi5dYJ1ow=\n"));
            }
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ᔫ, reason: contains not printable characters */
    public class C0782 implements android.widget.AdapterView.OnItemSelectedListener {
        public C0782() {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            int i2 = 0;
            if (i == 0) {
                java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(com.lineagem.botv3.service.FloatingViewService.this.m7049(), p067.C1497.m6528("emr+IAbEjzLE4Kc=\n", "CguMVH+I6lOghdXLM45gRV+o34sdss9zTlIyzJpcDYQ=\n"));
                int size = arrayListM7467.size();
                int i3 = 0;
                while (i3 < size) {
                    android.view.View view2 = arrayListM7467.get(i3);
                    i3++;
                    view2.setVisibility(0);
                }
                java.util.ArrayList<android.view.View> arrayListM7468 = p099.C2075.m7467(com.lineagem.botv3.service.FloatingViewService.this.m7049(), p067.C1497.m6528("KQHw+oJGfOxNhDc=\n", "WWCCjvsLGYEv4UU3T7xuRKM7jSy2S/Il45STlAU9qf0=\n"));
                int size2 = arrayListM7468.size();
                while (i2 < size2) {
                    android.view.View view3 = arrayListM7468.get(i2);
                    i2++;
                    view3.setVisibility(8);
                }
                return;
            }
            if (i == 1) {
                java.util.ArrayList<android.view.View> arrayListM7469 = p099.C2075.m7467(com.lineagem.botv3.service.FloatingViewService.this.m7049(), p067.C1497.m6528("diL20ergrknVbJ8=\n", "BkOEpZOsyyixCe3Iy9uZ5uVbodz026laThgX6sZ1cfc=\n"));
                int size3 = arrayListM7469.size();
                int i4 = 0;
                while (i4 < size3) {
                    android.view.View view4 = arrayListM7469.get(i4);
                    i4++;
                    view4.setVisibility(8);
                }
                java.util.ArrayList<android.view.View> arrayListM74610 = p099.C2075.m7467(com.lineagem.botv3.service.FloatingViewService.this.m7049(), p067.C1497.m6528("TaQRGo1p2AIwW2Q=\n", "PcVjbvQkvW9SPhY9U4fK/vc9qpa6m5u2AVEMy//gNeI=\n"));
                int size4 = arrayListM74610.size();
                int i5 = 0;
                while (i5 < size4) {
                    android.view.View view5 = arrayListM74610.get(i5);
                    i5++;
                    view5.setVisibility(0);
                }
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ᜩ, reason: contains not printable characters */
    public class C0783 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.EditText f3568;

        public C0783(android.widget.EditText editText) {
            this.f3568 = editText;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("zdY43bMQ\n", "JWGXOA2BWGWyy7Guw8rj3w6691jlrHay1qGVC2qV4Yg=\n") + (i + 1) + p067.C1497.m6528("bDsr2Q==\n", "Ql9KrWrd8k50exBTGHGAAXShsCBlK7YriJTaOK/+hh0=\n"));
            if (c2066M7446 == null) {
                this.f3568.setText("");
                return;
            }
            this.f3568.setText(c2066M7446.m7447());
            android.widget.EditText editText = this.f3568;
            editText.setSelection(editText.getText().length());
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
            this.f3568.setText("");
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ᠰ, reason: contains not printable characters */
    public class C0784 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.TextView f3570;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.EditText f3571;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3572;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatCheckBox f3574;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatCheckBox f3575;

        public C0784(android.widget.TextView textView, android.widget.EditText editText, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner) {
            this.f3570 = textView;
            this.f3571 = editText;
            this.f3574 = appCompatCheckBox;
            this.f3575 = appCompatCheckBox2;
            this.f3572 = appCompatSpinner;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            if (i == 0) {
                this.f3570.setVisibility(0);
                this.f3571.setVisibility(0);
                this.f3571.setText(p067.C1497.m6528("Pj4=\n", "DQ7u72/MtCfzhaxzUsZUmX/aYKJX6f2bHpLX7VWPGnw=\n"));
                this.f3574.setVisibility(0);
                this.f3570.setText(com.lineagem.botv3.R.string.replenish_purchase_amount);
                this.f3575.setVisibility(0);
                this.f3572.setVisibility(0);
                return;
            }
            if (i == 1) {
                this.f3570.setVisibility(0);
                this.f3571.setVisibility(0);
                this.f3571.setText(p067.C1497.m6528("hg==\n", "tuscvfhpaDOKszflCG5/kq94gDfggXhxmLeX44Tk//A=\n"));
                this.f3574.setVisibility(8);
                this.f3570.setText(com.lineagem.botv3.R.string.replenish_deposit_amount);
                this.f3575.setVisibility(8);
                this.f3572.setVisibility(8);
                return;
            }
            if (i == 2) {
                this.f3570.setVisibility(0);
                this.f3571.setVisibility(0);
                this.f3571.setText(p067.C1497.m6528("T10=\n", "fG1i2DHyzCfarPCQDJxGZtSuPtGK0/9bhWCK55qIhGI=\n"));
                this.f3574.setVisibility(0);
                this.f3570.setText(com.lineagem.botv3.R.string.replenish_withdraw_amount);
                this.f3575.setVisibility(8);
                this.f3572.setVisibility(8);
                return;
            }
            if (i == 3) {
                this.f3570.setVisibility(0);
                this.f3571.setVisibility(0);
                this.f3571.setText(p067.C1497.m6528("3iM=\n", "7ROZha2LIcqtBp19bRaLSWywPrCor0J9eGNy6HYjS1U=\n"));
                this.f3574.setVisibility(0);
                this.f3570.setText(com.lineagem.botv3.R.string.replenish_craft_amount);
                this.f3575.setVisibility(8);
                this.f3572.setVisibility(8);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ᡋ, reason: contains not printable characters */
    public class C0785 implements p026.C1053.InterfaceC1055 {
        public C0785() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0961) recyclerView.getAdapter()).m4793(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$Ṝ, reason: contains not printable characters */
    public class C0786 extends java.util.TimerTask {
        public C0786() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (com.lineagem.botv3.service.FloatingViewService.heartbeat(com.lineagem.botv3.service.FloatingViewService.this.getApplicationContext())) {
                return;
            }
            java.lang.System.exit(0);
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ⰼ, reason: contains not printable characters */
    public class C0787 implements p026.C1053.InterfaceC1055 {
        public C0787() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0961) recyclerView.getAdapter()).m4793(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ⱍ, reason: contains not printable characters */
    public class C0788 implements p026.C1053.InterfaceC1055 {
        public C0788() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0952) recyclerView.getAdapter()).m4777(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$ⲏ, reason: contains not printable characters */
    public class C0789 implements p099.C2062.InterfaceC2063 {
        public C0789() {
        }

        @Override // p099.C2062.InterfaceC2063
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo4266() {
            com.lineagem.botv3.service.FloatingViewService floatingViewService = com.lineagem.botv3.service.FloatingViewService.this;
            floatingViewService.f3539 = !floatingViewService.f3539;
            com.lineagem.botv3.service.FloatingViewService floatingViewService2 = com.lineagem.botv3.service.FloatingViewService.this;
            floatingViewService2.m7057(floatingViewService2.f3539);
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$Ⲩ, reason: contains not printable characters */
    public class C0790 implements p026.C1053.InterfaceC1055 {
        public C0790() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0915) recyclerView.getAdapter()).m4718(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$わ, reason: contains not printable characters */
    public class C0791 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3582;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3583;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f3584;

        public C0791(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, android.view.ViewGroup viewGroup) {
            this.f3582 = appCompatSpinner;
            this.f3583 = appCompatSpinner2;
            this.f3584 = viewGroup;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:113:0x0395  */
        /* JADX WARN: Failed to find 'out' block for switch in B:3:0x0011. Please report as an issue. */
        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            boolean zM3728;
            boolean z;
            boolean z2;
            boolean zM3726;
            boolean z3;
            boolean z4;
            boolean z5;
            boolean z6;
            boolean z7;
            boolean z8;
            boolean z9;
            boolean z10;
            boolean z11;
            boolean z12;
            boolean z13;
            boolean z14;
            boolean z15;
            boolean z16;
            boolean z17;
            boolean z18;
            boolean z19;
            boolean z20;
            boolean z21;
            boolean z22;
            boolean z23;
            boolean z24;
            boolean z25;
            int selectedItemPosition = this.f3582.getSelectedItemPosition();
            java.lang.String str = (java.lang.String) this.f3583.getSelectedItem();
            boolean zM3727 = true;
            switch (selectedItemPosition) {
                case 0:
                case 1:
                    z = selectedItemPosition == 0 && str.endsWith(p062.C1451.f7023.m6417());
                    z2 = true;
                    zM3728 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 2:
                    p062.C1461.C1462 c1462M6461 = p062.C1461.m6461(str);
                    if (c1462M6461 != null) {
                        zM3726 = c1462M6461.m3726();
                        zM3728 = c1462M6461.m3728();
                        z3 = c1462M6461.m6466() > 0;
                        if (!p099.C2069.m7450(p062.C1461.f7505, c1462M6461)) {
                            if (p062.C1461.f7483.equals(c1462M6461)) {
                                z4 = true;
                                z19 = true;
                                zM3728 = zM3728;
                                z3 = z3;
                                z2 = false;
                                z5 = false;
                                z6 = false;
                                z7 = false;
                                z8 = false;
                                z9 = false;
                                z10 = false;
                                z11 = false;
                                z12 = false;
                                z14 = false;
                                z15 = false;
                                z16 = false;
                                z17 = false;
                                z18 = false;
                                z20 = false;
                                z13 = false;
                            } else if (p099.C2069.m7450(p062.C1461.f7473, c1462M6461)) {
                                z4 = true;
                                z20 = true;
                                zM3728 = zM3728;
                                z3 = z3;
                                z2 = false;
                                z5 = false;
                                z6 = false;
                                z7 = false;
                                z8 = false;
                                z9 = false;
                                z10 = false;
                                z11 = false;
                                z12 = false;
                                z14 = false;
                                z15 = false;
                                z16 = false;
                                z17 = false;
                                z18 = false;
                                z19 = false;
                                z13 = false;
                            } else {
                                z4 = true;
                                if (p099.C2069.m7450(p062.C1461.f7497, c1462M6461)) {
                                    z13 = true;
                                    zM3728 = zM3728;
                                    z3 = z3;
                                    z2 = false;
                                    z5 = false;
                                    z6 = false;
                                    z7 = false;
                                    z8 = false;
                                    z9 = false;
                                    z10 = false;
                                    z11 = false;
                                    z12 = false;
                                    z14 = false;
                                    z15 = false;
                                    z16 = false;
                                    z17 = false;
                                    z18 = false;
                                    z19 = false;
                                    z20 = false;
                                } else {
                                    z2 = false;
                                    z5 = false;
                                    z6 = false;
                                    z7 = false;
                                    z8 = false;
                                    z9 = false;
                                    z10 = false;
                                    z11 = false;
                                    z12 = false;
                                }
                            }
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            z24 = false;
                            zM3727 = zM3726;
                            z = false;
                        } else {
                            z12 = true;
                            z4 = true;
                            z2 = false;
                            z5 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                        }
                        z14 = false;
                        z15 = false;
                        z16 = false;
                        z17 = false;
                        z18 = false;
                        z19 = false;
                        z20 = false;
                        z13 = false;
                        z21 = false;
                        z22 = false;
                        z23 = false;
                        z24 = false;
                        zM3727 = zM3726;
                        z = false;
                    }
                    zM3728 = false;
                    z = false;
                    zM3727 = false;
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 3:
                    p062.C1459.C1460 c1460M6447 = p062.C1459.m6447(str);
                    if (c1460M6447 != null) {
                        zM3726 = c1460M6447.m3726();
                        boolean zM3729 = c1460M6447.m3728();
                        boolean z26 = c1460M6447.m6452() > 0;
                        boolean zM7450 = p099.C2069.m7450(p062.C1459.f7265, c1460M6447);
                        if (p062.C1459.f7368.equals(c1460M6447)) {
                            z7 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else if (p062.C1473.f7893.equals(c1460M6447)) {
                            z21 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z22 = false;
                            z23 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else if (p062.C1459.f7386.equals(c1460M6447)) {
                            z22 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z23 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else if (p062.C1459.f7292.equals(c1460M6447) || p062.C1459.f7406.equals(c1460M6447) || p062.C1459.f7350.equals(c1460M6447) || p062.C1459.f7305.equals(c1460M6447)) {
                            z23 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else if (p062.C1459.f7425.equals(c1460M6447)) {
                            z16 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else if (p062.C1459.f7269.equals(c1460M6447)) {
                            z17 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else if (p062.C1459.f7409.equals(c1460M6447)) {
                            z18 = true;
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            zM3727 = zM3726;
                            z5 = true;
                        } else {
                            zM3728 = zM3729;
                            z3 = z26;
                            z24 = zM7450;
                            z2 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z11 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            z5 = true;
                            zM3727 = zM3726;
                        }
                        z = false;
                    }
                    zM3728 = false;
                    z = false;
                    zM3727 = false;
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 4:
                    p062.C1459.C1460 c1460M6445 = p062.C1459.m6445(str);
                    if (c1460M6445 != null) {
                        zM3726 = c1460M6445.m3726();
                        zM3728 = c1460M6445.m3728();
                        if (!p099.C2069.m7450(p062.C1459.f7282, c1460M6445)) {
                            if (p099.C2069.m7450(p062.C1459.f7346, c1460M6445)) {
                                z6 = true;
                                z9 = true;
                                zM3728 = zM3728;
                                z2 = false;
                                z5 = false;
                                z7 = false;
                                z8 = false;
                                z10 = false;
                                z11 = false;
                                z12 = false;
                                z4 = false;
                                z14 = false;
                            } else if (p099.C2069.m7450(p062.C1459.f7343, c1460M6445)) {
                                z6 = true;
                                z10 = true;
                                zM3728 = zM3728;
                                z2 = false;
                                z5 = false;
                                z7 = false;
                                z8 = false;
                                z9 = false;
                                z11 = false;
                                z12 = false;
                                z4 = false;
                                z14 = false;
                            } else {
                                z6 = true;
                                if (p099.C2069.m7450(p062.C1459.f7376, c1460M6445)) {
                                    z14 = true;
                                    zM3728 = zM3728;
                                    z2 = false;
                                    z5 = false;
                                    z7 = false;
                                    z8 = false;
                                    z9 = false;
                                    z10 = false;
                                    z11 = false;
                                    z12 = false;
                                    z4 = false;
                                } else {
                                    z2 = false;
                                    z5 = false;
                                    z7 = false;
                                    z8 = false;
                                }
                            }
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            z3 = false;
                            z24 = false;
                            zM3727 = zM3726;
                            z = false;
                        } else {
                            z6 = true;
                            z8 = true;
                            z2 = false;
                            z5 = false;
                            z7 = false;
                        }
                        z9 = false;
                        z10 = false;
                        z11 = false;
                        z12 = false;
                        z4 = false;
                        z14 = false;
                        z15 = false;
                        z16 = false;
                        z17 = false;
                        z18 = false;
                        z19 = false;
                        z20 = false;
                        z13 = false;
                        z21 = false;
                        z22 = false;
                        z23 = false;
                        z3 = false;
                        z24 = false;
                        zM3727 = zM3726;
                        z = false;
                    }
                    zM3728 = false;
                    z = false;
                    zM3727 = false;
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 5:
                    p062.C1459.C1460 c1460M6442 = p062.C1459.m6442(str);
                    if (c1460M6442 != null) {
                        zM3726 = c1460M6442.m3726();
                        boolean zM37210 = c1460M6442.m3728();
                        if (p099.C2069.m7450(p062.C1459.f7302, c1460M6442)) {
                            z11 = true;
                            zM3728 = zM37210;
                            z2 = false;
                            z5 = false;
                            z6 = false;
                            z7 = false;
                            z8 = false;
                            z9 = false;
                            z10 = false;
                            z12 = false;
                            z4 = false;
                            z14 = false;
                            z15 = false;
                            z16 = false;
                            z17 = false;
                            z18 = false;
                            z19 = false;
                            z20 = false;
                            z13 = false;
                            z21 = false;
                            z22 = false;
                            z23 = false;
                            z3 = false;
                            z24 = false;
                            zM3727 = zM3726;
                            z = false;
                        } else {
                            zM3727 = zM3726;
                            zM3728 = zM37210;
                            z = false;
                        }
                    } else {
                        zM3728 = false;
                        z = false;
                        zM3727 = false;
                    }
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 6:
                    p062.C1459.C1460 c1460M6443 = p062.C1459.m6443(str);
                    if (c1460M6443 != null) {
                        zM3727 = c1460M6443.m3726();
                        zM3728 = c1460M6443.m3728();
                        z = false;
                    } else {
                        zM3728 = false;
                        z = false;
                        zM3727 = false;
                    }
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 7:
                    p062.C1459.C1460 c1460M6444 = p062.C1459.m6444(str);
                    if (c1460M6444 != null) {
                        zM3727 = c1460M6444.m3726();
                        zM3728 = c1460M6444.m3728();
                        z = false;
                    } else {
                        zM3728 = false;
                        z = false;
                        zM3727 = false;
                    }
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 8:
                    p062.C1461.C1462 c1462M6460 = p062.C1461.m6460(str);
                    if (c1462M6460 != null) {
                        zM3727 = c1462M6460.m3726();
                        zM3728 = false;
                        z = false;
                    } else {
                        zM3728 = false;
                        z = false;
                        zM3727 = false;
                    }
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 9:
                    p062.C1459.C1460 c1460M6446 = p062.C1459.m6446(str);
                    if (c1460M6446 != null) {
                        zM3727 = c1460M6446.m3726();
                        zM3728 = c1460M6446.m3728();
                        z = false;
                    } else {
                        zM3728 = false;
                        z = false;
                        zM3727 = false;
                    }
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                case 10:
                    p062.C1459.C1460 c1460M6441 = p062.C1459.m6441(str);
                    if (c1460M6441 != null) {
                        zM3726 = c1460M6441.m3726();
                        zM3728 = c1460M6441.m3728();
                        z15 = true;
                        z2 = false;
                        z5 = false;
                        z6 = false;
                        z7 = false;
                        z8 = false;
                        z9 = false;
                        z10 = false;
                        z11 = false;
                        z12 = false;
                        z4 = false;
                        z14 = false;
                        z16 = false;
                        z17 = false;
                        z18 = false;
                        z19 = false;
                        z20 = false;
                        z13 = false;
                        z21 = false;
                        z22 = false;
                        z23 = false;
                        z3 = false;
                        z24 = false;
                        zM3727 = zM3726;
                        z = false;
                    }
                    zM3728 = false;
                    z = false;
                    zM3727 = false;
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
                default:
                    zM3728 = false;
                    z = false;
                    zM3727 = false;
                    z2 = false;
                    z5 = false;
                    z6 = false;
                    z7 = false;
                    z8 = false;
                    z9 = false;
                    z10 = false;
                    z11 = false;
                    z12 = false;
                    z4 = false;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    z18 = false;
                    z19 = false;
                    z20 = false;
                    z13 = false;
                    z21 = false;
                    z22 = false;
                    z23 = false;
                    z3 = false;
                    z24 = false;
                    break;
            }
            boolean z27 = zM3728;
            androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) this.f3584.findViewById(com.lineagem.botv3.R.id.chk_time_refill_gem);
            if (z27) {
                appCompatCheckBox.setVisibility(0);
            } else {
                appCompatCheckBox.setVisibility(8);
            }
            androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2 = (androidx.appcompat.widget.AppCompatCheckBox) this.f3584.findViewById(com.lineagem.botv3.R.id.chk_teleport_using_diamond);
            if (z3) {
                appCompatCheckBox2.setVisibility(0);
            } else {
                appCompatCheckBox2.setVisibility(8);
            }
            if (zM3727) {
                java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("DxXetBt8esc9ILu9\n", "e3Cy0WsTCLNcQtfYiauz8AipQrTa144Zn4JDIO/pCX8=\n"));
                int size = arrayListM7467.size();
                int i2 = 0;
                while (i2 < size) {
                    android.view.View view2 = arrayListM7467.get(i2);
                    i2++;
                    view2.setVisibility(0);
                    arrayListM7467 = arrayListM7467;
                    z = z;
                }
                z25 = z;
            } else {
                z25 = z;
                java.util.ArrayList<android.view.View> arrayListM7468 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("wgJcysFjJEwuV6Aq\n", "tmcwr7EMVjhPNcxPB5cjFJu7O1SZEFzFpiS0MoOBEzM=\n"));
                int size2 = arrayListM7468.size();
                int i3 = 0;
                while (i3 < size2) {
                    android.view.View view3 = arrayListM7468.get(i3);
                    i3++;
                    view3.setVisibility(8);
                    arrayListM7468 = arrayListM7468;
                }
            }
            if (z2) {
                java.util.ArrayList<android.view.View> arrayListM7469 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("SvEByNN+GQ==\n", "PZhtrJ4fadCrWmmJmiVW6HQqITh1kikwKXCCJnmjy20=\n"));
                int size3 = arrayListM7469.size();
                int i4 = 0;
                while (i4 < size3) {
                    android.view.View view4 = arrayListM7469.get(i4);
                    i4++;
                    view4.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74610 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("5qh4luo8Kg==\n", "kcEU8qddWgeJRifQnVu2biEZnrdnJNQJcEZJt8NJDYk=\n"));
                int size4 = arrayListM74610.size();
                int i5 = 0;
                while (i5 < size4) {
                    android.view.View view5 = arrayListM74610.get(i5);
                    i5++;
                    view5.setVisibility(8);
                }
            }
            if (z5) {
                java.util.ArrayList<android.view.View> arrayListM74611 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("kcLPVz1aYIYaLnVaKx0=\n", "4rKqNFQ7DMJvQBI/RHNUBUDhhfE+PYfNA4wJd3JF7nI=\n"));
                int size5 = arrayListM74611.size();
                int i6 = 0;
                while (i6 < size5) {
                    android.view.View view6 = arrayListM74611.get(i6);
                    i6++;
                    view6.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74612 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("qa7s0WHhkRfzCG/748c=\n", "2t6JsgiA/VOGZgiejKkwft8NqM4GWiZ9gtWRE34c5oU=\n"));
                int size6 = arrayListM74612.size();
                int i7 = 0;
                while (i7 < size6) {
                    android.view.View view7 = arrayListM74612.get(i7);
                    i7++;
                    view7.setVisibility(8);
                }
            }
            if (z6) {
                java.util.ArrayList<android.view.View> arrayListM74613 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("BWGLr+mfBYl1N5iv\n", "cg75w43bcOcSUvfBPbWWfW+jsCQSxBfy6Yk8251r0Ck=\n"));
                int size7 = arrayListM74613.size();
                int i8 = 0;
                while (i8 < size7) {
                    android.view.View view8 = arrayListM74613.get(i8);
                    i8++;
                    view8.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74614 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("Sg4xBbpma/eatM+Q\n", "PWFDad4iHpn90aD+LPfpcr2K57WWHFh1GlHHvJYKSFU=\n"));
                int size8 = arrayListM74614.size();
                int i9 = 0;
                while (i9 < size8) {
                    android.view.View view9 = arrayListM74614.get(i9);
                    i9++;
                    view9.setVisibility(8);
                }
            }
            if (z25) {
                java.util.ArrayList<android.view.View> arrayListM74615 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("ujmGgRbCkCfGY1vF\n", "0lDi5XOs1ki0BiixKbgoyTwuOzVO8f+tVCPTzy0mG8s=\n"));
                int size9 = arrayListM74615.size();
                int i10 = 0;
                while (i10 < size9) {
                    android.view.View view10 = arrayListM74615.get(i10);
                    i10++;
                    view10.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74616 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("VJ2tpBADO8ae8K8t\n", "PPTJwHVtfansldxZTLNS5Fones/wDkh3kzCn9JPOR8I=\n"));
                int size10 = arrayListM74616.size();
                int i11 = 0;
                while (i11 < size10) {
                    android.view.View view11 = arrayListM74616.get(i11);
                    i11++;
                    view11.setVisibility(8);
                }
            }
            if (z7) {
                java.util.ArrayList<android.view.View> arrayListM74617 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("yYY9pXOR2RAYX/3rvDMY\n", "pedTwTz3mHJ5MZmE0lZ8CiMbzHh7qlJOVyqJjULI308=\n"));
                int size11 = arrayListM74617.size();
                int i12 = 0;
                while (i12 < size11) {
                    android.view.View view12 = arrayListM74617.get(i12);
                    i12++;
                    view12.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74618 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("bvGrsEyVqhbe8pDav59q\n", "ApDF1APz63S/nPS10foOZMvt7YE3njCkFc0UK6Kh4Mc=\n"));
                int size12 = arrayListM74618.size();
                int i13 = 0;
                while (i13 < size12) {
                    android.view.View view13 = arrayListM74618.get(i13);
                    i13++;
                    view13.setVisibility(8);
                }
            }
            if (z8) {
                java.util.ArrayList<android.view.View> arrayListM74619 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("FyTzM5N3bEIPuZWhzUsq\n", "cUuBVPwDGCdh8ObNrCVOl9frStco9XmQaXucdZs4ytU=\n"));
                int size13 = arrayListM74619.size();
                int i14 = 0;
                while (i14 < size13) {
                    android.view.View view14 = arrayListM74619.get(i14);
                    i14++;
                    view14.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74620 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("zZL32IUDrnaCqvT5/VQY\n", "q/2Fv+p32hPs44eVnDp8EyCWb5lV0Jemclvpyf1Yw+E=\n"));
                int size14 = arrayListM74620.size();
                int i15 = 0;
                while (i15 < size14) {
                    android.view.View view15 = arrayListM74620.get(i15);
                    i15++;
                    view15.setVisibility(8);
                }
            }
            if (z9) {
                java.util.ArrayList<android.view.View> arrayListM74621 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("CUqzp8hkTyR36+pp\n", "eSPBxrwBBlcbioQNALQEm44h+VHVCwzFzijNE3UbsWc=\n"));
                int size15 = arrayListM74621.size();
                int i16 = 0;
                while (i16 < size15) {
                    android.view.View view16 = arrayListM74621.get(i16);
                    i16++;
                    view16.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74622 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("AbvG24f4/3+zqrBf\n", "cdK0uvOdtgzfy947ukxYPhPHbMOvhmmCSq8Hvz7nGzI=\n"));
                int size16 = arrayListM74622.size();
                int i17 = 0;
                while (i17 < size16) {
                    android.view.View view17 = arrayListM74622.get(i17);
                    i17++;
                    view17.setVisibility(8);
                }
            }
            if (z10) {
                java.util.ArrayList<android.view.View> arrayListM74623 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("dX5q9xRwFYHNDq/zL1M=\n", "FBAetHUGcM6rTceSQCBImYiZqU6PJ4YYIeVr35sQNWQ=\n"));
                int size17 = arrayListM74623.size();
                int i18 = 0;
                while (i18 < size17) {
                    android.view.View view18 = arrayListM74623.get(i18);
                    i18++;
                    view18.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74624 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("k7gk5OrsNXYmFlNqNUU=\n", "8tZQp4uaUDlAVTsLWja0kpgr2LxX4Hy837kBKwEAxHg=\n"));
                int size18 = arrayListM74624.size();
                int i19 = 0;
                while (i19 < size18) {
                    android.view.View view19 = arrayListM74624.get(i19);
                    i19++;
                    view19.setVisibility(8);
                }
            }
            if (z11) {
                java.util.ArrayList<android.view.View> arrayListM74625 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("NTfarz16/HAuL+Q=\n", "WVa0y3IcuBVDQIqYdikrsVFJCbaXUVHianqavuZUSiE=\n"));
                int size19 = arrayListM74625.size();
                int i20 = 0;
                while (i20 < size19) {
                    android.view.View view20 = arrayListM74625.get(i20);
                    i20++;
                    view20.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74626 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("Bv29x2tcgYIhlYc=\n", "apzToyQ6xedM+uny0EpY6kxln5j2tOEvygZmhvqeuiI=\n"));
                int size20 = arrayListM74626.size();
                int i21 = 0;
                while (i21 < size20) {
                    android.view.View view21 = arrayListM74626.get(i21);
                    i21++;
                    view21.setVisibility(8);
                }
            }
            if (z12) {
                java.util.ArrayList<android.view.View> arrayListM74627 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("V5EG1Z8ShSOriByl\n", "Mf1nuPpW8E3M7XPLbREEoCxgigmvllzYPClFHb9/S5U=\n"));
                int size21 = arrayListM74627.size();
                int i22 = 0;
                while (i22 < size21) {
                    android.view.View view22 = arrayListM74627.get(i22);
                    i22++;
                    view22.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74628 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("7gMsT9iLDX/6Dd6r\n", "iG9NIr3PeBGdaLHFw6PiStJ2RdeDFZGRLxWlyf9AQXs=\n"));
                int size22 = arrayListM74628.size();
                int i23 = 0;
                while (i23 < size22) {
                    android.view.View view23 = arrayListM74628.get(i23);
                    i23++;
                    view23.setVisibility(8);
                }
            }
            if (z4) {
                java.util.ArrayList<android.view.View> arrayListM74629 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("YtzlY3SYR2IZFZFVwja7Tdsh\n", "DrWICgD9IzZwePQRt1jcKLRP9/Pyq7B+grjN0kfWFro=\n"));
                int size23 = arrayListM74629.size();
                int i24 = 0;
                while (i24 < size23) {
                    android.view.View view24 = arrayListM74629.get(i24);
                    i24++;
                    view24.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74630 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("AbUJvvL2diIYh1I=\n", "dtxl2raDGEV96DwMW6tpUXX4OryBdWn8ubiJ58TebxE=\n"));
                int size24 = arrayListM74630.size();
                int i25 = 0;
                while (i25 < size24) {
                    android.view.View view25 = arrayListM74630.get(i25);
                    i25++;
                    view25.setVisibility(8);
                }
            }
            if (z24) {
                java.util.ArrayList<android.view.View> arrayListM74631 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("KUlc1oWPBakyRQk=\n", "SCU+v+vgR8hBLGf9sremrGoV+3Pa9ZCDu9ueIXVXPkQ=\n"));
                int size25 = arrayListM74631.size();
                int i26 = 0;
                while (i26 < size25) {
                    android.view.View view26 = arrayListM74631.get(i26);
                    i26++;
                    view26.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74632 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("OEL1XvaIVjYJAY0=\n", "WS6XN5jnFFd6aOOiPNEs2b80cRe8flnCrbfICEqVjuE=\n"));
                int size26 = arrayListM74632.size();
                int i27 = 0;
                while (i27 < size26) {
                    android.view.View view27 = arrayListM74632.get(i27);
                    i27++;
                    view27.setVisibility(8);
                }
            }
            if (z14) {
                java.util.ArrayList<android.view.View> arrayListM74633 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("nUpyW5/xBn9fo+Ys\n", "8C8fNO2ITwwzwohIR8qZTGXleiN/wmlLCvua2zOs2Oc=\n"));
                int size27 = arrayListM74633.size();
                int i28 = 0;
                while (i28 < size27) {
                    android.view.View view28 = arrayListM74633.get(i28);
                    i28++;
                    view28.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74634 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("QX9W3f+1vYWqXuAe\n", "LBo7so3M9PbGP456E5t0Jdu6/hYi5+fAU1qnDU5mOes=\n"));
                int size28 = arrayListM74634.size();
                int i29 = 0;
                while (i29 < size28) {
                    android.view.View view29 = arrayListM74634.get(i29);
                    i29++;
                    view29.setVisibility(8);
                }
            }
            if (z15) {
                java.util.ArrayList<android.view.View> arrayListM74635 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("rSDzsH8+gw==\n", "y0mA2BZQ5Fq7Un7HmXFqDOtO6TRTTOEQqGFavVjx/lE=\n"));
                int size29 = arrayListM74635.size();
                int i30 = 0;
                while (i30 < size29) {
                    android.view.View view30 = arrayListM74635.get(i30);
                    i30++;
                    view30.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74636 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("VMuRSEbspQ==\n", "MqLiIC+CwvJsrtMFCBSryG6mcxftFMXmeSfhvL1ok70=\n"));
                int size30 = arrayListM74636.size();
                int i31 = 0;
                while (i31 < size30) {
                    android.view.View view31 = arrayListM74636.get(i31);
                    i31++;
                    view31.setVisibility(8);
                }
            }
            if (z16) {
                java.util.ArrayList<android.view.View> arrayListM74637 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("i/YOyhs142YB0cEr\n", "6J98qW5GsBd0sLNOxw3A63fpglbf/jHlFDgNxGS2Imo=\n"));
                int size31 = arrayListM74637.size();
                int i32 = 0;
                while (i32 < size31) {
                    android.view.View view32 = arrayListM74637.get(i32);
                    i32++;
                    view32.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74638 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("bIw7ql10JVx3L47V\n", "D+VJySgHdi0CTvywVD3hvMTezBDiPAn8UAKXKIk/okI=\n"));
                int size32 = arrayListM74638.size();
                int i33 = 0;
                while (i33 < size32) {
                    android.view.View view33 = arrayListM74638.get(i33);
                    i33++;
                    view33.setVisibility(8);
                }
            }
            if (z17) {
                java.util.ArrayList<android.view.View> arrayListM74639 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("RJ4o5MGwKGOCon4Jys5kSQ==\n", "IepNlq/RRDDszQlvo6sILb7VXSsvpl5TANff8TFr7uc=\n"));
                int size33 = arrayListM74639.size();
                int i34 = 0;
                while (i34 < size33) {
                    android.view.View view34 = arrayListM74639.get(i34);
                    i34++;
                    view34.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74640 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("X+mJ/mjsNkhlbeSr2hYXXw==\n", "Op3sjAaNWhsLApPNs3N7Ow6JvhXzFOIYo38Yv7PZBf0=\n"));
                int size34 = arrayListM74640.size();
                int i35 = 0;
                while (i35 < size34) {
                    android.view.View view35 = arrayListM74640.get(i35);
                    i35++;
                    view35.setVisibility(8);
                }
            }
            if (z18) {
                java.util.ArrayList<android.view.View> arrayListM74641 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("gQF0bVd1YQMIM+wUNoQQPYc=\n", "6WgQCTIbJXFpVIN6ZuhxXuJBmwh6afUGBOuOkVTsB2E=\n"));
                int size35 = arrayListM74641.size();
                int i36 = 0;
                while (i36 < size35) {
                    android.view.View view36 = arrayListM74641.get(i36);
                    i36++;
                    view36.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74642 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("zRHMnPfwOMUXYinwAbhpxII=\n", "pXio+JKefLd2BUaeUdQIp+f8/ZprSEDd4ItZ286KzFU=\n"));
                int size36 = arrayListM74642.size();
                int i37 = 0;
                while (i37 < size36) {
                    android.view.View view37 = arrayListM74642.get(i37);
                    i37++;
                    view37.setVisibility(8);
                }
            }
            if (z19) {
                java.util.ArrayList<android.view.View> arrayListM74643 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("I+RkIdOUiBiYgNIL/FyQQaaoR+M=\n", "SooQRKHw4XX97qFikzLxLfTBIZeVqdT/GU5pxkF8vLQ=\n"));
                int size37 = arrayListM74643.size();
                int i38 = 0;
                while (i38 < size37) {
                    android.view.View view38 = arrayListM74643.get(i38);
                    i38++;
                    view38.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74644 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("hM6L51KEAIF3ABwvgcevVfpVddg=\n", "7aD/giDgaewSbm9G7qnOOag8E6wQxJq5J5oDD/AFOg4=\n"));
                int size38 = arrayListM74644.size();
                int i39 = 0;
                while (i39 < size38) {
                    android.view.View view39 = arrayListM74644.get(i39);
                    i39++;
                    view39.setVisibility(8);
                }
            }
            if (z20) {
                java.util.ArrayList<android.view.View> arrayListM74645 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("EyZ96QYYAOmowoEW\n", "dE8PiGhcdYfPp+54Yr0B8KzGgGxiSWWq/ae+DHRafIs=\n"));
                int size39 = arrayListM74645.size();
                int i40 = 0;
                while (i40 < size39) {
                    android.view.View view40 = arrayListM74645.get(i40);
                    i40++;
                    view40.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74646 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("eVbho6rGr1KwYhKd\n", "Hj+TwsSC2jzXB33zUOzhP4ygmrirrguzw+OpMoabcy8=\n"));
                int size40 = arrayListM74646.size();
                int i41 = 0;
                while (i41 < size40) {
                    android.view.View view41 = arrayListM74646.get(i41);
                    i41++;
                    view41.setVisibility(8);
                }
            }
            if (z13) {
                java.util.ArrayList<android.view.View> arrayListM74647 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("Hwisp3j0bkFk/M3OwumQ\n", "a3rNzhadACYgiaOpp4b+zdAMQglv2SRRfjqrCERXDeQ=\n"));
                int size41 = arrayListM74647.size();
                int i42 = 0;
                while (i42 < size41) {
                    android.view.View view42 = arrayListM74647.get(i42);
                    i42++;
                    view42.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74648 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("4t86G3k43EIq/Gz/xYX6\n", "lq1bchdRsiVuiQKYoOqU5DJY8dqtTD8AYdSqRHzDJvk=\n"));
                int size42 = arrayListM74648.size();
                int i43 = 0;
                while (i43 < size42) {
                    android.view.View view43 = arrayListM74648.get(i43);
                    i43++;
                    view43.setVisibility(8);
                }
            }
            if (z21) {
                java.util.ArrayList<android.view.View> arrayListM74649 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("8LdT38agiQFosLqWU0X9\n", "kdQntrDJ/XgsxdTxNiqTb84M65EQRDCeZbffH7uxTlk=\n"));
                int size43 = arrayListM74649.size();
                int i44 = 0;
                while (i44 < size43) {
                    android.view.View view44 = arrayListM74649.get(i44);
                    i44++;
                    view44.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74650 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("6BxpiLQIoISsaoLbsHPf\n", "iX8d4cJh1P3oH+y81RyxyKt8BcTS7YzRkxMSj878kTY=\n"));
                int size44 = arrayListM74650.size();
                int i45 = 0;
                while (i45 < size44) {
                    android.view.View view45 = arrayListM74650.get(i45);
                    i45++;
                    view45.setVisibility(8);
                }
            }
            if (z22) {
                java.util.ArrayList<android.view.View> arrayListM74651 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("hywi66ANrxkvjLQ92143Yw==\n", "5k9WgtZk22Br+dpavjFZUdlTwrzggM4NBRPZA/LiHRI=\n"));
                int size45 = arrayListM74651.size();
                int i46 = 0;
                while (i46 < size45) {
                    android.view.View view46 = arrayListM74651.get(i46);
                    i46++;
                    view46.setVisibility(0);
                }
            } else {
                java.util.ArrayList<android.view.View> arrayListM74652 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("S8CthYHNIW+ilZwevlXMzw==\n", "KqPZ7PekVRbm4PJ52zqi/Zts06RRwbGV8YmQ4hLWw6w=\n"));
                int size46 = arrayListM74652.size();
                int i47 = 0;
                while (i47 < size46) {
                    android.view.View view47 = arrayListM74652.get(i47);
                    i47++;
                    view47.setVisibility(8);
                }
            }
            if (z23) {
                java.util.ArrayList<android.view.View> arrayListM74653 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("fW406c93UKgxS9WcnLjOJGz8bA==\n", "HA1AgLkeJNF1Prv7+degFFvMXyG7403o+Snq2heBQzw=\n"));
                int size47 = arrayListM74653.size();
                int i48 = 0;
                while (i48 < size47) {
                    android.view.View view48 = arrayListM74653.get(i48);
                    i48++;
                    view48.setVisibility(0);
                }
                return;
            }
            java.util.ArrayList<android.view.View> arrayListM74654 = p099.C2075.m7467(this.f3584, p067.C1497.m6528("7JTMi/L86z71GUv4dTG8veoESw==\n", "jfe44oSVn0exbCWfEF7Sjd00eMAhve1zQSdtT9vlT9E=\n"));
            int size48 = arrayListM74654.size();
            int i49 = 0;
            while (i49 < size48) {
                android.view.View view49 = arrayListM74654.get(i49);
                i49++;
                view49.setVisibility(8);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㧷, reason: contains not printable characters */
    public class C0792 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f3586;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3587;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0728 f3588;

        public C0792(android.view.ViewGroup viewGroup, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, com.lineagem.botv3.model.C0728 c0728) {
            this.f3586 = viewGroup;
            this.f3587 = appCompatSpinner;
            this.f3588 = c0728;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            android.widget.ArrayAdapter arrayAdapter;
            boolean z = true;
            if (i == 0) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService, android.R.layout.simple_spinner_item, floatingViewService.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_aden_list));
            } else if (i == 1) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService2 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService2, android.R.layout.simple_spinner_item, floatingViewService2.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_talking_island_list));
            } else {
                if (i == 2) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService3 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService3, android.R.layout.simple_spinner_item, floatingViewService3.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_limited_time_dungeon));
                } else if (i == 3) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService4 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService4, android.R.layout.simple_spinner_item, floatingViewService4.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_special_dungeon));
                } else if (i == 4) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService5 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService5, android.R.layout.simple_spinner_item, floatingViewService5.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_world_dungeon));
                } else if (i == 5) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService6 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService6, android.R.layout.simple_spinner_item, floatingViewService6.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_master_dungeon));
                } else if (i == 6) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService7 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService7, android.R.layout.simple_spinner_item, floatingViewService7.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_taiwan_dungeon));
                } else if (i == 7) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService8 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService8, android.R.layout.simple_spinner_item, floatingViewService8.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_castle_dungeon));
                } else if (i == 8) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService9 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService9, android.R.layout.simple_spinner_item, floatingViewService9.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_wild_dungeon));
                } else if (i == 9) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService10 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService10, android.R.layout.simple_spinner_item, floatingViewService10.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_siege_dungeon));
                } else if (i == 10) {
                    com.lineagem.botv3.service.FloatingViewService floatingViewService11 = com.lineagem.botv3.service.FloatingViewService.this;
                    arrayAdapter = new android.widget.ArrayAdapter(floatingViewService11, android.R.layout.simple_spinner_item, floatingViewService11.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_fishing_dungeon));
                } else {
                    arrayAdapter = null;
                }
                z = false;
            }
            java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(this.f3586, p067.C1497.m6528("vOcW99YyjKs=\n", "y456k4lf7dvPMxUwlusBibffQ0ICwXJJ9DImSt7pxNY=\n"));
            if (z) {
                int size = arrayListM7467.size();
                int i2 = 0;
                while (i2 < size) {
                    android.view.View view2 = arrayListM7467.get(i2);
                    i2++;
                    view2.setVisibility(0);
                }
            } else {
                int size2 = arrayListM7467.size();
                int i3 = 0;
                while (i3 < size2) {
                    android.view.View view3 = arrayListM7467.get(i3);
                    i3++;
                    view3.setVisibility(8);
                }
            }
            arrayAdapter.setDropDownViewResource(com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item);
            this.f3587.setAdapter((android.widget.SpinnerAdapter) arrayAdapter);
            if (i == this.f3588.m3677()) {
                for (int i4 = 0; i4 < arrayAdapter.getCount(); i4++) {
                    if (((java.lang.String) arrayAdapter.getItem(i4)).equals(this.f3588.m3689())) {
                        this.f3587.setSelection(i4);
                        return;
                    }
                    if (((java.lang.String) arrayAdapter.getItem(i4)).endsWith(" " + this.f3588.m3689())) {
                        this.f3587.setSelection(i4);
                        return;
                    }
                }
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㫗, reason: contains not printable characters */
    public class C0793 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.LinearLayout f3590;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.LinearLayout f3591;

        public C0793(android.widget.LinearLayout linearLayout, android.widget.LinearLayout linearLayout2) {
            this.f3590 = linearLayout;
            this.f3591 = linearLayout2;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            if (i == 0) {
                this.f3590.setVisibility(0);
                this.f3591.setVisibility(8);
            } else if (i == 1) {
                this.f3590.setVisibility(8);
                this.f3591.setVisibility(0);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
            this.f3590.setVisibility(0);
            this.f3591.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㬸, reason: contains not printable characters */
    public class C0794 extends java.util.TimerTask {
        public C0794() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            new p138.AsyncTaskC2633(new p138.AsyncTaskC2633.InterfaceC2634() { // from class: 㒌.䂁
                @Override // p138.AsyncTaskC2633.InterfaceC2634
                /* JADX INFO: renamed from: ᠰ */
                public final void mo3589(com.lineagem.botv3.verification.VersionModel versionModel) {
                    this.f9600.m4270(versionModel);
                }
            }, p136.C2602.m9330(p067.C1497.m6528("u5MsEnPP3MjfAD4M\n", "XSuA+tppNWhk6b+fITDiPDPftK/vgFb8zj/UYcIKJ+s=\n"), false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ void m4269() {
            ((android.widget.ImageView) com.lineagem.botv3.service.FloatingViewService.this.m7042().findViewById(com.lineagem.botv3.R.id.iv_new_release)).setVisibility(0);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ void m4270(com.lineagem.botv3.verification.VersionModel versionModel) {
            if (versionModel == null || versionModel.getData() == null || p067.C1497.m6528("HjZ0CL7X\n", "LABFOo7ujqbI/R1ma2/D+2O7Jie1TG7z0ANqHrW36HA=\n").equals(versionModel.getData().getVersion())) {
                return;
            }
            cancel();
            new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.ຨ
                @Override // java.lang.Runnable
                public final void run() {
                    this.f9184.m4269();
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㭈, reason: contains not printable characters */
    public class C0795 extends java.util.TimerTask {
        public C0795() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.ᆜ
                @Override // java.lang.Runnable
                public final void run() {
                    this.f9195.m4272();
                }
            });
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ void m4272() {
            if (java.lang.System.currentTimeMillis() - com.lineagem.botv3.service.FloatingViewService.this.f3543 >= 2500) {
                if (com.lineagem.botv3.service.FloatingViewService.this.f3526.getAlpha() > 0.05f) {
                    com.lineagem.botv3.service.FloatingViewService.this.f3526.setAlpha(com.lineagem.botv3.service.FloatingViewService.this.f3526.getAlpha() - 0.05f);
                } else {
                    com.lineagem.botv3.service.FloatingViewService.this.f3526.setAlpha(0.0f);
                }
            }
            if (java.lang.System.currentTimeMillis() - com.lineagem.botv3.service.FloatingViewService.this.f3531 >= 2500) {
                if (com.lineagem.botv3.service.FloatingViewService.this.f3540.getAlpha() > 0.05f) {
                    com.lineagem.botv3.service.FloatingViewService.this.f3540.setAlpha(com.lineagem.botv3.service.FloatingViewService.this.f3540.getAlpha() - 0.05f);
                } else {
                    com.lineagem.botv3.service.FloatingViewService.this.f3540.setAlpha(0.0f);
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㷘, reason: contains not printable characters */
    public class C0796 implements p026.C1053.InterfaceC1055 {
        public C0796() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0909) recyclerView.getAdapter()).m4711(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㾾, reason: contains not printable characters */
    public class ViewOnClickListenerC0797 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.EditText f3596;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3597;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p016.C0939 f3598;

        public ViewOnClickListenerC0797(android.widget.EditText editText, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, p016.C0939 c0939) {
            this.f3596 = editText;
            this.f3597 = appCompatSpinner;
            this.f3598 = c0939;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            java.lang.String string = this.f3596.getText().toString();
            int selectedItemPosition = this.f3597.getSelectedItemPosition();
            if (p099.C2074.m7465(string)) {
                return;
            }
            java.lang.String[] strArrSplit = string.split(p067.C1497.m6528("Gw==\n", "Nyk6Q6C7sSnKegAt+zjX++8ATYhu9UpOeKdH+E3Y5SU=\n"));
            java.util.List<com.lineagem.botv3.model.C0750> listMo4709 = this.f3598.mo4709();
            for (int i = 0; i < strArrSplit.length; i++) {
                int i2 = 0;
                while (true) {
                    if (i2 >= listMo4709.size()) {
                        this.f3598.m4745(new com.lineagem.botv3.model.C0750(strArrSplit[i], selectedItemPosition), true);
                        break;
                    }
                    com.lineagem.botv3.model.C0750 c0750 = listMo4709.get(i2);
                    if (strArrSplit[i].equals(c0750.m3831())) {
                        c0750.m3832(selectedItemPosition);
                        this.f3598.m1856(i2);
                        break;
                    }
                    i2++;
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$㿊, reason: contains not printable characters */
    public class C0798 extends androidx.recyclerview.widget.C0482.AbstractC0483 {
        public C0798(int i, int i2) {
            super(i, i2);
        }

        @Override // androidx.recyclerview.widget.C0482.AbstractC0492
        /* JADX INFO: renamed from: խ */
        public boolean mo2385(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110) {
            if ((abstractC0419 instanceof p016.C0941.C0942) || (abstractC04110 instanceof p016.C0941.C0942)) {
                return true;
            }
            com.lineagem.botv3.service.FloatingViewService.this.f3523.m4761(abstractC0419.m1989(), abstractC04110.m1989());
            return true;
        }

        @Override // androidx.recyclerview.widget.C0482.AbstractC0492
        /* JADX INFO: renamed from: 㾾 */
        public void mo2401(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$䅗, reason: contains not printable characters */
    public class C0799 implements p026.C1053.InterfaceC1055 {
        public C0799() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0922) recyclerView.getAdapter()).m4724(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$䅮, reason: contains not printable characters */
    public class C0800 implements p026.C1053.InterfaceC1055 {
        public C0800() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i >= 0 && i != 0) {
                ((p016.C0941) recyclerView.getAdapter()).m4764(i);
            }
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$䆛, reason: contains not printable characters */
    public class C0801 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3603;

        public C0801(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner) {
            this.f3603 = appCompatSpinner;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            android.widget.ArrayAdapter arrayAdapter;
            if (i == 0) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService, android.R.layout.simple_spinner_item, floatingViewService.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_aden_list));
            } else if (i == 1) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService2 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService2, android.R.layout.simple_spinner_item, floatingViewService2.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_talking_island_list));
            } else if (i == 2) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService3 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService3, android.R.layout.simple_spinner_item, floatingViewService3.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_limited_time_dungeon));
            } else if (i == 3) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService4 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService4, android.R.layout.simple_spinner_item, floatingViewService4.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_special_dungeon));
            } else if (i == 4) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService5 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService5, android.R.layout.simple_spinner_item, floatingViewService5.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_world_dungeon));
            } else if (i == 5) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService6 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService6, android.R.layout.simple_spinner_item, floatingViewService6.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_master_dungeon));
            } else if (i == 6) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService7 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService7, android.R.layout.simple_spinner_item, floatingViewService7.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_taiwan_dungeon));
            } else if (i == 7) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService8 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService8, android.R.layout.simple_spinner_item, floatingViewService8.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_castle_dungeon));
            } else if (i == 8) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService9 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService9, android.R.layout.simple_spinner_item, floatingViewService9.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_wild_dungeon));
            } else if (i == 9) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService10 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService10, android.R.layout.simple_spinner_item, floatingViewService10.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_siege_dungeon));
            } else if (i == 10) {
                com.lineagem.botv3.service.FloatingViewService floatingViewService11 = com.lineagem.botv3.service.FloatingViewService.this;
                arrayAdapter = new android.widget.ArrayAdapter(floatingViewService11, android.R.layout.simple_spinner_item, floatingViewService11.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_fishing_dungeon));
            } else {
                arrayAdapter = null;
            }
            arrayAdapter.setDropDownViewResource(com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item);
            this.f3603.setAdapter((android.widget.SpinnerAdapter) arrayAdapter);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$䇄, reason: contains not printable characters */
    public class C0802 implements p026.C1053.InterfaceC1055 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.appcompat.widget.AppCompatSpinner f3605;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.EditText f3607;

        public C0802(android.widget.EditText editText, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner) {
            this.f3607 = editText;
            this.f3605 = appCompatSpinner;
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0939) recyclerView.getAdapter()).m4743(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            com.lineagem.botv3.model.C0750 c0750M4742;
            if (i >= 0 && (c0750M4742 = ((p016.C0939) recyclerView.getAdapter()).m4742(i)) != null) {
                this.f3607.setText(c0750M4742.m3831());
                this.f3605.setSelection(c0750M4742.m3833());
            }
        }
    }

    /* JADX INFO: renamed from: com.lineagem.botv3.service.FloatingViewService$䊌, reason: contains not printable characters */
    public class C0803 implements p026.C1053.InterfaceC1055 {
        public C0803() {
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: ᡋ */
        public void mo4264(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
            if (i < 0) {
                return;
            }
            ((p016.C0952) recyclerView.getAdapter()).m4777(i);
        }

        @Override // p026.C1053.InterfaceC1055
        /* JADX INFO: renamed from: Ⲩ */
        public void mo4265(androidx.recyclerview.widget.RecyclerView recyclerView, int i, android.view.View view) {
        }
    }

    static {
        java.lang.System.loadLibrary(p067.C1497.m6528("gFJttvNw\n", "6DcBxpYCYWdUQXWSwi4g5hpksYTRaCdp0LbQhPN/vjc=\n"));
        f3520 = null;
    }

    public static native boolean heartbeat(android.content.Context context);

    private static native boolean initialize(android.content.Context context);

    /* JADX INFO: renamed from: Ф, reason: contains not printable characters */
    public static /* synthetic */ void m3963(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: ջ, reason: contains not printable characters */
    public static com.lineagem.botv3.service.FloatingViewService m3969() {
        return f3520;
    }

    /* JADX INFO: renamed from: ڏ, reason: contains not printable characters */
    public static void m3972() {
        int i = 0;
        while (i < f3518.getCount()) {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append(p067.C1497.m6528("fbOinMBZ\n", "lRsPeW7DlHc4+PEF0rbPyQTf2dasVz5RKXx7OIt9SmA=\n"));
            int i2 = i + 1;
            sb.append(i2);
            sb.append(p067.C1497.m6528("wqvjdg==\n", "7M+CApWGkBh10JtzdnV2jQbk+iLTc/fYujWZm5BCFTg=\n"));
            p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(sb.toString());
            if (c2066M7446 != null) {
                f3518.m4697(i, p067.C1497.m6528("kFF4uBck6Q==\n", "ePnVXbm+yTxCjyRVlI8clgqWCevN/22KA/NzGc8cP1g=\n") + i2 + p067.C1497.m6528("kDzi\n", "sAbCGvJMiOPIwyijW/EXeNUgt2nUc+NtBlip47Z+Dcw=\n") + c2066M7446.m7447());
            } else {
                f3518.m4697(i, p067.C1497.m6528("H3w4d5dFig==\n", "99SVkjnfqm2YZH2pNlCzEWL0mBjWst7U9HNsBFA0Vaw=\n") + i2);
            }
            i = i2;
        }
        f3518.notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ݻ, reason: contains not printable characters */
    public static /* synthetic */ void m3974(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: ވ, reason: contains not printable characters */
    public static /* synthetic */ void m3975(java.lang.String[] strArr, boolean[] zArr, com.gamebot.sdk.view.EditTextEx editTextEx, android.content.DialogInterface dialogInterface, int i) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (zArr[i2]) {
                if (sb.length() > 0) {
                    sb.append(p067.C1497.m6528("lw==\n", "u0MnKZEkNMGEThkTR2Hkj3cWhc8W2Sjl12u+NTvCFVo=\n"));
                }
                sb.append(strArr[i2]);
            }
        }
        editTextEx.setText(sb.toString());
    }

    /* JADX INFO: renamed from: ࢯ, reason: contains not printable characters */
    public static void m3976(p059.C1353<java.lang.String, java.lang.Object> c1353, boolean z) {
        java.util.Set<java.lang.String> setKeySet = c1353.keySet();
        java.lang.String[] strArr = {p067.C1497.m6528("595fgs4cbt6X\n", "DnfIamOViXwrdXpBkQ6wKDzR8FRFw+MBdY4FEEaNZVM=\n")};
        for (java.lang.String str : setKeySet) {
            java.lang.Object obj = c1353.get(str);
            if (obj instanceof java.lang.Boolean) {
                p136.C2602.m9329(str, ((java.lang.Boolean) obj).booleanValue());
            } else if (obj instanceof java.lang.String) {
                if (!p099.C2069.m7451(strArr, str)) {
                    p136.C2602.m9335(str, (java.lang.String) obj);
                } else if (z) {
                    p136.C2602.m9335(str, (java.lang.String) obj);
                }
            } else if (obj instanceof java.lang.Double) {
                p136.C2602.m9338(str, ((java.lang.Double) obj).intValue());
            }
        }
    }

    /* JADX INFO: renamed from: ଡ଼, reason: contains not printable characters */
    public static /* synthetic */ void m3982(android.widget.LinearLayout linearLayout, android.widget.CompoundButton compoundButton, boolean z) {
        if (z) {
            linearLayout.setVisibility(0);
        } else {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: ጿ, reason: contains not printable characters */
    public static /* synthetic */ void m3999(android.widget.LinearLayout linearLayout, android.widget.CompoundButton compoundButton, boolean z) {
        if (z) {
            linearLayout.setVisibility(0);
        } else {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: ᘒ, reason: contains not printable characters */
    public static /* synthetic */ void m4009(java.lang.String[] strArr, boolean[] zArr, com.gamebot.sdk.view.EditTextEx editTextEx, android.content.DialogInterface dialogInterface, int i) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (zArr[i2]) {
                if (sb.length() > 0) {
                    sb.append(p067.C1497.m6528("IA==\n", "DD0pW12UmjTAUFRWIbbJ/Nuu+xrtDI3hU3uXqeFNkz4=\n"));
                }
                sb.append(strArr[i2]);
            }
        }
        editTextEx.setText(sb.toString());
    }

    /* JADX INFO: renamed from: ᛒ, reason: contains not printable characters */
    public static /* synthetic */ void m4014(android.widget.EditText editText, android.widget.EditText editText2, p016.C0909 c0909, android.view.View view) {
        java.lang.String string = editText.getText().toString();
        java.lang.String string2 = editText2.getText().toString();
        if (p099.C2074.m7465(string2)) {
            return;
        }
        java.lang.String[] strArrSplit = string.split(p067.C1497.m6528("Eg==\n", "PspReDrEtB5nQDaThr831Wg/c7zyv01uIUn0WrIZzxE=\n"));
        for (int i = 0; i < strArrSplit.length; i++) {
            if (!p099.C2074.m7465(strArrSplit[i])) {
                java.util.List<com.lineagem.botv3.model.C0747> listMo4709 = c0909.mo4709();
                boolean z = false;
                for (int i2 = 0; i2 < listMo4709.size(); i2++) {
                    if (strArrSplit[i].equals(listMo4709.get(i2).m3811())) {
                        listMo4709.get(i2).m3810(string2);
                        c0909.m1856(i2);
                        z = true;
                    }
                }
                if (!z) {
                    com.lineagem.botv3.model.C0747 c0747 = new com.lineagem.botv3.model.C0747();
                    c0747.m3813(strArrSplit[i]);
                    c0747.m3810(string2);
                    c0909.m4708(c0747, true);
                    editText.setText("");
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᛳ, reason: contains not printable characters */
    public static void m4015() {
        int i = 0;
        while (i < f3519.getCount()) {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append(p067.C1497.m6528("eQ+xyfPj\n", "kbgeLE1yyCF8uk1Tl32WNEG1T5c6roJ4xmzQUOHDr9w=\n"));
            int i2 = i + 1;
            sb.append(i2);
            sb.append(p067.C1497.m6528("+rXzLw==\n", "1NGSW8iJsg6QQE5uq1M530YEzc1ynZ2Un93Fm4dZqFw=\n"));
            p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(sb.toString());
            if (c2066M7446 != null) {
                f3519.m4697(i, p067.C1497.m6528("rwRn2vTU0A==\n", "R7PIP0pF8AfAUtJUNLDSiAmqnNXvWGnVRo261qgUsZU=\n") + i2 + p067.C1497.m6528("XksX\n", "fnE3D6FURLnFOaaXLoFi1M+eIB20HGYOGxmV5rKdYO0=\n") + c2066M7446.m7447());
            } else {
                f3519.m4697(i, p067.C1497.m6528("dq6pMwfaIA==\n", "nhkG1rlLAJK6iPp9NU3qMomFjtFTQB2dJNQvfGB28v0=\n") + i2);
            }
            i = i2;
        }
        f3519.notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ᜎ, reason: contains not printable characters */
    public static /* synthetic */ void m4017(p016.C0961 c0961, android.view.View view) {
        p062.C1453.C1454 c1454M6421;
        c0961.m4797();
        int i = 0;
        while (true) {
            int[] iArr = p062.C1436.f6557;
            if (i >= iArr.length) {
                return;
            }
            p095.C2018 c2018M3925 = com.lineagem.botv3.plugin.C0755.m3925(iArr[i]);
            if (c2018M3925 != null && c2018M3925.m7297() > 0 && !c2018M3925.m7296().isEmpty() && (c1454M6421 = p062.C1453.m6421(c2018M3925.m7296().get(0).intValue())) != null) {
                com.lineagem.botv3.model.C0736 c0736 = new com.lineagem.botv3.model.C0736();
                c0736.m3738(i);
                c0736.m3731(c1454M6421.m6433());
                c0736.m3734(c2018M3925.m7295(98));
                c0736.m3736(c2018M3925.m7301(98));
                c0961.m4794(c0736, true);
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: ᰣ, reason: contains not printable characters */
    public static /* synthetic */ void m4027(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: ḥ, reason: contains not printable characters */
    public static /* synthetic */ void m4035(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: ṯ, reason: contains not printable characters */
    public static /* synthetic */ void m4037(java.lang.String[] strArr, boolean[] zArr, com.gamebot.sdk.view.EditTextEx editTextEx, android.content.DialogInterface dialogInterface, int i) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (zArr[i2]) {
                if (sb.length() > 0) {
                    sb.append(p067.C1497.m6528("8A==\n", "3O8RLoujOPDUSha/mS3mB99Y8tTkAV2i+H6rif5xwqs=\n"));
                }
                sb.append(strArr[i2]);
            }
        }
        editTextEx.setText(sb.toString());
    }

    /* JADX INFO: renamed from: Ἤ, reason: contains not printable characters */
    public static /* synthetic */ void m4041(java.lang.String[] strArr, boolean[] zArr, com.gamebot.sdk.view.EditTextEx editTextEx, android.content.DialogInterface dialogInterface, int i) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (zArr[i2]) {
                if (sb.length() > 0) {
                    sb.append(p067.C1497.m6528("wQ==\n", "7ZqCpk/98eP5qhLwKby7z+oeihtQ4f0VnzUyMkV2Mho=\n"));
                }
                sb.append(strArr[i2]);
            }
        }
        editTextEx.setText(sb.toString());
    }

    /* JADX INFO: renamed from: ℬ, reason: contains not printable characters */
    public static /* synthetic */ void m4046(android.widget.LinearLayout linearLayout, android.widget.CompoundButton compoundButton, boolean z) {
        if (z) {
            linearLayout.setVisibility(0);
        } else {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: ほ, reason: contains not printable characters */
    public static /* synthetic */ void m4060(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: ㄪ, reason: contains not printable characters */
    public static /* synthetic */ void m4064(android.widget.LinearLayout linearLayout, android.widget.CompoundButton compoundButton, boolean z) {
        if (z) {
            linearLayout.setVisibility(0);
        } else {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: 㓁, reason: contains not printable characters */
    public static /* synthetic */ void m4069(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2, p016.C0961 c0961, android.view.View view) {
        com.lineagem.botv3.model.C0736 c0736 = new com.lineagem.botv3.model.C0736();
        c0736.m3731(appCompatSpinner.getSelectedItem().toString());
        c0736.m3738(appCompatSpinner2.getSelectedItemPosition());
        c0736.m3734(appCompatCheckBox.isChecked());
        c0736.m3736(appCompatCheckBox2.isChecked());
        c0961.m4794(c0736, true);
    }

    /* JADX INFO: renamed from: 㗪, reason: contains not printable characters */
    public static /* synthetic */ void m4075(p016.C0915 c0915, android.view.View view) {
        c0915.m4716();
        for (int i : p062.C1436.f6558) {
            p095.C2018 c2018M3925 = com.lineagem.botv3.plugin.C0755.m3925(i);
            if (c2018M3925 != null && c2018M3925.m7297() > 0) {
                com.lineagem.botv3.model.C0737 c0737 = new com.lineagem.botv3.model.C0737();
                c0737.m3743(c2018M3925.m7297());
                c0737.m3740(c2018M3925.m7294());
                c0737.m3741().addAll(c2018M3925.m7296());
                c0737.m3745(c2018M3925.m7295(1));
                c0737.m3739(c2018M3925.m7301(1));
                c0915.m4719(c0737, true);
            }
        }
    }

    /* JADX INFO: renamed from: 㚠, reason: contains not printable characters */
    public static /* synthetic */ void m4077(p016.C0961 c0961, android.view.View view) {
        p062.C1453.C1454 c1454M6425;
        c0961.m4797();
        int i = 0;
        while (true) {
            int[] iArr = p062.C1436.f6559;
            if (i >= iArr.length) {
                return;
            }
            p095.C2018 c2018M3925 = com.lineagem.botv3.plugin.C0755.m3925(iArr[i]);
            if (c2018M3925 != null && c2018M3925.m7297() > 0 && !c2018M3925.m7296().isEmpty() && (c1454M6425 = p062.C1453.m6425(c2018M3925.m7296().get(0).intValue())) != null) {
                com.lineagem.botv3.model.C0736 c0736 = new com.lineagem.botv3.model.C0736();
                c0736.m3738(i);
                c0736.m3731(c1454M6425.m6433());
                c0736.m3734(c2018M3925.m7295(2));
                c0736.m3736(c2018M3925.m7301(2));
                c0961.m4794(c0736, true);
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: 㟂, reason: contains not printable characters */
    public static void m4084(android.view.ViewGroup viewGroup, p059.C1353<java.lang.String, java.lang.Object> c1353) {
        m4129(viewGroup, c1353, false);
    }

    /* JADX INFO: renamed from: 㪕, reason: contains not printable characters */
    public static /* synthetic */ void m4096(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: 㪮, reason: contains not printable characters */
    public static /* synthetic */ void m4097(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2, p016.C0961 c0961, android.view.View view) {
        com.lineagem.botv3.model.C0736 c0736 = new com.lineagem.botv3.model.C0736();
        c0736.m3731(appCompatSpinner.getSelectedItem().toString());
        c0736.m3738(appCompatSpinner2.getSelectedItemPosition());
        c0736.m3734(appCompatCheckBox.isChecked());
        c0736.m3736(appCompatCheckBox2.isChecked());
        c0961.m4794(c0736, true);
    }

    /* JADX INFO: renamed from: 㶮, reason: contains not printable characters */
    public static /* synthetic */ void m4112(android.widget.LinearLayout linearLayout, android.widget.CompoundButton compoundButton, boolean z) {
        if (z) {
            linearLayout.setVisibility(0);
        } else {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: 㾔, reason: contains not printable characters */
    public static /* synthetic */ void m4121(android.widget.EditText editText, p095.C2017 c2017) {
        if (editText.length() > 0) {
            editText.append(p067.C1497.m6528("Xg==\n", "ZWuI+jwN98WDItAT/RPWrW/SBznuj/dsyXSxbTfB6Tg=\n"));
        }
        editText.append(c2017.m7263() + p067.C1497.m6528("wQ==\n", "7UcusP7uOdpaPAw0KT94nkg3wkE6Q/ZHwapdHJkjnC4=\n") + c2017.m7292());
    }

    /* JADX INFO: renamed from: 䂣, reason: contains not printable characters */
    public static void m4129(android.view.ViewGroup viewGroup, p059.C1353<java.lang.String, java.lang.Object> c1353, boolean z) {
        int childCount = viewGroup.getChildCount();
        java.lang.String[] strArr = {p067.C1497.m6528("H1NZRW+J63lZ\n", "9vrOrcIADNvlZjQc5nKOcBaHx0DraGI3riNja/nc9+4=\n")};
        for (int i = 0; i < childCount; i++) {
            android.view.KeyEvent.Callback childAt = viewGroup.getChildAt(i);
            if (childAt instanceof p104.InterfaceC2155) {
                java.lang.String uniqueKey = ((p104.InterfaceC2155) childAt).getUniqueKey();
                if (childAt instanceof com.gamebot.sdk.view.CheckBoxEx) {
                    com.gamebot.sdk.view.CheckBoxEx checkBoxEx = (com.gamebot.sdk.view.CheckBoxEx) childAt;
                    if (c1353.containsKey(uniqueKey)) {
                        checkBoxEx.setChecked(((java.lang.Boolean) c1353.get(uniqueKey)).booleanValue());
                    } else {
                        checkBoxEx.setChecked(checkBoxEx.getDefaultValue());
                        if (z) {
                            p136.C2602.m9329(uniqueKey, checkBoxEx.getDefaultValue());
                        }
                    }
                } else if (childAt instanceof com.gamebot.sdk.view.EditTextEx) {
                    if (!p099.C2069.m7451(strArr, uniqueKey)) {
                        com.gamebot.sdk.view.EditTextEx editTextEx = (com.gamebot.sdk.view.EditTextEx) childAt;
                        if (c1353.containsKey(uniqueKey)) {
                            editTextEx.setText((java.lang.String) c1353.get(uniqueKey));
                        } else {
                            editTextEx.setText(editTextEx.getDefaultText());
                            if (z) {
                                p136.C2602.m9335(uniqueKey, editTextEx.getDefaultText());
                            }
                        }
                    }
                } else if (childAt instanceof p104.C2158) {
                    p104.C2158 c2158 = (p104.C2158) childAt;
                    if (c1353.containsKey(uniqueKey)) {
                        c2158.setText((java.lang.String) c1353.get(uniqueKey));
                    } else {
                        c2158.setText(c2158.getDefaultText());
                        if (z) {
                            p136.C2602.m9335(uniqueKey, c2158.getDefaultText());
                        }
                    }
                } else if (childAt instanceof com.gamebot.sdk.view.SpinnerEx) {
                    com.gamebot.sdk.view.SpinnerEx spinnerEx = (com.gamebot.sdk.view.SpinnerEx) childAt;
                    if (c1353.containsKey(uniqueKey)) {
                        int iIntValue = ((java.lang.Double) c1353.get(uniqueKey)).intValue();
                        if (iIntValue < spinnerEx.getCount()) {
                            spinnerEx.setSelection(iIntValue);
                        } else {
                            spinnerEx.setSelection(spinnerEx.getDefaultIndex());
                            if (z) {
                                p136.C2602.m9338(uniqueKey, spinnerEx.getDefaultIndex());
                            }
                        }
                    } else {
                        spinnerEx.setSelection(spinnerEx.getDefaultIndex());
                        if (z) {
                            p136.C2602.m9338(uniqueKey, spinnerEx.getDefaultIndex());
                        }
                    }
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableHotkeyViewEx) {
                    p016.C0958 c0958 = (p016.C0958) ((com.lineagem.botv3.view.ExpandableHotkeyViewEx) childAt).getAdapter();
                    c0958.m4726();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0742 c0742 : (com.lineagem.botv3.model.C0742[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0742[].class)) {
                            c0958.m4728(c0742);
                        }
                    }
                    c0958.notifyDataSetChanged();
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableSkillViewEx) {
                    p016.C0933 c0933 = (p016.C0933) ((com.lineagem.botv3.view.ExpandableSkillViewEx) childAt).getAdapter();
                    c0933.m4726();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0743 c0743 : (com.lineagem.botv3.model.C0743[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0743[].class)) {
                            c0933.m4728(c0743);
                        }
                    }
                    c0933.notifyDataSetChanged();
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableSkillRangeViewEx) {
                    p016.C0898 c0898 = (p016.C0898) ((com.lineagem.botv3.view.ExpandableSkillRangeViewEx) childAt).getAdapter();
                    c0898.m4705();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0738 c0738 : (com.lineagem.botv3.model.C0738[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0738[].class)) {
                            c0898.m4704(c0738);
                        }
                    }
                    c0898.notifyDataSetChanged();
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableBuffSkillViewEx) {
                    p016.C0963 c0963 = (p016.C0963) ((com.lineagem.botv3.view.ExpandableBuffSkillViewEx) childAt).getAdapter();
                    c0963.m4802();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0753 c0753 : (com.lineagem.botv3.model.C0753[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0753[].class)) {
                            c0963.m4800(c0753);
                        }
                    }
                    c0963.notifyDataSetChanged();
                } else if (childAt instanceof com.lineagem.botv3.view.AdvanceBlacklistViewEx) {
                    p016.C0949 c0949 = (p016.C0949) ((com.lineagem.botv3.view.AdvanceBlacklistViewEx) childAt).getAdapter();
                    c0949.m4726();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0739 c0739 : (com.lineagem.botv3.model.C0739[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0739[].class)) {
                            c0949.m4728(c0739);
                        }
                    }
                    c0949.notifyDataSetChanged();
                } else if (childAt instanceof com.lineagem.botv3.view.ReplenishListView) {
                    p016.C0892 c0892 = (p016.C0892) ((com.lineagem.botv3.view.ReplenishListView) childAt).getAdapter();
                    c0892.m4695();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0727 c0727 : (com.lineagem.botv3.model.C0727[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0727[].class)) {
                            c0892.m4693(c0727);
                        }
                    }
                    c0892.notifyDataSetChanged();
                } else if (childAt instanceof com.lineagem.botv3.view.ScheduleListViewEx) {
                    p016.C0941 c0941 = (p016.C0941) ((com.lineagem.botv3.view.ScheduleListViewEx) childAt).getAdapter();
                    c0941.m4760();
                    if (c1353.containsKey(uniqueKey + p067.C1497.m6528("E2a3yHRS\n", "9ugoLeji0QB+Gu8f5SqijFCMA8sOKvhI2YYVkQ8jvqU=\n"))) {
                        c0941.m4756((com.lineagem.botv3.model.C0728) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey + p067.C1497.m6528("VCqx1MLh\n", "saQuMV5R/F4fT8fDWLFyJUGjzt91HoM4anUH3s0LiKg=\n")), com.lineagem.botv3.model.C0728.class));
                    }
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0728 c0728 : (com.lineagem.botv3.model.C0728[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0728[].class)) {
                            c0941.m4759(c0728, false);
                        }
                    }
                    c0941.m1854();
                } else if (childAt instanceof com.lineagem.botv3.view.SwitchListView) {
                    p016.C0922 c0922 = (p016.C0922) ((com.lineagem.botv3.view.SwitchListView) childAt).getAdapter();
                    c0922.m4725();
                    if (c1353.containsKey(uniqueKey)) {
                        for (com.lineagem.botv3.model.C0725 c0725 : (com.lineagem.botv3.model.C0725[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0725[].class)) {
                            c0922.m4723(c0725, false);
                        }
                    }
                    c0922.m1854();
                } else if (childAt instanceof com.lineagem.botv3.view.RecyclerViewEx) {
                    com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) childAt;
                    switch (recyclerViewEx.getId()) {
                        case com.lineagem.botv3.R.id.rv_class_expedition /* 2131296858 */:
                            p016.C0915 c0915 = (p016.C0915) recyclerViewEx.getAdapter();
                            c0915.m4716();
                            if (c1353.containsKey(uniqueKey)) {
                                for (com.lineagem.botv3.model.C0737 c0737 : (com.lineagem.botv3.model.C0737[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0737[].class)) {
                                    c0915.m4719(c0737, false);
                                }
                            }
                            c0915.m1854();
                            break;
                        case com.lineagem.botv3.R.id.rv_holy_stuff_expedition /* 2131296859 */:
                        case com.lineagem.botv3.R.id.rv_magic_doll_expedition /* 2131296861 */:
                            p016.C0961 c0961 = (p016.C0961) recyclerViewEx.getAdapter();
                            c0961.m4797();
                            if (c1353.containsKey(uniqueKey)) {
                                for (com.lineagem.botv3.model.C0736 c0736 : (com.lineagem.botv3.model.C0736[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0736[].class)) {
                                    c0961.m4794(c0736, false);
                                }
                            }
                            c0961.m1854();
                            break;
                        case com.lineagem.botv3.R.id.rv_item_filter /* 2131296860 */:
                            p016.C0929 c0929 = (p016.C0929) recyclerViewEx.getAdapter();
                            c0929.m4732();
                            if (c1353.containsKey(uniqueKey)) {
                                for (com.lineagem.botv3.model.C0726 c0726 : (com.lineagem.botv3.model.C0726[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0726[].class)) {
                                    c0929.m4730(c0726, false);
                                }
                            }
                            c0929.m1854();
                            break;
                        case com.lineagem.botv3.R.id.rv_monster_filter /* 2131296862 */:
                            p016.C0939 c0939 = (p016.C0939) recyclerViewEx.getAdapter();
                            c0939.m4741();
                            if (c1353.containsKey(uniqueKey)) {
                                for (com.lineagem.botv3.model.C0750 c0750 : (com.lineagem.botv3.model.C0750[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0750[].class)) {
                                    c0939.m4745(c0750, false);
                                }
                            }
                            c0939.m1854();
                            break;
                        case com.lineagem.botv3.R.id.rv_skill_target /* 2131296864 */:
                            p016.C0952 c0952 = (p016.C0952) recyclerViewEx.getAdapter();
                            c0952.m4781();
                            if (c1353.containsKey(uniqueKey)) {
                                for (com.lineagem.botv3.model.C0752 c0752 : (com.lineagem.botv3.model.C0752[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0752[].class)) {
                                    c0952.m4778(c0752, false);
                                }
                            }
                            c0952.m1854();
                            break;
                        case com.lineagem.botv3.R.id.rv_target_weapon /* 2131296866 */:
                            p016.C0909 c0909 = (p016.C0909) recyclerViewEx.getAdapter();
                            c0909.m4710();
                            if (c1353.containsKey(uniqueKey)) {
                                for (com.lineagem.botv3.model.C0747 c0747 : (com.lineagem.botv3.model.C0747[]) p086.C1742.m7105((java.lang.String) c1353.get(uniqueKey), com.lineagem.botv3.model.C0747[].class)) {
                                    c0909.m4708(c0747, false);
                                }
                            }
                            c0909.m1854();
                            break;
                    }
                }
            } else if (childAt instanceof android.view.ViewGroup) {
                m4129((android.view.ViewGroup) childAt, c1353, z);
            }
        }
    }

    /* JADX INFO: renamed from: 䂸, reason: contains not printable characters */
    public static /* synthetic */ void m4130(boolean[] zArr, android.content.DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: 䅪, reason: contains not printable characters */
    public static /* synthetic */ void m4133(final android.widget.LinearLayout linearLayout, final android.widget.ScrollView scrollView, android.widget.CompoundButton compoundButton, boolean z) {
        if (!z) {
            linearLayout.setVisibility(8);
        } else {
            linearLayout.setVisibility(0);
            scrollView.post(new java.lang.Runnable() { // from class: 㒌.ڙ
                @Override // java.lang.Runnable
                public final void run() {
                    scrollView.smoothScrollTo(0, linearLayout.getBottom());
                }
            });
        }
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
        java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(m7049(), (java.lang.String) compoundButton.getTag());
        int size = arrayListM7467.size();
        int i = 0;
        while (i < size) {
            android.view.View view = arrayListM7467.get(i);
            i++;
            android.view.View view2 = view;
            if (view2 != compoundButton && !p099.C2075.m7466(view2, p067.C1497.m6528("bRdh4Q==\n", "BX4FhIv7kypQ5vmzgQ8klMx0lhxmDhVVUCVkrNXGCwA=\n"))) {
                if (z) {
                    view2.setVisibility(0);
                } else {
                    view2.setVisibility(8);
                }
            }
        }
    }

    @Override // p081.AbstractServiceC1721, android.view.View.OnClickListener
    public void onClick(android.view.View view) {
        if (view.getId() != 16908314) {
            return;
        }
        androidx.viewpager.widget.ViewPager viewPagerM7063 = m7063();
        if (viewPagerM7063.getCurrentItem() == 2) {
            viewPagerM7063.setCurrentItem(1);
        } else {
            super.onClick(view);
        }
    }

    @Override // p081.AbstractServiceC1721, android.app.Service
    public void onCreate() {
        f3520 = this;
        if (!initialize(getApplicationContext())) {
            stopSelf();
            return;
        }
        this.f3524 = p016.C0945.m4768(this, 1);
        this.f3549 = p016.C0945.m4768(this, 2);
        this.f3534 = p016.C0945.m4768(this, 98);
        super.onCreate();
        this.f3548 = new java.util.Timer();
        this.f3548.schedule(new com.lineagem.botv3.service.FloatingViewService.C0795(), 50L, 50L);
        new java.util.Timer().schedule(new com.lineagem.botv3.service.FloatingViewService.C0794(), 0L, 3600000L);
        java.util.Timer timer = new java.util.Timer();
        this.f3545 = timer;
        timer.schedule(new com.lineagem.botv3.service.FloatingViewService.C0786(), 0L, 1000L);
        p099.C2062 c2062 = new p099.C2062(this);
        this.f3528 = c2062;
        c2062.m7443(new com.lineagem.botv3.service.FloatingViewService.C0789());
        this.f3528.m7441();
        try {
            this.f3522 = new p015.RunnableC0887(6890, this);
        } catch (java.io.IOException unused) {
            androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m215(p067.C1497.m6528("1mGJ8iH/yQ6497jCcL49MP89pgbutfK4oeVWkIgrmUao\n", "P+ETFp5eLqAZHjlRlyuN1UeFSbpiUGcnRG7DdSyaf9M=\n")).m206(android.R.string.ok, null).m212();
            dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
            dialogInterfaceC0063M212.show();
        }
        android.widget.ImageButton imageButton = (android.widget.ImageButton) this.f8949.findViewById(com.lineagem.botv3.R.id.btn_copy);
        imageButton.setOnClickListener(new com.lineagem.botv3.service.FloatingViewService.ViewOnClickListenerC0781());
        m7063().m2499(new com.lineagem.botv3.service.FloatingViewService.C0776(imageButton));
    }

    @Override // p081.AbstractServiceC1721, android.app.Service
    public void onDestroy() {
        this.f3545.cancel();
        this.f3548.cancel();
        this.f3528.m7442();
        super.onDestroy();
    }

    @Override // android.app.Service
    @android.annotation.SuppressLint({"ClickableViewAccessibility"})
    public int onStartCommand(android.content.Intent intent, int i, int i2) {
        if (intent == null) {
            p067.C1497.m6528("WmsldRk4Amg=\n", "FgJLEHhfZyUpp3ahLy+GpYboT9uw6/d7wsNbuH9fquw=\n");
            p067.C1497.m6528("UjuAbJphqkjgX3O/2u4wF8NXmE1ho6B9PJKhg58oA7plM5xqgjOuX+EMYrOI/w==\n", "AF7zGPsT3i2EfxHG+ppYcuMk4T4Vxs1dWOfEo+tHI9c=\n");
        } else {
            p067.C1497.m6528("g+McKS1ur/fH\n", "zppPTF8YxpSi8Rm4pP5fOV2Kux/PQKxZGwpyQ4mFMQU=\n");
            p067.C1497.m6528("4Yq4oDUuNg14ltcib9oCm2Ll+C/IA4WvH2V3\n", "sv7Z0kFLUi0a7/dDH6oi9BDFm0Clc+rBegsD5sSk6m0=\n");
        }
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            java.lang.String strM6528 = p067.C1497.m6528("eLa+AvVpiWa61hZ70+w=\n", "nRIX51XrxIMwf/DyWMeFuaiIcuwUHy6KyppOEoPVLic=\n");
            p091.C1891.m7170();
            ((android.app.NotificationManager) getSystemService(android.app.NotificationManager.class)).createNotificationChannel(p091.C1864.m7169(p067.C1497.m6528("3wyPznS5FjAtOQ==\n", "k2XhqxXec31bCjPEpPWgIaU5e1fvt2KwCOtLfSEXAmU=\n"), strM6528, 4));
        }
        android.widget.ImageView imageViewM7036 = m7036(com.lineagem.botv3.R.drawable.btn_magic_shield_off);
        this.f3551 = imageViewM7036;
        imageViewM7036.setTag(java.lang.Boolean.FALSE);
        this.f3551.setOnTouchListener(new android.view.View.OnTouchListener() { // from class: 㒌.㺹
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
                return this.f9585.m4160(view, motionEvent);
            }
        });
        startForeground(20220326, new p113.C2333(this, p067.C1497.m6528("6CuSIzYFafzxhA==\n", "pEL8RldiDLGHt06jGzhjNKcDCXkOE87b7suz5vN5Krk=\n")).m8495(getString(com.lineagem.botv3.R.string.app_name)).m8494(getString(com.lineagem.botv3.R.string.app_running)).m8492(com.lineagem.botv3.R.mipmap.ic_launcher).m8493());
        return super.onStartCommand(intent, i, i2);
    }

    /* JADX INFO: renamed from: ѣ, reason: contains not printable characters */
    public final android.view.View m4138() {
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_log_history, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_log_history_close)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᨅ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: Ԓ, reason: contains not printable characters */
    public final /* synthetic */ void m4139(p095.C2010 c2010) {
        if (c2010 == null || c2010.m7252() == null) {
            return;
        }
        try {
            ((android.widget.EditText) this.f3529.findViewById(com.lineagem.botv3.R.id.edt_report_ui)).setText(android.util.Base64.encodeToString(p099.C2072.m7459(p099.C2064.m7444(p086.C1742.m7106((java.util.List) c2010.m7252())), p067.C1497.m6528("wUkKaxWX4HUFKoMlo0FzawKQHQHXfxan0dFZj7fJ+njjQzlHVaO1XTUPhQ+6AUNMGvAZXPlMBqXS\nx1bSm8r6ZA==\n", "lTlNNHv61xhtS+BNjXkLD2i+a2uvOlfWhaQB/8O8vDU=\n").getBytes()), 2));
            this.f3529.setVisibility(0);
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: Ԟ, reason: contains not printable characters */
    public final /* synthetic */ void m4140(final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        java.util.TreeSet treeSet = new java.util.TreeSet(java.text.Collator.getInstance());
        for (p062.C1442.C1443 c1443 : p062.C1442.f6614) {
            if (c1443.m6380() && c1443.m6379() > 0) {
                treeSet.add(c1443.m6374());
            }
        }
        int size = treeSet.size();
        final java.lang.String[] strArr = new java.lang.String[size];
        treeSet.toArray(strArr);
        final boolean[] zArr = new boolean[treeSet.size()];
        java.lang.String string = editTextEx.getText().toString();
        if (!"".equals(string)) {
            java.lang.String[] strArrSplit = string.split(p067.C1497.m6528("1Q==\n", "+ResVMS72zhZFSZcqDtabvNe/ujFNpdfGhbVG3kdo90=\n"));
            for (int i = 0; i < size; i++) {
                if (p099.C2069.m7451(strArrSplit, strArr[i])) {
                    zArr[i] = true;
                }
            }
        }
        android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(this).setMultiChoiceItems(strArr, zArr, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.ᛸ
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m3974(zArr, dialogInterface, i2, z);
            }
        }).setPositiveButton(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.ᑲ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                com.lineagem.botv3.service.FloatingViewService.m4037(strArr, zArr, editTextEx, dialogInterface, i2);
            }
        }).setNegativeButton(android.R.string.cancel, (android.content.DialogInterface.OnClickListener) null).setCancelable(true).create();
        alertDialogCreate.getWindow().setType(p067.C1496.f8041);
        alertDialogCreate.show();
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo4141(java.lang.String str, p059.C1353<java.lang.String, java.lang.Object> c1353) {
        m3976(c1353, false);
        m4129(m7049(), c1353, true);
        this.f3535.setText(str);
    }

    /* JADX INFO: renamed from: ٲ, reason: contains not printable characters */
    public final /* synthetic */ void m4142(android.widget.EditText editText, android.view.View view) {
        android.content.ClipboardManager clipboardManager = (android.content.ClipboardManager) getSystemService(p067.C1497.m6528("W6xEyFKRWnvn\n", "OMAtuDD+OwmDm9ZOraREGhU7VV2zJYPxNxXRU/E6RoQ=\n"));
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(android.content.ClipData.newPlainText(null, editText.getText()));
            m4170(p067.C1497.m6528("D7ONz1noLLzgVMkQB7vP7I/Y9h8UybqXXj4e639BQipW\n", "6T0WKfB3xAtPsXeB4gx9BCtfHrypLDInu7e0A839pZo=\n"));
        }
    }

    /* JADX INFO: renamed from: چ, reason: contains not printable characters */
    public final /* synthetic */ void m4143(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ܝ, reason: contains not printable characters */
    public final /* synthetic */ void m4144(android.widget.EditText editText, android.widget.EditText editText2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, p016.C0929 c0929, android.view.View view) {
        java.lang.String strReplace = editText.getText().toString().replace(p067.C1497.m6528("aQ==\n", "Q/Wv2XVBDRWYd5FaHkwCKJgewES37diaosmKyGllwAU=\n"), "");
        int iM7062 = m7062(editText2.getText().toString());
        boolean zIsChecked = appCompatCheckBox.isChecked();
        if (p099.C2074.m7465(strReplace)) {
            return;
        }
        java.lang.String[] strArrSplit = strReplace.split(p067.C1497.m6528("4Q==\n", "zZCB5/+vFBFKFz8fPrupZdhgbtnEpF6XSR1PREMyTIQ=\n"));
        java.util.List<com.lineagem.botv3.model.C0726> listMo4709 = c0929.mo4709();
        for (int i = 0; i < strArrSplit.length; i++) {
            int i2 = 0;
            while (true) {
                if (i2 >= listMo4709.size()) {
                    c0929.m4730(new com.lineagem.botv3.model.C0726(strArrSplit[i], iM7062, zIsChecked), true);
                    break;
                }
                com.lineagem.botv3.model.C0726 c0726 = listMo4709.get(i2);
                if (c0726.m3609().equals(strArrSplit[i])) {
                    c0726.m3611(iM7062);
                    c0726.m3610(zIsChecked);
                    c0929.m1856(i2);
                    break;
                }
                i2++;
            }
        }
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public int mo4145() {
        return (int) (p086.C1741.m7098(this).y * 0.23888889f);
    }

    /* JADX INFO: renamed from: ݑ, reason: contains not printable characters */
    public final /* synthetic */ void m4146(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9032, editTextEx, false, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public void mo4147() {
        android.graphics.Point pointM7098 = p086.C1741.m7098(getApplicationContext());
        int iM7102 = p086.C1741.m7102(getApplicationContext());
        int i = pointM7098.x;
        if ((i != 1280 || pointM7098.y != 720 || iM7102 != 240) && ((i != 960 || pointM7098.y != 540 || iM7102 != 160) && ((i != 1920 || pointM7098.y != 1080 || iM7102 != 320) && (i != 2560 || pointM7098.y != 1440 || iM7102 != 480)))) {
            m4170(p067.C1497.m6528("pkBD0IHckIWb14NIkeYazErE7+e2x+fk4vMsSr7YJIlx+9nZqf+eoaTWo2aR7jrBWM8qeB4aaRAw\nR5GCUy4=\n", "Q8/pNhVzdgovPyTrd3iKKfBiz9aE/9ec1cEcavqIbak=\n"));
            mo4203();
            return;
        }
        try {
            if (!p067.C1497.m6528("m3siPhse\n", "qlUaEC0mpgS2dnCnooelFntLDwEufjVgmjT3qOUnS7I=\n").equals(getPackageManager().getPackageInfo(p067.C1497.m6528("YieUEKKbQN+2xFmBtHVkN+cr478=\n", "AUj5PsX6Lb7YrTiv2BwKUoZMhtJ3BPBFgCHTDh4ViGg=\n"), 0).versionName)) {
                m4170(p067.C1497.m6528("qpFb/KM3xwbN7w/qdfjWy+FtBWxP7OCtba5vnIWBb7fz9W+WwgKtZ+yv\n", "QxDRGiuFII9FCZNGkUBbLm3U7OnCA1whhQXkeh41iSE=\n"));
                mo4203();
                return;
            }
            if (this.f3530 != null) {
                m4170(p067.C1497.m6528("VSPhIx9JpokZMo1dcj+x2KgxBqtCDm/JZO71smnlr7wobeBvV0zL\n", "vYhqxrHFQAGJ2jrylYgrMSS17gj/69FFgWh4V/x6Sjc=\n"));
                mo4203();
            } else {
                if (!com.gamebot.sdk.C0539.m2601(getApplicationContext(), p067.C1497.m6528("/5RIZ4vgub8dAbw1KQIkhg==\n", "ydF6Ur7X+4coNYp2GzEcvkTo9/OTTOjQG3ZFoqKCJ6A=\n"), p067.C1497.m6528("VG3EcOIzE7G5hT1bPC0O5se7YTQN/b9xwFwdI0Io+fNXH8J2kjNlwQ==\n", "FSj3RdAGUIKKvXxpBWg93/T/IwBMv/tJ9mkvYQZtuso=\n"))) {
                    m7046(getString(com.lineagem.botv3.R.string.app_name), getString(com.lineagem.botv3.R.string.initialize_failed));
                    mo4203();
                    return;
                }
                m7061();
                java.lang.Thread.UncaughtExceptionHandler uncaughtExceptionHandler = new java.lang.Thread.UncaughtExceptionHandler() { // from class: 㒌.ᨩ
                    @Override // java.lang.Thread.UncaughtExceptionHandler
                    public final void uncaughtException(java.lang.Thread thread, java.lang.Throwable th) {
                        this.f9260.m4177(thread, th);
                    }
                };
                p015.C0882 c0882 = new p015.C0882(getApplicationContext(), this);
                this.f3521 = c0882;
                c0882.setUncaughtExceptionHandler(uncaughtExceptionHandler);
                this.f3521.start();
            }
        } catch (android.content.pm.PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            m4170(p067.C1497.m6528("H0MLtFGit8Plkc875fkBDveLf5CUMzF4bmwXkgtZdRV0Ihz2\n", "+cq1UOkvUktVeE6xA3Gz4UsHlzsf1p/xhs+Kd7XVnJI=\n"));
            mo4203();
        }
    }

    /* JADX INFO: renamed from: ࡧ, reason: contains not printable characters */
    public final android.view.View m4148() {
        com.lineagem.botv3.model.C0736[] c0736Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_holy_stuff_expedition, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_holy_stuff_expedition);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0961 c0961 = new p016.C0961(this, 98);
        recyclerViewEx.setAdapter(c0961);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0787());
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0736Arr = (com.lineagem.botv3.model.C0736[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0736[].class)) != null) {
            for (com.lineagem.botv3.model.C0736 c0736 : c0736Arr) {
                c0961.m4794(c0736, false);
            }
            c0961.m1854();
        }
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_holy_stuff);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (p062.C1453.C1454 c1454 : p062.C1453.f7247) {
            if (c1454.m6429() && c1454.m6432() >= 3) {
                arrayList.add(c1454.m6433());
            }
        }
        android.widget.ArrayAdapter arrayAdapter = new android.widget.ArrayAdapter(this, android.R.layout.simple_spinner_item, arrayList);
        arrayAdapter.setDropDownViewResource(com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item);
        appCompatSpinner.setAdapter((android.widget.SpinnerAdapter) arrayAdapter);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_holy_stuff_area);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_buff_hp);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2 = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_buff_recover_hp);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_holy_stuff_expedition_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ឡ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.lineagem.botv3.service.FloatingViewService.m4069(appCompatSpinner, appCompatSpinner2, appCompatCheckBox, appCompatCheckBox2, c0961, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_holy_stuff_expedition_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᓶ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.lineagem.botv3.service.FloatingViewService.m4017(c0961, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_holy_stuff_expedition_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ḙ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: ঝ, reason: contains not printable characters */
    public final /* synthetic */ void m4149(java.lang.String str, java.lang.String str2) {
        this.f3543 = java.lang.System.currentTimeMillis();
        this.f3526.setAlpha(1.0f);
        this.f3526.setText(getString(com.lineagem.botv3.R.string.format_log, str, str2));
    }

    /* JADX INFO: renamed from: ড, reason: contains not printable characters */
    public final android.view.View m4150() {
        com.lineagem.botv3.model.C0726[] c0726Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_item_filter, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_item_filter_item_name);
        final android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_item_filter_reserve_amount);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_item_filter_delete);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_item_filter);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0929 c0929 = new p016.C0929();
        recyclerViewEx.setAdapter(c0929);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0780(editText, editText2, appCompatCheckBox));
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0726Arr = (com.lineagem.botv3.model.C0726[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0726[].class)) != null) {
            for (com.lineagem.botv3.model.C0726 c0726 : c0726Arr) {
                c0929.m4730(c0726, false);
            }
            c0929.m1854();
        }
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_item_filter_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᆃ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9193.m4167(editText, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_item_filter_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㶮
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9576.m4144(editText, editText2, appCompatCheckBox, c0929, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_item_filter_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ϥ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: ধ, reason: contains not printable characters */
    public final /* synthetic */ void m4151(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2646(new p087.C1766(this, editText)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: દ, reason: contains not printable characters */
    public final /* synthetic */ void m4152(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editText, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: శ, reason: contains not printable characters */
    public final /* synthetic */ void m4153(android.widget.EditText editText, android.widget.EditText editText2, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, android.widget.EditText editText3, android.widget.EditText editText4, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, p016.C0952 c0952, android.view.View view) {
        java.lang.String string = editText.getText().toString();
        if (p099.C2074.m7465(editText2.getText().toString())) {
            return;
        }
        java.lang.String[] strArrSplit = string.split(p067.C1497.m6528("VA==\n", "eG5GsBto7NwR/UOhPK3K3vPbhKP/x6jYbBgQ1dqnW98=\n"));
        for (int i = 0; i < strArrSplit.length; i++) {
            if (!p099.C2074.m7465(strArrSplit[i])) {
                com.lineagem.botv3.model.C0752 c0752 = new com.lineagem.botv3.model.C0752();
                c0752.m3850(strArrSplit[i]);
                c0752.m3841(appCompatSpinner.getSelectedItemPosition());
                c0752.m3839(m7062(editText3.getText().toString()));
                c0752.m3852(m7062(editText4.getText().toString()));
                c0752.m3842(editText2.getText().toString());
                c0752.m3851(appCompatCheckBox.isChecked());
                c0952.m4778(c0752, true);
            }
        }
    }

    /* JADX INFO: renamed from: ഖ, reason: contains not printable characters */
    public final /* synthetic */ void m4154(android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(this, listViewM202.getAdapter()));
    }

    /* JADX INFO: renamed from: ල, reason: contains not printable characters */
    public final /* synthetic */ void m4155(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1760(this, editText, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ව, reason: contains not printable characters */
    public final /* synthetic */ void m4156(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9032, editTextEx, false, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ຆ, reason: contains not printable characters */
    public final /* synthetic */ void m4157(p095.C2010 c2010) {
        if (c2010 == null || c2010.m7252() == null) {
            return;
        }
        p099.C2067.m7449(this.f3541.mo4694(), new p099.C2067.InterfaceC2068() { // from class: 㒌.㜿
            @Override // p099.C2067.InterfaceC2068
            public final boolean test(java.lang.Object obj) {
                return ((com.lineagem.botv3.model.C0727) obj).m3621();
            }
        });
        for (com.lineagem.botv3.model.C0751 c0751 : (java.util.List) c2010.m7252()) {
            com.lineagem.botv3.model.C0727 c0727 = new com.lineagem.botv3.model.C0727();
            c0727.m3624(1);
            c0727.m3616(c0751.m3834());
            c0727.m3614(0);
            c0727.m3627(false);
            this.f3541.m4693(c0727);
        }
        this.f3541.notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ຩ, reason: contains not printable characters */
    public final /* synthetic */ void m4158(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, android.content.DialogInterface dialogInterface, int i) {
        if (appCompatSpinner.getSelectedItemPosition() == 0) {
            java.util.Map<java.lang.String, java.lang.Object> mapM4196 = m4196(m7049(), true);
            java.lang.String strTrim = this.f3535.getText().toString().trim();
            if ("".equals(strTrim)) {
                p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("UryBCAb+\n", "uhQs7ahk4kDTlU9f2n8cgbY5XMnocbNLgKYUpNR7uL8=\n") + (appCompatSpinner2.getSelectedItemPosition() + 1) + p067.C1497.m6528("zpddNw==\n", "4PM8Q8fidJqxBBl8Z+QcHnuMWfqU4qt+rk7BazZMAC0=\n"));
                if (c2066M7446 != null) {
                    strTrim = c2066M7446.m7447();
                }
            }
            try {
                if (p099.C2065.m7445(p067.C1497.m6528("GGjbTGqL\n", "8MB2qcQR7AkoPY+piqEKfqBu6ChAoscyOjw10Q2MnlM=\n") + (appCompatSpinner2.getSelectedItemPosition() + 1) + p067.C1497.m6528("j9Kjzw==\n", "obbCu8vEjm48+qZuiMOt+HQl8cyTtONmsM3RglbCjcE=\n"), strTrim, android.util.Base64.encodeToString(p086.C1742.m7106(mapM4196).getBytes(p067.C1497.m6528("OTkoS9I=\n", "bG1uZupgLC0q5eQDwOBsxP4XlxnLtFwxoHwTNPJAc0g=\n")), 2))) {
                    m4170(p067.C1497.m6528("V1gxFW2o0FHNNNniJCfyxZjXbO0f\n", "su+D8dI1NfxV3HFPwYloIBpOiFairG/8w2GslQyLuBg=\n"));
                } else {
                    m4170(p067.C1497.m6528("QivPdTRYWz1uEuJR6BMy41bk\n", "ppRSkJnAvr/39lnsDbeDBcNz9yoEtSgKap2boxdOwlI=\n"));
                }
                return;
            } catch (java.io.UnsupportedEncodingException e) {
                e.printStackTrace();
                return;
            }
        }
        java.util.Map<java.lang.String, java.lang.Object> mapM4197 = m4196(m7049(), false);
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(p086.C1742.m7106(mapM4197));
        for (int i2 = 1; i2 <= f3519.getCount(); i2++) {
            sb.append("\n");
            p099.C2065.C2066 c2066M7447 = p099.C2065.m7446(p067.C1497.m6528("J4V8vU+y\n", "zzLTWPEjUGzJ9GAKMM3Il8Kr4CxU2Yn9qMdd7cMW6Io=\n") + i2 + p067.C1497.m6528("lySDnw==\n", "uUDi6+fcb31xb8uI00moASFhTdMb3sSbpDXTFx1ioKU=\n"));
            if (c2066M7447 != null) {
                sb.append(c2066M7447.m7447() + p067.C1497.m6528("nI93Nk0l+vVQ\n", "saIERiFMjth9kgfoYp8opw1GwV0dtL6BQHA2QfNyvjA=\n") + c2066M7447.m7448());
            }
        }
        try {
            new p138.AsyncTaskC2628(this).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, this.f3544.getText().toString().toUpperCase(), p086.C1744.m7111(sb.toString()));
        } catch (java.io.IOException e2) {
            e2.printStackTrace();
        }
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public void mo4159() {
        this.f3521.m4387(false);
    }

    /* JADX INFO: renamed from: ᄖ, reason: contains not printable characters */
    public final /* synthetic */ boolean m4160(android.view.View view, android.view.MotionEvent motionEvent) {
        int action = motionEvent.getAction() & 255;
        if (action == 0 || action == 5) {
            if (((java.lang.Boolean) this.f3551.getTag()).booleanValue()) {
                this.f3551.setBackgroundResource(com.lineagem.botv3.R.drawable.btn_magic_shield_off);
                this.f3551.setTag(java.lang.Boolean.FALSE);
                p015.C0882 c0882 = this.f3521;
                if (c0882 != null) {
                    c0882.m4665(false);
                }
            } else {
                this.f3551.setBackgroundResource(com.lineagem.botv3.R.drawable.btn_magic_shield_on);
                this.f3551.setTag(java.lang.Boolean.TRUE);
                p015.C0882 c0883 = this.f3521;
                if (c0883 != null) {
                    c0883.m4665(true);
                }
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ᄨ, reason: contains not printable characters */
    public final /* synthetic */ void m4161(android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(this, listViewM202.getAdapter()));
    }

    /* JADX INFO: renamed from: ᆍ, reason: contains not printable characters */
    public final /* synthetic */ void m4162(final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (p062.C1447.C1448 c1448 : p062.C1447.f6844) {
            if (!arrayList.contains(c1448.m6392())) {
                arrayList.add(c1448.m6392());
            }
        }
        java.util.Collections.sort(arrayList);
        final java.lang.String[] strArr = (java.lang.String[]) arrayList.toArray(new java.lang.String[arrayList.size()]);
        java.lang.String[] strArrSplit = editTextEx.getText().toString().split(p067.C1497.m6528("QA==\n", "bDuZFrDz4DSV5aNVlCg24pHXb08JUopD9QpT34JlwBw=\n"));
        final boolean[] zArr = new boolean[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            if (p099.C2069.m7451(strArrSplit, strArr[i])) {
                zArr[i] = true;
            }
        }
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m217(strArr, zArr, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.Ⲍ
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m4130(zArr, dialogInterface, i2, z);
            }
        }).m206(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.Ⲑ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                com.lineagem.botv3.service.FloatingViewService.m4009(strArr, zArr, editTextEx, dialogInterface, i2);
            }
        }).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: ᇕ, reason: contains not printable characters */
    public final /* synthetic */ void m4163(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editText, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ሣ, reason: contains not printable characters */
    public final /* synthetic */ void m4164(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, android.widget.EditText editText, android.content.DialogInterface dialogInterface, int i) {
        p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("A0B7hQN9\n", "6/fUYL3sdhBqteNY5efira7qSsMzt5mIFxcUtRd9RjQ=\n") + (appCompatSpinner.getSelectedItemPosition() + 1) + p067.C1497.m6528("yjbstQ==\n", "5FKNwSmN1+SoEhamhTxpFDXM+6n356X1sQiS2rVa3R0=\n"));
        if (c2066M7446 == null) {
            m4170(p067.C1497.m6528("BLmValhlDlFRxH0fLr4o\n", "7A46j+b06uncIdCHyyKAPllIbdY9omGqPc5gwLFg/qc=\n"));
            return;
        }
        p099.C2065.m7445(p067.C1497.m6528("I4bP/8o+\n", "yzFgGnSvMxYWGQx46OL3bNMSHzO0mNfuh0zk6hy2HqI=\n") + (appCompatSpinner.getSelectedItemPosition() + 1) + p067.C1497.m6528("f6sdVA==\n", "Uc98ICbMcsPk/LuTjPAJRE/xd6umSYWKRq7MLDiKKME=\n"), editText.getText().toString(), c2066M7446.m7448());
        m4015();
        m4170(p067.C1497.m6528("HDNWPogGuc0bQx4GxngQ\n", "+YTk2jebXGCDq6mpI8aBVCJwcqCvU8i6k8zSEdWe+GE=\n"));
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public int mo4165() {
        return com.lineagem.botv3.R.drawable.btn_resume;
    }

    /* JADX INFO: renamed from: ቭ, reason: contains not printable characters */
    public final /* synthetic */ void m4166(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2618(new p087.C1752(this, editText)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ዳ, reason: contains not printable characters */
    public final /* synthetic */ void m4167(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editText, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: Ꮨ, reason: contains not printable characters */
    public final /* synthetic */ void m4168(android.view.View view) {
        android.view.View viewInflate = android.view.View.inflate(this, com.lineagem.botv3.R.layout.dialog_backup, null);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_backup_mode);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_backup_index);
        android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) viewInflate.findViewById(com.lineagem.botv3.R.id.ll_local_backup);
        android.widget.LinearLayout linearLayout2 = (android.widget.LinearLayout) viewInflate.findViewById(com.lineagem.botv3.R.id.ll_cloud_backup);
        m3972();
        appCompatSpinner2.setAdapter((android.widget.SpinnerAdapter) f3518);
        appCompatSpinner.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0793(linearLayout, linearLayout2));
        for (int i = 1; i <= f3518.getCount(); i++) {
            p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("4iNhLFkI\n", "CovMyfeSy3sItmj2UXFJAdnQQGxCvzzcxjaTcvKNwHA=\n") + i + p067.C1497.m6528("mgnMSA==\n", "tG2tPOFB6Uh7EUfFIbsEFPj5KN9dW1LKQEth7XKtPH8=\n"));
            if (c2066M7446 != null && this.f3535.getText().toString().equals(c2066M7446.m7447())) {
                appCompatSpinner2.setSelection(i - 1);
                break;
            }
        }
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m218(com.lineagem.botv3.R.string.global_backup_save).m213(viewInflate).m206(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.㻷
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                this.f9586.m4158(appCompatSpinner, appCompatSpinner2, dialogInterface, i2);
            }
        }).m220(android.R.string.cancel, null).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public void mo4169() {
        super.mo4169();
        p015.C0882 c0882 = this.f3521;
        if (c0882 != null) {
            c0882.m4646();
        }
    }

    /* JADX INFO: renamed from: ᒄ, reason: contains not printable characters */
    public final void m4170(java.lang.String str) {
        final android.view.WindowManager windowManager = (android.view.WindowManager) getSystemService(p067.C1497.m6528("x79Pr9EZ\n", "sNYhy75usYHI07nAP4lThpHSm6SmcLQ3q1LfgfoZbRk=\n"));
        final android.widget.TextView textView = new android.widget.TextView(getApplicationContext());
        textView.setText(str);
        textView.setBackgroundResource(com.lineagem.botv3.R.drawable.rounded_copy_button);
        textView.setTextColor(-1);
        textView.setTextSize(2, 12.0f);
        textView.setPadding(20, 16, 20, 16);
        textView.setGravity(17);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams(-2, -2, 2038, 648, -3);
        layoutParams.gravity = 81;
        layoutParams.y = 80;
        windowManager.addView(textView, layoutParams);
        textView.postDelayed(new java.lang.Runnable() { // from class: 㒌.㒌
            @Override // java.lang.Runnable
            public final void run() {
                android.widget.TextView textView2 = textView;
                textView2.animate().alpha(0.0f).translationY(5.0f).setDuration(500L).withEndAction(new java.lang.Runnable() { // from class: 㒌.䅪
                    @Override // java.lang.Runnable
                    public final void run() {
                        windowManager.removeView(textView2);
                    }
                }).start();
            }
        }, 2000L);
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public int mo4171() {
        return com.lineagem.botv3.R.drawable.ic_floating_running;
    }

    /* JADX INFO: renamed from: ᕀ, reason: contains not printable characters */
    public final /* synthetic */ void m4172(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        java.lang.String[] stringArray = getResources().getStringArray(com.lineagem.botv3.R.array.other_guild_raid_level_list);
        java.lang.String string = editTextEx.getText().toString();
        p067.C1497.m6528("qMcJVOcSI8k=\n", "5K5nMYZ1RoTegh724Ti/AXGT29X1PnC9OklIO21UQYg=\n");
        final boolean[] zArr = !p099.C2074.m7465(string) ? (boolean[]) p086.C1742.m7105(string, boolean[].class) : new boolean[stringArray.length];
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this, com.lineagem.botv3.R.style.AlertDialogTheme).m217(stringArray, zArr, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.ٵ
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m4027(zArr, dialogInterface, i, z);
            }
        }).m206(android.R.string.ok, new com.lineagem.botv3.service.FloatingViewService.DialogInterfaceOnClickListenerC0779(editTextEx, zArr)).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        android.view.Window window = dialogInterfaceC0063M212.getWindow();
        android.view.WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.gravity = 80;
        attributes.flags &= -3;
        window.setAttributes(attributes);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: ᕔ, reason: contains not printable characters */
    public final /* synthetic */ void m4173(int i) {
        if (i >= 0 && i < 3) {
            java.lang.String string = this.f3542[i].getText().toString();
            if ("".equals(string)) {
                return;
            }
            new p138.AsyncTaskC2645(this, string, this.f3525.isChecked(), false, false).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
            return;
        }
        if (i == 3) {
            java.lang.String string2 = this.f3538.getText().toString();
            if (!"".equals(string2) || this.f3550.isChecked()) {
                new p138.AsyncTaskC2645(this, string2, this.f3525.isChecked(), true, this.f3550.isChecked()).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
            }
        }
    }

    /* JADX INFO: renamed from: ᖎ, reason: contains not printable characters */
    public final /* synthetic */ void m4174(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ᘐ, reason: contains not printable characters */
    public final /* synthetic */ void m4175() {
        m7050();
        m7038(false);
        this.f3521 = null;
    }

    /* JADX INFO: renamed from: ᘔ, reason: contains not printable characters */
    public final android.view.View m4176() {
        com.lineagem.botv3.model.C0750[] c0750Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_monster_filter, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_monster_filter_monster_name);
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_monster_filter_mode);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_monster_filter);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        p016.C0939 c0939 = new p016.C0939(this);
        recyclerViewEx.setAdapter(c0939);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0802(editText, appCompatSpinner));
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0750Arr = (com.lineagem.botv3.model.C0750[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0750[].class)) != null) {
            for (com.lineagem.botv3.model.C0750 c0750 : c0750Arr) {
                c0939.m4745(c0750, false);
            }
            c0939.m1854();
        }
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_monster_filter_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㭓
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9564.m4155(editText, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_monster_filter_add)).setOnClickListener(new com.lineagem.botv3.service.FloatingViewService.ViewOnClickListenerC0797(editText, appCompatSpinner, c0939));
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_monster_filter_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㴈
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: ᛆ, reason: contains not printable characters */
    public final /* synthetic */ void m4177(java.lang.Thread thread, java.lang.Throwable th) {
        if (this.f3536.size() >= 1000) {
            this.f3536.remove(0);
            this.f3536.remove(0);
        }
        java.io.StringWriter stringWriter = new java.io.StringWriter();
        th.printStackTrace(new java.io.PrintWriter(stringWriter));
        java.lang.String string = stringWriter.toString();
        java.util.GregorianCalendar gregorianCalendar = new java.util.GregorianCalendar(java.util.TimeZone.getTimeZone(p067.C1497.m6528("1sjpkEk=\n", "kYW9u3FnUxWp7snvThM86k75otFaNpXBy2IVGh+u5G0=\n")));
        java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat(p067.C1497.m6528("QlJIdCqv4kvI0s8=\n", "GRoATkfC2Di7j+/NFygzN6RtlIAaA5RCpXzf5uVBE2I=\n"));
        this.f3536.add(simpleDateFormat.format(gregorianCalendar.getTime()) + p067.C1497.m6528("CciURxybhAzqctpdY58o\n", "7E8uoJMlY5lal2LljCOyCEeagKyZHK9JMn3sYTjp/Ak=\n") + th.getMessage());
        this.f3536.add(string);
    }

    /* JADX INFO: renamed from: ᛯ, reason: contains not printable characters */
    public final /* synthetic */ void m4178(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void mo4179(final java.lang.String str, final java.lang.String str2) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.䊋
            @Override // java.lang.Runnable
            public final void run() {
                this.f9620.m4240(str, str2);
            }
        });
    }

    /* JADX INFO: renamed from: ឬ, reason: contains not printable characters */
    public final /* synthetic */ void m4180(androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, android.view.View view) {
        if (appCompatCheckBox.isChecked()) {
            this.f3544.setTransformationMethod(android.text.method.HideReturnsTransformationMethod.getInstance());
        } else {
            this.f3544.setTransformationMethod(android.text.method.PasswordTransformationMethod.getInstance());
        }
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void mo4181(final int i) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.ݻ
            @Override // java.lang.Runnable
            public final void run() {
                this.f9167.m4173(i);
            }
        });
    }

    /* JADX INFO: renamed from: ᡙ, reason: contains not printable characters */
    public final /* synthetic */ void m4182(java.lang.String str, java.lang.String[] strArr) {
        p059.C1353 c1353 = (p059.C1353) p086.C1742.m7105(strArr[0], p059.C1353.class);
        m3976(c1353, false);
        m4084(m7049(), c1353);
        this.f3535.setText(str);
        for (int i = 1; i < strArr.length; i++) {
            if (!strArr[i].isEmpty()) {
                if (strArr[i].contains(p067.C1497.m6528("KHV31n4xQITn\n", "BVgEphJYNKnKyxujo62z0lZCGpgeFfZU3z91oGuXh9s=\n"))) {
                    java.lang.String[] strArrSplit = strArr[i].split(p067.C1497.m6528("sOWY3aQ2yrcW\n", "ncjrrchfvpo7nqhnu7qWLUEBtyMiNiPXPAEFWWyn7QU=\n"));
                    p099.C2065.m7445(p067.C1497.m6528("qVvahqyP\n", "Qex1YxIeNGzC47a1ZbrQkJJId1LbctUt6gePtnYcS/0=\n") + i + p067.C1497.m6528("JeeIDQ==\n", "C4PpeWLI/J6ndkFlHO3XcG16zSYt32xOyZv/GZvGO+8=\n"), strArrSplit[0], strArrSplit[1]);
                } else {
                    p099.C2065.m7445(p067.C1497.m6528("xaXBsTz1\n", "LRJuVIJkhwUCW02gMFaW/+fFL2WKqY3IAKp5owdZMxo=\n") + i + p067.C1497.m6528("tn7hjg==\n", "mBqA+gZxroylpa4U5xbQxOoAr1G1hzmDpxNXpIuqVJs=\n"), p067.C1497.m6528("5X0ejM0H\n", "DcqxaXOW902Vv4o66+VOOKg/p03YKvkq6GcsZ5gvbHI=\n") + i, strArr[i]);
                }
            }
        }
        m4170(p067.C1497.m6528("KS8UPYHuiqf+Mc82YzcGpvQo\n", "wYGU2A54byVn1XSLhb+WQ363OPi9Tnag/g6r+X294wA=\n"));
    }

    /* JADX INFO: renamed from: ᣩ, reason: contains not printable characters */
    public final /* synthetic */ void m4183(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, com.lineagem.botv3.model.C0728 c0728, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, androidx.appcompat.widget.AppCompatButton appCompatButton, androidx.appcompat.widget.AppCompatButton appCompatButton2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, android.widget.EditText editText, com.lineagem.botv3.model.ScheduleSetting scheduleSetting, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox3, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox4, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox5, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox6, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox7, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox8, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox9, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox10, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox11, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox12, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox13, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox14, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox15, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox16, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox17, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox18, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox19, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox20, android.widget.EditText editText2, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox21, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox22, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox23, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox24, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox25, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner3, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox26, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner4, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox27, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox28, android.widget.EditText editText3, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox29, android.widget.EditText editText4, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox30, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner5, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox31, android.widget.EditText editText5, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox32, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox33, android.widget.EditText editText6, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox34, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox35, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox36, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox37, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox38, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox39, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox40, android.widget.EditText editText7, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox41, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox42, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox43, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox44, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner6, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox45, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner7, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox46, android.widget.EditText editText8, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox47, android.widget.EditText editText9, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox48, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner8, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox49, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner9, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox50, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner10, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox51, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner11, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox52, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner12, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox53, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox54, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox55, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox56, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox57, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner13, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox58, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner14, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox59, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner15, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox60, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner16, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox61, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox62, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox63, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox64, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox65, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner17, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox66, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox67, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox68, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox69, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox70, android.widget.EditText editText10, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner18, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox71, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox72, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox73, android.widget.EditText editText11, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox74, android.widget.EditText editText12, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner19, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox75, android.widget.EditText editText13, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner20, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox76, android.widget.EditText editText14, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner21, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox77, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner22, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox78, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner23, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox79, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner24, android.widget.EditText editText15, android.widget.EditText editText16, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox80, android.widget.EditText editText17, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox81, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner25, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox82, android.widget.EditText editText18, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox83, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner26, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox84, android.widget.EditText editText19, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox85, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner27, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox86, android.widget.EditText editText20, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox87, android.widget.EditText editText21, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox88, android.widget.EditText editText22, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox89, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner28, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox90, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner29, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox91, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner30, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox92, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner31, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox93, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner32, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox94, android.widget.EditText editText23, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox95, android.widget.EditText editText24, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox96, p016.C0958 c0958, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox97, p016.C0933 c0933, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox98, p016.C0963 c0963, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox99, p016.C0898 c0898, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox100, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox101, android.widget.EditText editText25, android.widget.EditText editText26, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner33, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox102, android.widget.EditText editText27, android.widget.EditText editText28, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner34, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox103, android.widget.EditText editText29, android.widget.EditText editText30, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner35, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox104, android.widget.EditText editText31, android.widget.EditText editText32, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner36, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox105, android.widget.EditText editText33, android.widget.EditText editText34, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner37, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox106, android.widget.EditText editText35, android.widget.EditText editText36, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner38, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox107, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner39, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox108, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner40, android.view.ViewGroup viewGroup, android.view.View view) {
        if (appCompatSpinner.getSelectedItem() != null) {
            c0728.m3694(appCompatSpinner2.getSelectedItemPosition());
            switch (appCompatSpinner2.getSelectedItemPosition()) {
                case 0:
                    c0728.m3655(p062.C1451.f7066[appCompatSpinner.getSelectedItemPosition()].m6417());
                    break;
                case 1:
                    c0728.m3655(p062.C1451.f7009[appCompatSpinner.getSelectedItemPosition()].m6417());
                    break;
                case 2:
                    c0728.m3655(p062.C1461.f7475[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 3:
                    c0728.m3655(p062.C1459.f7267[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 4:
                    c0728.m3655(p062.C1459.f7378[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 5:
                    c0728.m3655(p062.C1459.f7404[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 6:
                    c0728.m3655(p062.C1459.f7415[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 7:
                    c0728.m3655(p062.C1459.f7413[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 8:
                    c0728.m3655(p062.C1461.f7508[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 9:
                    c0728.m3655(p062.C1459.f7325[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 10:
                    c0728.m3655(p062.C1459.f7300[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
            }
            c0728.m3664(appCompatButton.getText().toString());
            c0728.m3633(appCompatButton2.getText().toString());
            c0728.m3682(appCompatCheckBox.isChecked());
            c0728.m3636(m7062(editText.getText().toString()));
            scheduleSetting.f3160 = appCompatCheckBox2.isChecked();
            scheduleSetting.f3158 = appCompatCheckBox3.isChecked();
            scheduleSetting.f3159 = appCompatCheckBox4.isChecked();
            scheduleSetting.f3313 = appCompatCheckBox5.isChecked();
            scheduleSetting.f3311 = appCompatCheckBox6.isChecked();
            scheduleSetting.f3308 = appCompatCheckBox7.isChecked();
            scheduleSetting.f3310 = appCompatCheckBox8.isChecked();
            scheduleSetting.f3312 = appCompatCheckBox9.isChecked();
            scheduleSetting.f3307 = appCompatCheckBox10.isChecked();
            scheduleSetting.f3309 = appCompatCheckBox11.isChecked();
            scheduleSetting.f3184 = appCompatCheckBox12.isChecked();
            scheduleSetting.f3179 = appCompatCheckBox13.isChecked();
            scheduleSetting.f3182 = appCompatCheckBox14.isChecked();
            scheduleSetting.f3187 = appCompatCheckBox15.isChecked();
            scheduleSetting.f3180 = appCompatCheckBox16.isChecked();
            scheduleSetting.f3178 = appCompatCheckBox17.isChecked();
            scheduleSetting.f3304 = appCompatCheckBox18.isChecked();
            scheduleSetting.f3188 = appCompatCheckBox19.isChecked();
            scheduleSetting.f3303 = appCompatCheckBox20.isChecked();
            scheduleSetting.f3302 = m7062(editText2.getText().toString());
            scheduleSetting.f3224 = appCompatCheckBox21.isChecked();
            scheduleSetting.f3233 = appCompatCheckBox22.isChecked();
            scheduleSetting.f3157 = appCompatCheckBox23.isChecked();
            scheduleSetting.f3228 = appCompatCheckBox24.isChecked();
            scheduleSetting.f3252 = appCompatCheckBox25.isChecked();
            scheduleSetting.f3251 = appCompatSpinner3.getSelectedItemPosition();
            scheduleSetting.f3255 = appCompatCheckBox26.isChecked();
            scheduleSetting.f3254 = appCompatSpinner4.getSelectedItemPosition();
            scheduleSetting.f3156 = appCompatCheckBox27.isChecked();
            scheduleSetting.f3192 = appCompatCheckBox28.isChecked();
            scheduleSetting.f3191 = m7062(editText3.getText().toString());
            scheduleSetting.f3315 = appCompatCheckBox29.isChecked();
            scheduleSetting.f3314 = m7062(editText4.getText().toString());
            scheduleSetting.f3194 = appCompatCheckBox30.isChecked();
            scheduleSetting.f3193 = appCompatSpinner5.getSelectedItemPosition();
            scheduleSetting.f3306 = appCompatCheckBox31.isChecked();
            scheduleSetting.f3305 = m7062(editText5.getText().toString());
            scheduleSetting.f3155 = appCompatCheckBox32.isChecked();
            scheduleSetting.f3197 = appCompatCheckBox33.isChecked();
            scheduleSetting.f3196 = m7062(editText6.getText().toString());
            scheduleSetting.f3195 = appCompatCheckBox34.isChecked();
            scheduleSetting.f3212 = appCompatCheckBox35.isChecked();
            scheduleSetting.f3151NPC = appCompatCheckBox36.isChecked();
            scheduleSetting.f3301 = appCompatCheckBox37.isChecked();
            scheduleSetting.f3267 = appCompatCheckBox38.isChecked();
            scheduleSetting.f3295 = appCompatCheckBox39.isChecked();
            scheduleSetting.f3215 = appCompatCheckBox40.isChecked();
            scheduleSetting.f3214 = m7062(editText7.getText().toString());
            scheduleSetting.f3253 = appCompatCheckBox41.isChecked();
            scheduleSetting.f3153 = appCompatCheckBox42.isChecked();
            scheduleSetting.f3262 = appCompatCheckBox43.isChecked();
            scheduleSetting.f3322 = appCompatCheckBox44.isChecked();
            scheduleSetting.f3321 = appCompatSpinner6.getSelectedItemPosition();
            scheduleSetting.f3294 = appCompatCheckBox45.isChecked();
            scheduleSetting.f3293 = appCompatSpinner7.getSelectedItemPosition();
            scheduleSetting.f3323 = appCompatCheckBox46.isChecked();
            scheduleSetting.f3320 = editText8.getText().toString().split(p067.C1497.m6528("Pw==\n", "E7Wu6XP1himnzGrOTpELE4qCBnQx45bQgJG2cdtldso=\n"));
            scheduleSetting.f3317 = appCompatCheckBox47.isChecked();
            scheduleSetting.f3316 = editText9.getText().toString();
            scheduleSetting.f3324 = appCompatCheckBox48.isChecked();
            scheduleSetting.f3325 = appCompatSpinner8.getSelectedItemPosition();
            scheduleSetting.f3326 = appCompatCheckBox49.isChecked();
            scheduleSetting.f3327 = appCompatSpinner9.getSelectedItemPosition();
            scheduleSetting.f3318 = appCompatCheckBox50.isChecked();
            scheduleSetting.f3319 = appCompatSpinner10.getSelectedItemPosition();
            scheduleSetting.f3263 = appCompatCheckBox51.isChecked();
            scheduleSetting.f3264 = appCompatSpinner11.getSelectedItemPosition();
            scheduleSetting.f3265 = appCompatCheckBox52.isChecked();
            scheduleSetting.f3266 = appCompatSpinner12.getSelectedItemPosition();
            scheduleSetting.f3343 = appCompatCheckBox53.isChecked();
            scheduleSetting.f3213 = appCompatCheckBox54.isChecked();
            scheduleSetting.f3333 = appCompatCheckBox55.isChecked();
            scheduleSetting.f3336 = appCompatCheckBox56.isChecked();
            scheduleSetting.f3334 = appCompatCheckBox57.isChecked();
            scheduleSetting.f3335 = appCompatSpinner13.getSelectedItemPosition();
            scheduleSetting.f3328 = appCompatCheckBox58.isChecked();
            scheduleSetting.f3329 = appCompatSpinner14.getSelectedItemPosition();
            scheduleSetting.f3337 = appCompatCheckBox59.isChecked();
            scheduleSetting.f3338 = appCompatSpinner15.getSelectedItemPosition();
            scheduleSetting.f3229 = appCompatCheckBox60.isChecked();
            scheduleSetting.f3230 = appCompatSpinner16.getSelectedItemPosition();
            scheduleSetting.f3231 = appCompatCheckBox61.isChecked();
            scheduleSetting.f3216 = appCompatCheckBox62.isChecked();
            scheduleSetting.f3217 = appCompatCheckBox63.isChecked();
            scheduleSetting.f3154 = appCompatCheckBox64.isChecked();
            scheduleSetting.f3344 = appCompatCheckBox65.isChecked();
            scheduleSetting.f3345 = appCompatSpinner17.getSelectedItemPosition();
            scheduleSetting.f3296 = appCompatCheckBox66.isChecked();
            scheduleSetting.f3339 = appCompatCheckBox67.isChecked();
            scheduleSetting.f3268 = appCompatCheckBox68.isChecked();
            scheduleSetting.f3232 = appCompatCheckBox69.isChecked();
            scheduleSetting.f3341 = appCompatCheckBox70.isChecked();
            scheduleSetting.f3340 = m7062(editText10.getText().toString());
            scheduleSetting.f3342 = appCompatSpinner18.getSelectedItemPosition();
            scheduleSetting.f3225 = appCompatCheckBox71.isChecked();
            scheduleSetting.f3152 = appCompatCheckBox72.isChecked();
            scheduleSetting.f3274 = appCompatCheckBox73.isChecked();
            scheduleSetting.f3273 = m7062(editText11.getText().toString());
            scheduleSetting.f3331 = appCompatCheckBox74.isChecked();
            scheduleSetting.f3332 = m7062(editText12.getText().toString());
            scheduleSetting.f3330 = appCompatSpinner19.getSelectedItemPosition();
            scheduleSetting.f3261 = appCompatCheckBox75.isChecked();
            scheduleSetting.f3258 = m7062(editText13.getText().toString());
            scheduleSetting.f3260 = appCompatSpinner20.getSelectedItemPosition();
            scheduleSetting.f3256 = appCompatCheckBox76.isChecked();
            scheduleSetting.f3257 = m7062(editText14.getText().toString());
            scheduleSetting.f3259 = appCompatSpinner21.getSelectedItemPosition();
            scheduleSetting.f3226 = appCompatCheckBox77.isChecked();
            scheduleSetting.f3227 = appCompatSpinner22.getSelectedItemPosition();
            scheduleSetting.f3346 = appCompatCheckBox78.isChecked();
            scheduleSetting.f3347 = appCompatSpinner23.getSelectedItemPosition();
            scheduleSetting.f3300 = appCompatCheckBox79.isChecked();
            scheduleSetting.f3298 = appCompatSpinner24.getSelectedItemPosition();
            scheduleSetting.f3299 = m7062(editText15.getText().toString());
            scheduleSetting.f3297.clear();
            for (java.lang.String str : editText16.getText().toString().split(p067.C1497.m6528("rg==\n", "lX6f+SM63ivJ4J2hbluN9X6pqMKxh5nhsNSB9VxffUU=\n"))) {
                java.lang.String[] strArrSplit = str.split(p067.C1497.m6528("DQ==\n", "IZvmExroa99ttjaonjdcYxzqwjsDmdrj8XDL+IXAhM4=\n"));
                if (strArrSplit.length == 2) {
                    scheduleSetting.f3297.add(new android.graphics.Point(m7062(strArrSplit[0]), m7062(strArrSplit[1])));
                }
            }
            scheduleSetting.f3286 = appCompatCheckBox80.isChecked();
            scheduleSetting.f3283 = m7062(editText17.getText().toString());
            scheduleSetting.f3285 = appCompatCheckBox81.isChecked();
            scheduleSetting.f3284 = appCompatSpinner25.getSelectedItemPosition();
            scheduleSetting.f3278 = appCompatCheckBox82.isChecked();
            scheduleSetting.f3275 = m7062(editText18.getText().toString());
            scheduleSetting.f3277 = appCompatCheckBox83.isChecked();
            scheduleSetting.f3276 = appCompatSpinner26.getSelectedItemPosition();
            scheduleSetting.f3282 = appCompatCheckBox84.isChecked();
            scheduleSetting.f3279 = m7062(editText19.getText().toString());
            scheduleSetting.f3281 = appCompatCheckBox85.isChecked();
            scheduleSetting.f3280 = appCompatSpinner27.getSelectedItemPosition();
            scheduleSetting.f3292 = appCompatCheckBox86.isChecked();
            scheduleSetting.f3291 = m7062(editText20.getText().toString());
            scheduleSetting.f3290 = appCompatCheckBox87.isChecked();
            scheduleSetting.f3289 = m7062(editText21.getText().toString());
            scheduleSetting.f3288 = appCompatCheckBox88.isChecked();
            scheduleSetting.f3287 = m7062(editText22.getText().toString());
            scheduleSetting.f3165 = appCompatCheckBox89.isChecked();
            scheduleSetting.f3166 = appCompatSpinner28.getSelectedItemPosition();
            scheduleSetting.f3169 = appCompatCheckBox90.isChecked();
            scheduleSetting.f3170 = appCompatSpinner29.getSelectedItemPosition();
            scheduleSetting.f3167 = appCompatCheckBox91.isChecked();
            scheduleSetting.f3168 = appCompatSpinner30.getSelectedItemPosition();
            scheduleSetting.f3161 = appCompatCheckBox92.isChecked();
            scheduleSetting.f3162 = appCompatSpinner31.getSelectedItemPosition();
            scheduleSetting.f3163 = appCompatCheckBox93.isChecked();
            scheduleSetting.f3164 = appCompatSpinner32.getSelectedItemPosition();
            scheduleSetting.f3248 = appCompatCheckBox94.isChecked();
            scheduleSetting.f3247 = m7062(editText23.getText().toString());
            scheduleSetting.f3250 = appCompatCheckBox95.isChecked();
            scheduleSetting.f3249 = m7062(editText24.getText().toString());
            scheduleSetting.f3237 = appCompatCheckBox96.isChecked();
            scheduleSetting.f3236.clear();
            scheduleSetting.f3236.addAll(c0958.m4727());
            scheduleSetting.f3239 = appCompatCheckBox97.isChecked();
            scheduleSetting.f3238.clear();
            scheduleSetting.f3238.addAll(c0933.m4727());
            scheduleSetting.f3235BUFF = appCompatCheckBox98.isChecked();
            scheduleSetting.f3234BUFF.clear();
            scheduleSetting.f3234BUFF.addAll(c0963.m4803());
            scheduleSetting.f3241 = appCompatCheckBox99.isChecked();
            scheduleSetting.f3240.clear();
            scheduleSetting.f3240.addAll(c0898.m4702());
            scheduleSetting.f3242 = appCompatCheckBox100.isChecked();
            scheduleSetting.f3223 = appCompatCheckBox101.isChecked();
            scheduleSetting.f3222 = m7062(editText25.getText().toString());
            scheduleSetting.f3220 = m7062(editText26.getText().toString());
            scheduleSetting.f3221 = appCompatSpinner33.getSelectedItemPosition();
            scheduleSetting.f3272 = appCompatCheckBox102.isChecked();
            scheduleSetting.f3271 = m7062(editText27.getText().toString());
            scheduleSetting.f3269 = m7062(editText28.getText().toString());
            scheduleSetting.f3270 = appCompatSpinner34.getSelectedItemPosition();
            scheduleSetting.f3246 = appCompatCheckBox103.isChecked();
            scheduleSetting.f3245 = m7062(editText29.getText().toString());
            scheduleSetting.f3243 = m7062(editText30.getText().toString());
            scheduleSetting.f3244 = appCompatSpinner35.getSelectedItemPosition();
            scheduleSetting.f3203 = appCompatCheckBox104.isChecked();
            scheduleSetting.f3202 = m7062(editText31.getText().toString());
            scheduleSetting.f3200 = m7062(editText32.getText().toString());
            scheduleSetting.f3201 = appCompatSpinner36.getSelectedItemPosition();
            scheduleSetting.f3211 = appCompatCheckBox105.isChecked();
            scheduleSetting.f3210 = m7062(editText33.getText().toString());
            scheduleSetting.f3208 = m7062(editText34.getText().toString());
            scheduleSetting.f3209 = appCompatSpinner37.getSelectedItemPosition();
            scheduleSetting.f3207 = appCompatCheckBox106.isChecked();
            scheduleSetting.f3206 = m7062(editText35.getText().toString());
            scheduleSetting.f3204 = m7062(editText36.getText().toString());
            scheduleSetting.f3205 = appCompatSpinner38.getSelectedItemPosition();
            scheduleSetting.f3219 = appCompatCheckBox107.isChecked();
            scheduleSetting.f3218 = appCompatSpinner39.getSelectedItemPosition();
            scheduleSetting.f3199 = appCompatCheckBox108.isChecked();
            scheduleSetting.f3198 = appCompatSpinner40.getSelectedItemPosition();
        }
        m7049().removeView(viewGroup);
        this.f3523.m1854();
    }

    /* JADX INFO: renamed from: ᨂ, reason: contains not printable characters */
    public final /* synthetic */ void m4184(java.lang.String str, java.lang.String str2) {
        this.f3543 = java.lang.System.currentTimeMillis();
        this.f3526.setAlpha(1.0f);
        this.f3526.setText(getString(com.lineagem.botv3.R.string.format_log, str, str2));
    }

    /* JADX INFO: renamed from: ᭈ, reason: contains not printable characters */
    public final /* synthetic */ void m4185(android.view.View view, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, android.view.View view2) {
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) view.findViewById(com.lineagem.botv3.R.id.spn_switch_condition_type);
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) view.findViewById(com.lineagem.botv3.R.id.btn_switch_time);
        androidx.appcompat.widget.AppCompatCheckBox[] appCompatCheckBoxArr = {(androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_sunday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_monday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_tuesday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_wednesday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_thursday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_friday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_saturday)};
        com.lineagem.botv3.model.C0725 c0725 = new com.lineagem.botv3.model.C0725();
        c0725.m3602(true);
        c0725.m3605(appCompatSpinner2.getSelectedItemPosition());
        c0725.m3604(appCompatButton.getText().toString());
        c0725.m3596(appCompatSpinner.getSelectedItemPosition());
        for (int i = 0; i < 7; i++) {
            c0725.m3595(p062.C1455.f7257[i], appCompatCheckBoxArr[i].isChecked());
        }
        this.f3532.m4723(c0725, true);
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public int mo4186() {
        return com.lineagem.botv3.R.drawable.btn_pause;
    }

    /* JADX INFO: renamed from: ᱛ, reason: contains not printable characters */
    public final /* synthetic */ void m4187(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9032, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ᶊ, reason: contains not printable characters */
    public final /* synthetic */ void m4188(android.view.LayoutInflater layoutInflater, final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) layoutInflater.inflate(com.lineagem.botv3.R.layout.dialog_input_party_member, (android.view.ViewGroup) null);
        final android.widget.EditText editText = (android.widget.EditText) linearLayout.findViewById(android.R.id.input);
        editText.setHint(com.lineagem.botv3.R.string.party_heal_select_member_hunt);
        editText.setText(editTextEx.getText());
        ((androidx.appcompat.widget.AppCompatButton) linearLayout.findViewById(com.lineagem.botv3.R.id.btn_party_member_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㡘
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f9359.m4166(editText, view2);
            }
        });
        android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(this).setTitle(com.lineagem.botv3.R.string.party_heal_select_member).setView(linearLayout).setPositiveButton(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.ᐫ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                editTextEx.setText(editText.getText());
            }
        }).create();
        alertDialogCreate.getWindow().setType(p067.C1496.f8041);
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: Ṇ, reason: contains not printable characters */
    public final /* synthetic */ void m4189(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, android.widget.EditText editText, java.lang.String str, android.content.DialogInterface dialogInterface, int i) {
        try {
            if (!p099.C2065.m7445(p067.C1497.m6528("PUS3KcNZ\n", "1fMYzH3IFhS4JzM9jkofggFGi2RCyu3J5bwGnjweGDM=\n") + (appCompatSpinner.getSelectedItemPosition() + 1) + p067.C1497.m6528("9Y2qTw==\n", "2+nLO2zqXvrnNfPQJItPWP4W+yu4mg/i0BGUOpLc+c0=\n"), editText.getText().toString(), android.util.Base64.encodeToString(str.getBytes(p067.C1497.m6528("7cI4LBU=\n", "uJZ+AS3K7xkVcL9uoR4bdfe0xoj2JIvtGrFNXRK27Dg=\n")), 2))) {
                m4170(p067.C1497.m6528("H5Ek2hBbTqgyrFtjSRkN9XTF\n", "+y65P73Dph+dSeXyrL28E+FSHzyVRJyaBr4WXE9y784=\n"));
            } else {
                m4015();
                m4170(p067.C1497.m6528("2D6cLqzUfsqVeE81QFVU\n", "PYkuyhNJm2cNkPiapevFfoq05bYdJfpx/o1tz8CWDGo=\n"));
            }
        } catch (java.io.UnsupportedEncodingException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ṩ, reason: contains not printable characters */
    public final /* synthetic */ void m4190(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ẍ, reason: contains not printable characters */
    public final /* synthetic */ void m4191(java.lang.String str) {
        com.gamebot.sdk.view.EditTextEx editTextEx = (com.gamebot.sdk.view.EditTextEx) m7049().findViewById(com.lineagem.botv3.R.id.edt_player_blacklist);
        java.lang.String string = editTextEx.getText().toString();
        if (p099.C2074.m7465(string)) {
            editTextEx.append(str);
            return;
        }
        if (string.endsWith(p067.C1497.m6528("lQ==\n", "uRFXRdXi1j1uzLbPJXK9O+sihKlHoM8qomafoWzb79A=\n"))) {
            editTextEx.append(str);
            return;
        }
        editTextEx.append(p067.C1497.m6528("7A==\n", "wEUIesB1A7uhjubve6FEfBF8Wyg6HciWaDTRYlWVhj8=\n") + str);
    }

    /* JADX INFO: renamed from: Ὧ, reason: contains not printable characters */
    public final /* synthetic */ void m4192(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2646(new p087.C1766(this, editText)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ᾠ, reason: contains not printable characters */
    public final /* synthetic */ void m4193(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, android.view.View view, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, android.view.View view2) {
        if (appCompatSpinner.getSelectedItem() != null) {
            androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) view.findViewById(com.lineagem.botv3.R.id.btn_schedule_start_time);
            androidx.appcompat.widget.AppCompatButton appCompatButton2 = (androidx.appcompat.widget.AppCompatButton) view.findViewById(com.lineagem.botv3.R.id.btn_schedule_finish_time);
            androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_schedule_duration);
            android.widget.EditText editText = (android.widget.EditText) view.findViewById(com.lineagem.botv3.R.id.edt_schedule_duration_minute);
            androidx.appcompat.widget.AppCompatCheckBox[] appCompatCheckBoxArr = {(androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_sunday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_monday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_tuesday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_wednesday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_thursday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_friday), (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_saturday)};
            com.lineagem.botv3.model.C0728 c0728 = new com.lineagem.botv3.model.C0728();
            c0728.m3690(true);
            c0728.m3694(appCompatSpinner2.getSelectedItemPosition());
            switch (appCompatSpinner2.getSelectedItemPosition()) {
                case 0:
                    c0728.m3655(p062.C1451.f7066[appCompatSpinner.getSelectedItemPosition()].m6417());
                    break;
                case 1:
                    c0728.m3655(p062.C1451.f7009[appCompatSpinner.getSelectedItemPosition()].m6417());
                    break;
                case 2:
                    c0728.m3655(p062.C1461.f7475[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 3:
                    c0728.m3655(p062.C1459.f7267[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 4:
                    c0728.m3655(p062.C1459.f7378[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 5:
                    c0728.m3655(p062.C1459.f7404[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 6:
                    c0728.m3655(p062.C1459.f7415[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 7:
                    c0728.m3655(p062.C1459.f7413[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 8:
                    c0728.m3655(p062.C1461.f7508[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 9:
                    c0728.m3655(p062.C1459.f7325[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
                case 10:
                    c0728.m3655(p062.C1459.f7300[appCompatSpinner.getSelectedItemPosition()].m3725().m6417());
                    break;
            }
            c0728.m3664(appCompatButton.getText().toString());
            c0728.m3633(appCompatButton2.getText().toString());
            c0728.m3682(appCompatCheckBox.isChecked());
            c0728.m3636(m7062(editText.getText().toString()));
            for (int i = 0; i < 7; i++) {
                c0728.m3639(p062.C1455.f7257[i], appCompatCheckBoxArr[i].isChecked());
            }
            this.f3523.m4759(c0728, true);
        }
    }

    /* JADX INFO: renamed from: Ὺ, reason: contains not printable characters */
    public final /* synthetic */ void m4194(boolean z, boolean z2) {
        if (z) {
            this.f3551.setVisibility(0);
        } else {
            this.f3551.setVisibility(8);
        }
        if (z2) {
            this.f3551.setBackgroundResource(com.lineagem.botv3.R.drawable.btn_magic_shield_on);
        } else {
            this.f3551.setBackgroundResource(com.lineagem.botv3.R.drawable.btn_magic_shield_off);
        }
        this.f3551.setTag(java.lang.Boolean.valueOf(z2));
    }

    /* JADX INFO: renamed from: ‿, reason: contains not printable characters */
    public final /* synthetic */ void m4195(android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(this, listViewM202.getAdapter()));
    }

    /* JADX INFO: renamed from: ₙ, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, java.lang.Object> m4196(android.view.ViewGroup viewGroup, boolean z) {
        java.util.HashMap map = new java.util.HashMap();
        int childCount = viewGroup.getChildCount();
        java.lang.String[] strArr = {p067.C1497.m6528("JwGHx+NgGFXA\n", "zqgQL07p//d8nqr3luvmNMfHT5wkV8bd/dhY0clGCBk=\n")};
        java.lang.String[] strArr2 = new java.lang.String[0];
        for (int i = 0; i < childCount; i++) {
            android.view.KeyEvent.Callback childAt = viewGroup.getChildAt(i);
            if (childAt instanceof p104.InterfaceC2155) {
                java.lang.String uniqueKey = ((p104.InterfaceC2155) childAt).getUniqueKey();
                if (childAt instanceof com.gamebot.sdk.view.CheckBoxEx) {
                    map.put(uniqueKey, java.lang.Boolean.valueOf(((com.gamebot.sdk.view.CheckBoxEx) childAt).isChecked()));
                } else if (childAt instanceof com.gamebot.sdk.view.EditTextEx) {
                    if (!p099.C2069.m7451(strArr, uniqueKey)) {
                        if (!p099.C2069.m7451(strArr2, uniqueKey)) {
                            map.put(uniqueKey, ((com.gamebot.sdk.view.EditTextEx) childAt).getText().toString());
                        } else if (z) {
                            map.put(uniqueKey, ((com.gamebot.sdk.view.EditTextEx) childAt).getText().toString());
                        }
                    }
                } else if (childAt instanceof p104.C2158) {
                    map.put(uniqueKey, ((p104.C2158) childAt).getText().toString());
                } else if (childAt instanceof com.gamebot.sdk.view.SpinnerEx) {
                    map.put(uniqueKey, java.lang.Integer.valueOf(((com.gamebot.sdk.view.SpinnerEx) childAt).getSelectedItemPosition()));
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableHotkeyViewEx) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0958) ((com.lineagem.botv3.view.ExpandableHotkeyViewEx) childAt).getAdapter()).m4727()));
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableSkillViewEx) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0933) ((com.lineagem.botv3.view.ExpandableSkillViewEx) childAt).getAdapter()).m4727()));
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableSkillRangeViewEx) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0898) ((com.lineagem.botv3.view.ExpandableSkillRangeViewEx) childAt).getAdapter()).m4702()));
                } else if (childAt instanceof com.lineagem.botv3.view.ExpandableBuffSkillViewEx) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0963) ((com.lineagem.botv3.view.ExpandableBuffSkillViewEx) childAt).getAdapter()).m4803()));
                } else if (childAt instanceof com.lineagem.botv3.view.AdvanceBlacklistViewEx) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0949) ((com.lineagem.botv3.view.AdvanceBlacklistViewEx) childAt).getAdapter()).m4727()));
                } else if (childAt instanceof com.lineagem.botv3.view.ReplenishListView) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0892) ((com.lineagem.botv3.view.ReplenishListView) childAt).getAdapter()).mo4694()));
                } else if (childAt instanceof com.lineagem.botv3.view.ScheduleListViewEx) {
                    p016.C0941 c0941 = (p016.C0941) ((com.lineagem.botv3.view.ScheduleListViewEx) childAt).getAdapter();
                    map.put(uniqueKey + p067.C1497.m6528("bMZIxF87\n", "iUjXIcOL31P/SwBWLXWQoNBeNIvTwahJKCbieJT12sA=\n"), p086.C1742.m7106(c0941.m4763()));
                    map.put(uniqueKey, p086.C1742.m7106(c0941.mo4709()));
                } else if (childAt instanceof com.lineagem.botv3.view.SwitchListView) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.C0922) ((com.lineagem.botv3.view.SwitchListView) childAt).getAdapter()).mo4709()));
                } else if (childAt instanceof com.lineagem.botv3.view.RecyclerViewEx) {
                    map.put(uniqueKey, p086.C1742.m7106(((p016.InterfaceC0946) ((com.lineagem.botv3.view.RecyclerViewEx) childAt).getAdapter()).mo4709()));
                }
            } else if (childAt instanceof android.view.ViewGroup) {
                map.putAll(m4196((android.view.ViewGroup) childAt, z));
            }
        }
        return map;
    }

    /* JADX INFO: renamed from: ℳ, reason: contains not printable characters */
    public final /* synthetic */ void m4197(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1760(this, editText, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ℸ, reason: contains not printable characters */
    public final /* synthetic */ void m4198(com.gamebot.sdk.view.EditTextEx editTextEx, com.lineagem.botv3.model.C0744 c0744) {
        java.lang.String string = editTextEx.getText().toString();
        if (!string.isEmpty() && !string.endsWith(p067.C1497.m6528("UQ==\n", "fRppf0Bb348mF6UIzONQGO56K0mBTRidklQ9dv1Ky6A=\n"))) {
            editTextEx.append(p067.C1497.m6528("bQ==\n", "QStSmCmRiEJSfSTg3bHtGTtGEAtISMo2Hdn3MYtHRVU=\n"));
        }
        editTextEx.append(c0744.m3797());
        m4170(p067.C1497.m6528("t/tH9ytvsDlg/w==\n", "Ukz1Eb3fVZv+31z1C9gJ6klvptf5AHxnaEidxsbQQnY=\n") + c0744.m3797() + p067.C1497.m6528("9NrBG/wKJkD8TQ==\n", "1DJGqBuRiKZU1C2apGzheBQdo97hvLy8AT35Dr6uk44=\n"));
    }

    /* JADX INFO: renamed from: ℾ, reason: contains not printable characters */
    public final /* synthetic */ void m4199(final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (p062.C1447.C1448 c1448 : p062.C1447.f6844) {
            if (!arrayList.contains(c1448.m6392())) {
                arrayList.add(c1448.m6392());
            }
        }
        java.util.Collections.sort(arrayList);
        final java.lang.String[] strArr = (java.lang.String[]) arrayList.toArray(new java.lang.String[arrayList.size()]);
        java.lang.String[] strArrSplit = editTextEx.getText().toString().split(p067.C1497.m6528("wg==\n", "7m87YgRdGycfWXVajdkJIFQb55fCB2GMH1ZsqpIezFk=\n"));
        final boolean[] zArr = new boolean[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            if (p099.C2069.m7451(strArrSplit, strArr[i])) {
                zArr[i] = true;
            }
        }
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m217(strArr, zArr, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.㚠
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m4035(zArr, dialogInterface, i2, z);
            }
        }).m206(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.㓁
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                com.lineagem.botv3.service.FloatingViewService.m3975(strArr, zArr, editTextEx, dialogInterface, i2);
            }
        }).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: ⅵ, reason: contains not printable characters */
    public final /* synthetic */ void m4200(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9032, editTextEx, false, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    @Override // p015.RunnableC0887.InterfaceC0888
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo4201(java.lang.String str) {
        p040.C1200 c1200;
        p040.C1199 c1199;
        p095.C2010<java.util.List<com.lineagem.botv3.model.C0729>> c2010M3928;
        com.lineagem.botv3.model.C0729 c0729M6005;
        com.lineagem.botv3.model.C0729 c0729M6006;
        if (p099.C2074.m7465(str) || (c1200 = (p040.C1200) p086.C1742.m7105(str, p040.C1200.class)) == null || c1200.m5706() != 105 || (c1199 = (p040.C1199) p086.C1742.m7105(str, p040.C1199.class)) == null || (c2010M3928 = com.lineagem.botv3.plugin.C0755.m3928()) == null || c2010M3928.m7252() == null || (c0729M6005 = p048.C1301.m6005(c2010M3928.m7252(), p067.C1497.m6528("13IjtXzh8vRRwv3S9iXJlWYfLq3dZ3fjH4+61r9piDvJfDWuR/qoryKd3u7HKs6eXh0ugYIpBLwi\nsZ7onFqlFuB8cv9+5+XlOZXLxswJ2bVrACU=\n", "hR1MwTKOlpFv/K6xk0uswR9vS+C8F0ndUu7Kif4F5GQ=\n"))) == null || c0729M6005.m3700() == null) {
            return;
        }
        for (com.lineagem.botv3.model.C0729 c0729 : c0729M6005.m3700()) {
            if (c0729.m3700() != null && (c0729M6006 = p048.C1301.m6005(c0729.m3700(), p067.C1497.m6528("kXPV2QBTCgNVJa+0JZ90mSM=\n", "0we7hk48eG40SZGKaf4W/E99H9KWkcUOlcl4HPcsgxM=\n"))) != null && c1199.m5705().equals(c0729M6006.m3702())) {
                p048.C1301.m6012(c0729.m3700(), p067.C1497.m6528("4IcO3nZqq5TpRg==\n", "ovNggTgF2fmIKvOvL2ZYiRwcpqCag6Yq2tF4dFcpFeE=\n"));
                return;
            }
        }
    }

    /* JADX INFO: renamed from: ⱉ, reason: contains not printable characters */
    public final /* synthetic */ void m4202(android.view.View view) {
        final androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) view;
        java.lang.String[] strArrSplit = appCompatButton.getText().toString().split(p067.C1497.m6528("Dw==\n", "NX79ZnJKjlsWxZ35qsw1gL2vrQJ3cXvCfHOq1vyI0JQ=\n"));
        android.app.TimePickerDialog timePickerDialog = new android.app.TimePickerDialog(this, new android.app.TimePickerDialog.OnTimeSetListener() { // from class: 㒌.ᑯ
            @Override // android.app.TimePickerDialog.OnTimeSetListener
            public final void onTimeSet(android.widget.TimePicker timePicker, int i, int i2) {
                appCompatButton.setText(java.lang.String.format(java.util.Locale.TAIWAN, p067.C1497.m6528("eJLwxoO/ywQE\n", "XaLCorma+zZgxKg0ydB3I8xzpsonRVPX0iCTQdjPlus=\n"), java.lang.Integer.valueOf(i), java.lang.Integer.valueOf(i2)));
            }
        }, java.lang.Integer.parseInt(strArrSplit[0]), java.lang.Integer.parseInt(strArrSplit[1]), true);
        timePickerDialog.getWindow().setType(p067.C1496.f8041);
        timePickerDialog.show();
    }

    @Override // p007.AbstractC0849.InterfaceC0850
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo4203() {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.ኵ
            @Override // java.lang.Runnable
            public final void run() {
                this.f9201.m4175();
            }
        });
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo4204(final java.lang.String str, final java.lang.String str2) {
        if (this.f3536.size() >= 1000) {
            this.f3536.remove(0);
        }
        java.util.GregorianCalendar gregorianCalendar = new java.util.GregorianCalendar(java.util.TimeZone.getTimeZone(p067.C1497.m6528("UiZ352E=\n", "FWsjzFlBLV95MvrIohq7ny6K9tpE+TDP/72k7i7BWIg=\n")));
        java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat(p067.C1497.m6528("4dUN+kGeLkv8/ic=\n", "up1FwCzzFDiPowemiSVvLd27ATFYXBrUdcpZOzU+EZc=\n"));
        this.f3536.add(simpleDateFormat.format(gregorianCalendar.getTime()) + getString(com.lineagem.botv3.R.string.format_log, str, str2));
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.㖝
            @Override // java.lang.Runnable
            public final void run() {
                this.f9329.m4149(str, str2);
            }
        });
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public void mo4205() {
        p015.C0882 c0882 = this.f3521;
        if (c0882 != null) {
            c0882.m4387(true);
        }
    }

    /* JADX INFO: renamed from: ⳙ, reason: contains not printable characters */
    public final /* synthetic */ void m4206(android.view.View view) {
        new p138.AsyncTaskC2639(new p138.AsyncTaskC2639.InterfaceC2640() { // from class: 㒌.ⵚ
            @Override // p138.AsyncTaskC2639.InterfaceC2640
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final void mo7172(p095.C2010 c2010) {
                this.f9313.m4139(c2010);
            }
        }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: い, reason: contains not printable characters */
    public final /* synthetic */ void m4207(android.widget.EditText editText, android.view.View view) {
        try {
            java.io.File file = new java.io.File(android.os.Environment.getExternalStorageDirectory(), p067.C1497.m6528("6Eobs8uvnCc=\n", "uCN4x77d+VTL1OrlOEGU26xxXdt/uIJDz3q3a62d9pQ=\n"));
            if (!file.exists()) {
                file.mkdir();
            }
            java.lang.String str = p067.C1497.m6528("J883\n", "coYauWS3rs//Y4WUQIxYondAFuxaw1CWlckqs+ljxRo=\n") + java.lang.System.currentTimeMillis() + p067.C1497.m6528("Ozj6Qg==\n", "FUyCNsI9eLUOg5d27dv23KQzho6c1W6LCdid4IdmQtM=\n");
            java.io.File file2 = new java.io.File(file, p067.C1497.m6528("zfOw\n", "mLqdj+XBVFMso/8oCZuZTeUeWfPVp1J1ZEjrRFd7+Is=\n") + java.lang.System.currentTimeMillis() + p067.C1497.m6528("OZESKA==\n", "F+VqXDO4APxB5Cs6Ob8YfbW0kIpLNhtmgL8s9uKLMjY=\n"));
            if (file2.exists()) {
                file2.delete();
            }
            p032.C1158.m5484(file2, editText.getText().toString(), p067.C1497.m6528("QRi8gt4=\n", "FEz6r+Za3688H1cUsjUu6xdKUGBlpz5DdGj8kabX8rI=\n"));
            m4170(p067.C1497.m6528("otvbkwwI+7OCymwkJEbk91e1pcFgGwb20S++gOA9Ww==\n", "S1pRdYS6HCYpI/GGwtNcEcQvQHbS/7lrNIImZWiNe5I=\n") + str);
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ㄋ, reason: contains not printable characters */
    public final android.view.View m4208() {
        com.lineagem.botv3.model.C0752[] c0752Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_target_skill_assist, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_skill_target);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0952 c0952 = new p016.C0952(this);
        recyclerViewEx.setAdapter(c0952);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0788());
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0752Arr = (com.lineagem.botv3.model.C0752[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0752[].class)) != null) {
            for (com.lineagem.botv3.model.C0752 c0752 : c0752Arr) {
                c0952.m4778(c0752, false);
            }
            c0952.m1854();
        }
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_monster_name);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_skill_target_condition);
        final android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_value);
        final android.widget.EditText editText3 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_period);
        final android.widget.EditText editText4 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_skill_name);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_monster_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᚑ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9236.m4197(editText, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_skill_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㨒
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9364.m4151(editText4, view);
            }
        });
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_skill_target_disable_trigger);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᯤ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9268.m4263(editText, editText4, appCompatSpinner, editText2, editText3, appCompatCheckBox, c0952, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᓕ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: ㅛ, reason: contains not printable characters */
    public final /* synthetic */ void m4209(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9034, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ㅣ, reason: contains not printable characters */
    public final /* synthetic */ void m4210(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9032, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㒮, reason: contains not printable characters */
    public final /* synthetic */ void m4211(java.lang.String str, java.lang.String str2) {
        this.f3543 = java.lang.System.currentTimeMillis();
        this.f3526.setAlpha(1.0f);
        this.f3526.setText(getString(com.lineagem.botv3.R.string.format_log, str, str2));
    }

    /* JADX INFO: renamed from: 㕛, reason: contains not printable characters */
    public final /* synthetic */ void m4212(android.view.View view) {
        new p138.AsyncTaskC2649(new p138.AsyncTaskC2649.InterfaceC2650() { // from class: 㒌.ᘼ
            @Override // p138.AsyncTaskC2649.InterfaceC2650
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final void mo7168(p095.C2010 c2010) {
                this.f9234.m4251(c2010);
            }
        }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㖨, reason: contains not printable characters */
    public final /* synthetic */ void m4213(final android.widget.EditText editText, android.view.View view) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<p062.C1457.C1458> it = p062.C1457.f7262.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().m6437());
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.㵑
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                editText.setText(strArr[i]);
            }
        }).m216(true).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 㒌.ᱼ
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                this.f9276.m4195(dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: 㛼, reason: contains not printable characters */
    public final /* synthetic */ void m4214(final com.gamebot.sdk.view.EditTextEx editTextEx, p095.C2010 c2010) {
        if (c2010.m7256()) {
            final java.lang.String[] strArr = new java.lang.String[((java.util.List) c2010.m7252()).size()];
            ((java.util.List) c2010.m7252()).toArray(strArr);
            androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.䄒
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                    editTextEx.setText(strArr[i]);
                }
            }).m212();
            dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 㒌.Ⲵ
                @Override // android.content.DialogInterface.OnShowListener
                public final void onShow(android.content.DialogInterface dialogInterface) {
                    this.f9310.m4154(dialogInterface);
                }
            });
            dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
            dialogInterfaceC0063M212.show();
        }
    }

    /* JADX INFO: renamed from: 㜡, reason: contains not printable characters */
    public final /* synthetic */ void m4215(android.view.View view) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        arrayList.addAll(this.f3536);
        java.util.Collections.reverse(arrayList);
        ((android.widget.EditText) this.f3527.findViewById(com.lineagem.botv3.R.id.edt_log_history)).setText(android.text.TextUtils.join("\n", arrayList));
        this.f3527.setVisibility(0);
    }

    /* JADX INFO: renamed from: 㜽, reason: contains not printable characters */
    public final /* synthetic */ void m4216(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㝦, reason: contains not printable characters */
    public final /* synthetic */ void m4217(boolean[] zArr, boolean[] zArr2, android.content.DialogInterface dialogInterface, int i) {
        android.util.ArrayMap arrayMap = new android.util.ArrayMap();
        if (zArr[0]) {
            java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(m7049(), p067.C1497.m6528("u4FBzOOdHU4=\n", "2uI1pZX0aTdvKihLICRGftaRATQb0i64rPq1W0Ubwbs=\n"));
            int size = arrayListM7467.size();
            int i2 = 0;
            while (i2 < size) {
                android.view.KeyEvent.Callback callback = arrayListM7467.get(i2);
                i2++;
                android.view.KeyEvent.Callback callback2 = (android.view.View) callback;
                if (callback2 instanceof p104.InterfaceC2155) {
                    java.lang.String uniqueKey = ((p104.InterfaceC2155) callback2).getUniqueKey();
                    if (callback2 instanceof com.gamebot.sdk.view.CheckBoxEx) {
                        arrayMap.put(uniqueKey, java.lang.Boolean.valueOf(((com.gamebot.sdk.view.CheckBoxEx) callback2).isChecked()));
                    } else if (callback2 instanceof com.gamebot.sdk.view.EditTextEx) {
                        arrayMap.put(uniqueKey, ((com.gamebot.sdk.view.EditTextEx) callback2).getText().toString());
                    } else if (callback2 instanceof p104.C2158) {
                        arrayMap.put(uniqueKey, ((p104.C2158) callback2).getText().toString());
                    } else if (callback2 instanceof com.gamebot.sdk.view.SpinnerEx) {
                        arrayMap.put(uniqueKey, java.lang.Integer.valueOf(((com.gamebot.sdk.view.SpinnerEx) callback2).getSelectedItemPosition()));
                    }
                }
            }
        }
        java.lang.String[][] strArr = {new java.lang.String[]{p067.C1497.m6528("4vGFiStGno0=\n", "kZLt7E8z8ujmwQrgiNsWTW/5YMroAtJ5PmN/Z395Hfo=\n")}, new java.lang.String[]{p067.C1497.m6528("A3umWN1mc2BldGF7\n", "dwnPObEiBg4CEQ4VQJbfYb7EPiuVLqEwLj1Jk6ZbSpU=\n"), p067.C1497.m6528("9Syb9L01fAlNv7D2\n", "hU3pgMRxCWcq2t+YLJyh8+yVUvO4oss4+LXzaDU8KhA=\n"), p067.C1497.m6528("SQp7iGT+LRDEsJVv+D8Nsx1+9jZdxNc=\n", "OWsJ/B26WH6j1foBvFpsx3U1mF86rKPSOVahLMObQ4A=\n"), p067.C1497.m6528("yJDsBw21fceq4f3K\n", "rPGFa3TxCKnNhJKki4zS7U/pre5GcK85cF2IvUtswBM=\n")}, new java.lang.String[]{p067.C1497.m6528("dZrfE0atdiYJXIGw9wQRsarAzg==\n", "GPu4eiXpGUplGfnAkmB4xcOvoBlkX29WV8MzVmVhYf0=\n")}, new java.lang.String[]{p067.C1497.m6528("/vtGGmET2PsgbKuDcNd9fBP1vA==\n", "lpQqYzJnrZ1GKdPzFbMUCHqa0k6/o9p6FVdCXQ5BPTA=\n")}, new java.lang.String[]{p067.C1497.m6528("DeCJ/HBcu1hzpaiwuNmn\n", "bozojwMZwygWwcHE0bbJCHFM5xCCogQB6RE1eE/ZExE=\n")}, new java.lang.String[]{p067.C1497.m6528("X9qvZeMpGib/Glj3yPB7\n", "LK3GEYBBWU6eaDmUvJUJ4yEoLso3dt3w5djSy9DITxs=\n")}, new java.lang.String[]{p067.C1497.m6528("vYROiXsSWt0RqnU1nQ==\n", "0Osg+g93KJt4xgFQ78F6P8YjUW/7h6ZFBr14Ocz2cKw=\n")}, new java.lang.String[]{p067.C1497.m6528("UmoG/JQoK2TQ2A==\n", "Ox5jkdJBRxC1qikdr54AbfK5lTZf8RAk86Slw853zcM=\n")}, new java.lang.String[]{p067.C1497.m6528("w9qHykg8KoE=\n", "ornzoz5VXvhfcKGfTCeFWmFswS/kL1E3anjKmSHYxxU=\n")}, new java.lang.String[]{p067.C1497.m6528("ZOa67pSH2hg/\n", "Borbjf/rs2tLPeplpw/i6wBtITiEBmV++QjwP3Z9ORI=\n")}, new java.lang.String[]{p067.C1497.m6528("SaDW244gBjQRyA==\n", "PdK/uuJ0aUN0ut/4uywFLnxFGljky7ywQaPo3LN1FsY=\n"), p067.C1497.m6528("dwX0zfmItnd/YxKLTu6hmee5\n", "A3edrJXc2QAaEVrqPIrs9oPcZ1NWmYynN6YtvJ8RK2I=\n")}, new java.lang.String[]{p067.C1497.m6528("V4ZLsAuwBg==\n", "IvUu+X/Va2B/98lYh7pcMFWNQv2koE+04nyH+jJaRAw=\n")}, new java.lang.String[]{p067.C1497.m6528("Wr+2bfMiOHu4nQ==\n", "PcrfAZdzTR7L6TDNUtjbffW7Qzgr6I5NZBJNYEHS338=\n")}, new java.lang.String[]{p067.C1497.m6528("HUKeMWkrL9oPpA==\n", "eSP3XRBoXbtp0EmumNU577IfEaCXIMJ+dCW83s2vToE=\n")}, new java.lang.String[]{p067.C1497.m6528("BMibWNeUh3JMQCRYQum0\n", "Y73yNLPV8wYpLkA5LIrREkX60N/e+h8qhp3JTLnOCxk=\n"), p067.C1497.m6528("HAcLIZcXnoNIqeZhhw==\n", "e3JiTfNT8e0p3Y8O6VExCSwSjdFIusiCkbww5lISeek=\n")}, new java.lang.String[]{p067.C1497.m6528("oFee9KB+Fd9Y\n", "0jLumMUQfKww/DX2xqW1xELzdKZ6NIRGfh9CuG8MzzM=\n")}, new java.lang.String[]{p067.C1497.m6528("cWh0iBEg\n", "EwUH4H5QV184Qf7memeeKvPqjKlY2BnOykwUqd0eVAA=\n")}, new java.lang.String[]{p067.C1497.m6528("6fKNBvopz2wub7JK1w==\n", "h535b5xQnAlcGdspsuiLTu7wI0DQJO5GwfIcatubrmE=\n")}, new java.lang.String[]{p067.C1497.m6528("7vocch2zNCxG\n", "mZVuHnnxW181fvYyuzmfseBE1NyrkR/Fu06VQgJMMtk=\n")}};
        for (int i3 = 0; i3 < zArr.length; i3++) {
            if (zArr[i3]) {
                for (java.lang.String str : strArr[i3]) {
                    java.util.ArrayList<android.view.View> arrayListM7468 = p099.C2075.m7467(m7049(), str);
                    int size2 = arrayListM7468.size();
                    int i4 = 0;
                    while (i4 < size2) {
                        android.view.KeyEvent.Callback callback3 = arrayListM7468.get(i4);
                        i4++;
                        android.view.KeyEvent.Callback callback4 = (android.view.View) callback3;
                        if (callback4 instanceof p104.InterfaceC2155) {
                            java.lang.String uniqueKey2 = ((p104.InterfaceC2155) callback4).getUniqueKey();
                            if (callback4 instanceof com.gamebot.sdk.view.CheckBoxEx) {
                                arrayMap.put(uniqueKey2, java.lang.Boolean.valueOf(((com.gamebot.sdk.view.CheckBoxEx) callback4).isChecked()));
                            } else if (callback4 instanceof com.gamebot.sdk.view.EditTextEx) {
                                arrayMap.put(uniqueKey2, ((com.gamebot.sdk.view.EditTextEx) callback4).getText().toString());
                            } else if (callback4 instanceof com.gamebot.sdk.view.SpinnerEx) {
                                arrayMap.put(uniqueKey2, java.lang.Integer.valueOf(((com.gamebot.sdk.view.SpinnerEx) callback4).getSelectedItemPosition()));
                            } else if (callback4 instanceof com.lineagem.botv3.view.SwitchListView) {
                                arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0922) ((com.lineagem.botv3.view.SwitchListView) callback4).getAdapter()).mo4709()));
                            } else if (callback4 instanceof com.lineagem.botv3.view.AdvanceBlacklistViewEx) {
                                arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0949) ((com.lineagem.botv3.view.AdvanceBlacklistViewEx) callback4).getAdapter()).m4727()));
                            } else if (callback4 instanceof com.lineagem.botv3.view.ScheduleListViewEx) {
                                arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0941) ((com.lineagem.botv3.view.ScheduleListViewEx) callback4).getAdapter()).mo4709()));
                            } else if (callback4 instanceof com.lineagem.botv3.view.ReplenishListView) {
                                arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0892) ((com.lineagem.botv3.view.ReplenishListView) callback4).getAdapter()).mo4694()));
                            } else if (callback4 instanceof com.lineagem.botv3.view.RecyclerViewEx) {
                                com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) callback4;
                                if (recyclerViewEx.getAdapter() instanceof p016.C0961) {
                                    arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0961) recyclerViewEx.getAdapter()).mo4709()));
                                } else if (recyclerViewEx.getAdapter() instanceof p016.C0915) {
                                    arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0915) recyclerViewEx.getAdapter()).mo4709()));
                                } else if (recyclerViewEx.getAdapter() instanceof p016.C0929) {
                                    arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0929) recyclerViewEx.getAdapter()).mo4709()));
                                } else if (recyclerViewEx.getAdapter() instanceof p016.C0939) {
                                    arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0939) recyclerViewEx.getAdapter()).mo4709()));
                                } else if (recyclerViewEx.getAdapter() instanceof p016.C0952) {
                                    arrayMap.put(uniqueKey2, p086.C1742.m7106(((p016.C0952) recyclerViewEx.getAdapter()).mo4709()));
                                }
                            }
                        }
                    }
                }
            }
        }
        for (int i5 = 0; i5 < zArr2.length; i5++) {
            if (zArr2[i5]) {
                java.lang.StringBuilder sb = new java.lang.StringBuilder();
                sb.append(p067.C1497.m6528("OQfC0W/s\n", "0a9vNMF257CfDouObBDvD7wSthDeE5RKEcZ0u8gQpRg=\n"));
                int i6 = i5 + 1;
                sb.append(i6);
                sb.append(p067.C1497.m6528("pVjMzQ==\n", "izytuRMyzRi0N4a3+4+Po1XxZiXgaZC+u/R/SHQT2tU=\n"));
                p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(sb.toString());
                if (c2066M7446 != null) {
                    p059.C1353 c1353 = (p059.C1353) p086.C1742.m7105(new java.lang.String(android.util.Base64.decode(c2066M7446.m7448(), 2)), p059.C1353.class);
                    for (java.util.Map.Entry entry : arrayMap.entrySet()) {
                        c1353.put((java.lang.String) entry.getKey(), entry.getValue());
                    }
                    try {
                        p099.C2065.m7445(p067.C1497.m6528("HRKvzzsr\n", "9boCKpWxjAX4mX/4bkpTUMdro+BlLOth/Rx27HMjT9A=\n") + i6 + p067.C1497.m6528("GpdvJw==\n", "NPMOU6+2nJ1oUi6h7EJq1iNth6QvZ/m45y1l8XophTw=\n"), c2066M7446.m7447(), android.util.Base64.encodeToString(p086.C1742.m7106(c1353).getBytes(p067.C1497.m6528("0seK8BY=\n", "h5PM3S5Vj5xY6Mf5wrde7xehnv0YISxwy5dKegfJE0E=\n")), 2));
                    } catch (java.io.UnsupportedEncodingException e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        m4015();
        m4170(p067.C1497.m6528("lfc2fz9GhEWvU5yDT+3c\n", "cECEm4DbYeg3th4aq1ZhxhebXvuAh/SOPxBhGWOmWhU=\n"));
    }

    /* JADX INFO: renamed from: 㞪, reason: contains not printable characters */
    public final android.view.View m4218() {
        com.lineagem.botv3.model.C0747[] c0747Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_target_weapon, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_target_weapon);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0909 c0909 = new p016.C0909(this);
        recyclerViewEx.setAdapter(c0909);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0796());
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0747Arr = (com.lineagem.botv3.model.C0747[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0747[].class)) != null) {
            for (com.lineagem.botv3.model.C0747 c0747 : c0747Arr) {
                c0909.m4708(c0747, false);
            }
            c0909.m1854();
        }
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_target_weapon_monster_name);
        final android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_target_weapon_weapon_name);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_target_weapon_monster_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㘣
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9340.m4223(editText, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_target_weapon_weapon_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.₪
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9293.m4163(editText2, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_target_weapon_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ࡗ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.lineagem.botv3.service.FloatingViewService.m4014(editText, editText2, c0909, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_target_weapon_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䆺
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: 㟔, reason: contains not printable characters */
    public final /* synthetic */ void m4219(android.view.View view) {
        final androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) view;
        java.lang.String[] strArrSplit = appCompatButton.getText().toString().split(p067.C1497.m6528("KA==\n", "EhI9cnYlbFYONfunzESKKs1Az634qm3BoTRS85Wdbik=\n"));
        android.app.TimePickerDialog timePickerDialog = new android.app.TimePickerDialog(this, new android.app.TimePickerDialog.OnTimeSetListener() { // from class: 㒌.ⷞ
            @Override // android.app.TimePickerDialog.OnTimeSetListener
            public final void onTimeSet(android.widget.TimePicker timePicker, int i, int i2) {
                appCompatButton.setText(java.lang.String.format(java.util.Locale.TAIWAN, p067.C1497.m6528("cTMLa0h494se\n", "VAM5D3Jdx7l6f5NlDwFYsD9P4dvq//9qbICMJOpvQa8=\n"), java.lang.Integer.valueOf(i), java.lang.Integer.valueOf(i2)));
            }
        }, java.lang.Integer.parseInt(strArrSplit[0]), java.lang.Integer.parseInt(strArrSplit[1]), true);
        timePickerDialog.getWindow().setType(p067.C1496.f8041);
        timePickerDialog.show();
    }

    /* JADX INFO: renamed from: 㠞, reason: contains not printable characters */
    public final /* synthetic */ void m4220(androidx.appcompat.widget.AppCompatButton appCompatButton, android.view.View view) {
        if (this.f3530 != null) {
            appCompatButton.setText(com.lineagem.botv3.R.string.global_record_path_start);
            this.f3530.cancel(true);
            this.f3530 = null;
        } else {
            if (m7058()) {
                m7046(getString(com.lineagem.botv3.R.string.app_name), p067.C1497.m6528("5Atjfj3Tk+3tOo3PUVvHEWBFs96aSWBNySwb6m7C1cid\n", "DKDom7hbdmxx3CBttNFu9+nOVlgXoOzJIY+mAtltMHY=\n"));
                return;
            }
            appCompatButton.setText(com.lineagem.botv3.R.string.global_record_path_stop);
            p138.AsyncTaskC2620 asyncTaskC2620 = new p138.AsyncTaskC2620(this, new p138.AsyncTaskC2620.InterfaceC2621() { // from class: 㒌.㵯
                @Override // p138.AsyncTaskC2620.InterfaceC2621
                /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
                public final void mo7174(java.lang.String str) {
                    this.f9574.m4229(str);
                }
            });
            this.f3530 = asyncTaskC2620;
            asyncTaskC2620.executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
            mo4169();
        }
    }

    /* JADX INFO: renamed from: 㡕, reason: contains not printable characters */
    public final /* synthetic */ void m4221(final boolean[] zArr, android.content.DialogInterface dialogInterface, int i) {
        int count = f3518.getCount();
        java.lang.String[] strArr = new java.lang.String[count];
        for (int i2 = 0; i2 < count; i2++) {
            strArr[i2] = (java.lang.String) f3518.getItem(i2);
        }
        final boolean[] zArr2 = new boolean[count];
        android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(this).setTitle(com.lineagem.botv3.R.string.dialog_batch_backup_file_msg).setMultiChoiceItems(strArr, zArr2, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.ⲻ
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface2, int i3, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m4060(zArr2, dialogInterface2, i3, z);
            }
        }).setPositiveButton(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.མ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface2, int i3) {
                this.f9185.m4217(zArr, zArr2, dialogInterface2, i3);
            }
        }).setNegativeButton(android.R.string.cancel, (android.content.DialogInterface.OnClickListener) null).create();
        alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: 㤣, reason: contains not printable characters */
    public final /* synthetic */ void m4222(android.view.View view) {
        android.view.View viewInflate = android.view.View.inflate(this, com.lineagem.botv3.R.layout.dialog_backup, null);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_backup_mode);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_backup_index);
        android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) viewInflate.findViewById(com.lineagem.botv3.R.id.ll_local_backup);
        android.widget.LinearLayout linearLayout2 = (android.widget.LinearLayout) viewInflate.findViewById(com.lineagem.botv3.R.id.ll_cloud_restore);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_backup_key);
        m3972();
        appCompatSpinner2.setAdapter((android.widget.SpinnerAdapter) f3518);
        appCompatSpinner.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0777(linearLayout, linearLayout2));
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m218(com.lineagem.botv3.R.string.global_backup_restore).m213(viewInflate).m206(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.䂼
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                this.f9602.m4242(appCompatSpinner, appCompatSpinner2, editText, dialogInterface, i);
            }
        }).m220(android.R.string.cancel, null).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: 㥐, reason: contains not printable characters */
    public final /* synthetic */ void m4223(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1760(this, editText, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㧤, reason: contains not printable characters */
    public final /* synthetic */ void m4224(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㧨, reason: contains not printable characters */
    public final /* synthetic */ void m4225(android.view.View view) {
        java.lang.String[] stringArray = getResources().getStringArray(com.lineagem.botv3.R.array.global_batch_backup_type);
        final boolean[] zArr = new boolean[stringArray.length];
        android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(this).setTitle(com.lineagem.botv3.R.string.dialog_batch_backup_msg).setMultiChoiceItems(stringArray, zArr, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.㳪
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m3963(zArr, dialogInterface, i, z);
            }
        }).setPositiveButton(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.㙼
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                this.f9345.m4221(zArr, dialogInterface, i);
            }
        }).setNegativeButton(android.R.string.cancel, (android.content.DialogInterface.OnClickListener) null).create();
        alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: 㧳, reason: contains not printable characters */
    public final /* synthetic */ void m4226(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9033, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public int mo4227() {
        return com.lineagem.botv3.R.drawable.ic_floating;
    }

    /* JADX INFO: renamed from: 㨥, reason: contains not printable characters */
    public final android.view.View m4228() {
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_report_ui, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_report_ui_close)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᛒ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_report_ui);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_report_ui_copy)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᰣ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9274.m4245(editText, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_report_ui_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㧣
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9361.m4207(editText, view);
            }
        });
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_report_ui_read);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_report_ui_decode)).setVisibility(8);
        appCompatButton.setVisibility(8);
        return viewInflate;
    }

    /* JADX INFO: renamed from: 㫊, reason: contains not printable characters */
    public final /* synthetic */ void m4229(final java.lang.String str) {
        android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.dialog_record_path, (android.view.ViewGroup) null);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_path_index);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_path_name);
        m4015();
        appCompatSpinner.setAdapter((android.widget.SpinnerAdapter) f3519);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m213(viewInflate).m206(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.ࠇ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                this.f9170.m4189(appCompatSpinner, editText, str, dialogInterface, i);
            }
        }).m220(android.R.string.cancel, null).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    @Override // p007.AbstractC0849.InterfaceC0850
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo4230(java.lang.String str, java.lang.String str2) {
        m7046(str, str2);
    }

    /* JADX INFO: renamed from: 㫲, reason: contains not printable characters */
    public final android.view.View m4231() {
        com.lineagem.botv3.model.C0737[] c0737Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_class_expedition, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_class_expedition);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0915 c0915 = new p016.C0915(this, 1);
        recyclerViewEx.setAdapter(c0915);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0790());
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0737Arr = (com.lineagem.botv3.model.C0737[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0737[].class)) != null) {
            for (com.lineagem.botv3.model.C0737 c0737 : c0737Arr) {
                c0915.m4719(c0737, false);
            }
            c0915.m1854();
        }
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_class_expedition_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ཝ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.lineagem.botv3.service.FloatingViewService.m4075(c0915, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_class_expedition_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㔋
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void mo4232(final java.lang.String str) {
        new android.os.Handler(getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.ᴼ
            @Override // java.lang.Runnable
            public final void run() {
                this.f9279.m4191(str);
            }
        });
    }

    /* JADX INFO: renamed from: 㮊, reason: contains not printable characters */
    public final /* synthetic */ void m4233(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2646(new p087.C1766(this, editTextEx)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㲵, reason: contains not printable characters */
    public final /* synthetic */ void m4234(android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9033, this.f3538, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㳇, reason: contains not printable characters */
    public final android.view.View m4235() {
        com.lineagem.botv3.model.C0752[] c0752Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_target_skill, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_skill_target);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0952 c0952 = new p016.C0952(this);
        recyclerViewEx.setAdapter(c0952);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0803());
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0752Arr = (com.lineagem.botv3.model.C0752[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0752[].class)) != null) {
            for (com.lineagem.botv3.model.C0752 c0752 : c0752Arr) {
                c0952.m4778(c0752, false);
            }
            c0952.m1854();
        }
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_monster_name);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_skill_target_condition);
        final android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_value);
        final android.widget.EditText editText3 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_period);
        final android.widget.EditText editText4 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_target_skill_name);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_monster_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ṝ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9284.m4255(editText, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_skill_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ⲏ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9305.m4192(editText4, view);
            }
        });
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_skill_target_disable_trigger);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᐂ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9205.m4153(editText, editText4, appCompatSpinner, editText2, editText3, appCompatCheckBox, c0952, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_target_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䇄
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void mo4236(final android.view.LayoutInflater layoutInflater) {
        f3519 = new p016.C0896(this, com.lineagem.botv3.R.array.global_path_list);
        f3518 = new p016.C0896(this, com.lineagem.botv3.R.array.global_backup_list);
        m4015();
        m3972();
        android.view.View viewInflate = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_help, (android.view.ViewGroup) null);
        ((android.widget.TextView) viewInflate.findViewById(com.lineagem.botv3.R.id.tv_version)).setText(p067.C1497.m6528("a5tE4f3CXVziQitebx9ZMYDvZ4vC\n", "jhHtB3RJutVqpLfygKPDA7beVbv7JvDNu2njRc2JPY8=\n"));
        this.f3544 = (com.gamebot.sdk.view.EditTextEx) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_serial_number);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_serial_number_display);
        appCompatCheckBox.setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ⰿ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9301.m4180(appCompatCheckBox, view);
            }
        });
        this.f3527 = m4138();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_view_log)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.؋
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9155.m4215(view);
            }
        });
        this.f3529 = m4228();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_report_ui)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᓵ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9228.m4206(view);
            }
        });
        m7064(com.lineagem.botv3.R.string.tab_help, viewInflate);
        android.view.View viewInflate2 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_global, (android.view.ViewGroup) null);
        this.f3535 = (com.gamebot.sdk.view.EditTextEx) viewInflate2.findViewById(com.lineagem.botv3.R.id.edt_backup_name);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_save_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ℬ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9296.m4168(view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_restore_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ℏ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9295.m4222(view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_batch_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㗇
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9332.m4225(view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_edit_path_name)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ॴ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9177.m4239(view);
            }
        });
        final androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_record_path);
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᝫ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9241.m4220(appCompatButton, view);
            }
        });
        final android.view.View viewM4176 = m4176();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_monster_filter_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᓻ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4176.setVisibility(0);
            }
        });
        final android.view.View viewM4150 = m4150();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_item_filter_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᙬ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4150.setVisibility(0);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx = (com.gamebot.sdk.view.EditTextEx) viewInflate2.findViewById(com.lineagem.botv3.R.id.edt_login_character);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate2.findViewById(com.lineagem.botv3.R.id.btn_world_character_list)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᐔ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9211.m4238(editTextEx, view);
            }
        });
        m7064(com.lineagem.botv3.R.string.tab_global, viewInflate2);
        android.view.View viewInflate3 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_protect, (android.view.ViewGroup) null);
        final com.gamebot.sdk.view.EditTextEx editTextEx2 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_monster_blacklist_teleport);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_monster_blacklist_teleport_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᓨ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9226.m4246(editTextEx2, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx3 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_monster_blacklist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_monster_blacklist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ⶻ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9314.m4209(editTextEx3, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx4 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_player_blacklist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_player_blacklist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㸹
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9583.m4156(editTextEx4, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx5 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_urgent_blacklist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_urgent_blacklist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᠰ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9248.m4210(editTextEx5, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx6 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_counter_attack_blacklist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_counter_attack_blacklist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ϖ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9150.m4146(editTextEx6, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx7 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_ignore_whitelist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_ignore_whitelist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ሧ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9196.m4200(editTextEx7, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx8 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_counter_attack_guild_blacklist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_counter_attack_guild_blacklist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᤖ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9251.m4226(editTextEx8, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx9 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_clan_blacklist);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_clan_blacklist_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䆚
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9614.m4253(editTextEx9, view);
            }
        });
        com.lineagem.botv3.view.AdvanceBlacklistViewEx advanceBlacklistViewEx = (com.lineagem.botv3.view.AdvanceBlacklistViewEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.lsv_advance_blacklist);
        final p016.C0949 c0949 = new p016.C0949(this);
        advanceBlacklistViewEx.setAdapter(c0949);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_advance_blacklist_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㝬
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0949.m4728(new com.lineagem.botv3.model.C0739());
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx10 = (com.gamebot.sdk.view.EditTextEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.edt_lock_equip);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_lock_equip_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ỽ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9287.m4216(editTextEx10, view);
            }
        });
        com.lineagem.botv3.view.ExpandableBuffSkillViewEx expandableBuffSkillViewEx = (com.lineagem.botv3.view.ExpandableBuffSkillViewEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.xsv_buff_skill_list);
        final p016.C0963 c0963 = new p016.C0963(this);
        expandableBuffSkillViewEx.setAdapter(c0963);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_buff_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ވ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0963.m4800(new com.lineagem.botv3.model.C0753());
            }
        });
        com.lineagem.botv3.view.ExpandableSkillViewEx expandableSkillViewEx = (com.lineagem.botv3.view.ExpandableSkillViewEx) viewInflate3.findViewById(com.lineagem.botv3.R.id.xsv_skill_list);
        final p016.C0933 c0933 = new p016.C0933(this);
        expandableSkillViewEx.setAdapter(c0933);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate3.findViewById(com.lineagem.botv3.R.id.btn_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ఓ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0933.m4728(new com.lineagem.botv3.model.C0743());
            }
        });
        m7064(com.lineagem.botv3.R.string.tab_protect, viewInflate3);
        final android.view.View viewInflate4 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_schedule, (android.view.ViewGroup) null);
        this.f3546 = (com.lineagem.botv3.view.ScheduleListViewEx) viewInflate4.findViewById(com.lineagem.botv3.R.id.rv_schedule);
        this.f3523 = new p016.C0941(this, this);
        this.f3546.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        this.f3546.setLayoutManager(linearLayoutManager);
        this.f3546.m1743(new androidx.recyclerview.widget.C0496(this.f3546.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(this.f3546).m5075(new com.lineagem.botv3.service.FloatingViewService.C0800());
        this.f3546.setAdapter(this.f3523);
        new androidx.recyclerview.widget.C0482(new com.lineagem.botv3.service.FloatingViewService.C0798(3, 0)).m2369(this.f3546);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate4.findViewById(com.lineagem.botv3.R.id.spn_schedule_map_type);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate4.findViewById(com.lineagem.botv3.R.id.spn_schedule_map);
        android.widget.ArrayAdapter arrayAdapter = new android.widget.ArrayAdapter(this, android.R.layout.simple_spinner_item, getResources().getStringArray(com.lineagem.botv3.R.array.schedule_aden_list));
        arrayAdapter.setDropDownViewResource(com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item);
        appCompatSpinner2.setAdapter((android.widget.SpinnerAdapter) arrayAdapter);
        appCompatSpinner.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0801(appCompatSpinner2));
        ((androidx.appcompat.widget.AppCompatButton) viewInflate4.findViewById(com.lineagem.botv3.R.id.btn_switch_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᨈ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9256.m4193(appCompatSpinner2, viewInflate4, appCompatSpinner, view);
            }
        });
        m4237((android.view.ViewGroup) viewInflate4);
        m7064(com.lineagem.botv3.R.string.tab_schedule, viewInflate4);
        android.view.View viewInflate5 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_replenish, (android.view.ViewGroup) null);
        this.f3533 = (com.lineagem.botv3.view.ReplenishListView) viewInflate5.findViewById(com.lineagem.botv3.R.id.lsv_replenish);
        p016.C0892 c0892 = new p016.C0892(this);
        this.f3541 = c0892;
        this.f3533.setAdapter(c0892);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner3 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate5.findViewById(com.lineagem.botv3.R.id.spn_replenish_action);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner4 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate5.findViewById(com.lineagem.botv3.R.id.spn_replenish_item_name);
        android.widget.TextView textView = (android.widget.TextView) viewInflate5.findViewById(com.lineagem.botv3.R.id.tv_replenish_purchase_amount);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate5.findViewById(com.lineagem.botv3.R.id.edt_replenish_purchase_amount);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2 = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate5.findViewById(com.lineagem.botv3.R.id.chk_replenish_check_amount);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox3 = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate5.findViewById(com.lineagem.botv3.R.id.chk_replenish_purchase_weight);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner5 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate5.findViewById(com.lineagem.botv3.R.id.spn_replenish_purchase_weight);
        appCompatSpinner3.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0784(textView, editText, appCompatCheckBox2, appCompatCheckBox3, appCompatSpinner5));
        ((androidx.appcompat.widget.AppCompatButton) viewInflate5.findViewById(com.lineagem.botv3.R.id.btn_replenish_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㗪
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9334.m4243(appCompatSpinner3, appCompatSpinner4, editText, appCompatCheckBox2, appCompatCheckBox3, appCompatSpinner5, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate5.findViewById(com.lineagem.botv3.R.id.btn_auto_buy_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᑭ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9220.m4212(view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate5.findViewById(com.lineagem.botv3.R.id.btn_auto_storage_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᣮ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9250.m4262(view);
            }
        });
        m7064(com.lineagem.botv3.R.string.tab_replenish, viewInflate5);
        android.view.View viewInflate6 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_normal, (android.view.ViewGroup) null);
        final com.gamebot.sdk.view.EditTextEx editTextEx11 = (com.gamebot.sdk.view.EditTextEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.edt_lock_appellation);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_lock_appellation_select)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ܠ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9165.m4258(editTextEx11, view);
            }
        });
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.spn_lock_class_card)).setAdapter((android.widget.SpinnerAdapter) this.f3524);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.spn_lock_magic_doll)).setAdapter((android.widget.SpinnerAdapter) this.f3549);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.spn_lock_holy_stuff)).setAdapter((android.widget.SpinnerAdapter) this.f3534);
        final com.gamebot.sdk.view.EditTextEx editTextEx12 = (com.gamebot.sdk.view.EditTextEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.edt_lock_equip);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_lock_equip_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ℭ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9297.m4174(editTextEx12, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx13 = (com.gamebot.sdk.view.EditTextEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.edt_mp_recover_equip);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_mp_recover_equip_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᶳ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9281.m4190(editTextEx13, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx14 = (com.gamebot.sdk.view.EditTextEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.edt_auto_use_item);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_auto_use_item_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㚽
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9348.m4224(editTextEx14, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx15 = (com.gamebot.sdk.view.EditTextEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.edt_dissolve_equip);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_dissolve_equip)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㿆
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9595.m4143(editTextEx15, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx16 = (com.gamebot.sdk.view.EditTextEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.edt_activate_monster_skill_read);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_activate_monster_skill_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䌁
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9625.m4252(editTextEx16, view);
            }
        });
        com.lineagem.botv3.view.ExpandableHotkeyViewEx expandableHotkeyViewEx = (com.lineagem.botv3.view.ExpandableHotkeyViewEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.xsv_hotkey_list);
        final p016.C0958 c0958 = new p016.C0958(this);
        expandableHotkeyViewEx.setAdapter(c0958);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_hotkey_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㾙
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0958.m4728(new com.lineagem.botv3.model.C0742());
            }
        });
        com.lineagem.botv3.view.ExpandableSkillViewEx expandableSkillViewEx2 = (com.lineagem.botv3.view.ExpandableSkillViewEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.xsv_skill_list);
        final p016.C0933 c0934 = new p016.C0933(this);
        expandableSkillViewEx2.setAdapter(c0934);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㽙
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0934.m4728(new com.lineagem.botv3.model.C0743());
            }
        });
        com.lineagem.botv3.view.ExpandableSkillRangeViewEx expandableSkillRangeViewEx = (com.lineagem.botv3.view.ExpandableSkillRangeViewEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.xsv_range_skill_list);
        final p016.C0898 c0898 = new p016.C0898(this);
        expandableSkillRangeViewEx.setAdapter(c0898);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_range_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ჯ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0898.m4704(new com.lineagem.botv3.model.C0738());
            }
        });
        com.lineagem.botv3.view.ExpandableBuffSkillViewEx expandableBuffSkillViewEx2 = (com.lineagem.botv3.view.ExpandableBuffSkillViewEx) viewInflate6.findViewById(com.lineagem.botv3.R.id.xsv_buff_skill_list);
        final p016.C0963 c0964 = new p016.C0963(this);
        expandableBuffSkillViewEx2.setAdapter(c0964);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_buff_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㛩
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0964.m4800(new com.lineagem.botv3.model.C0753());
            }
        });
        final android.view.View viewM4235 = m4235();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_target_skill_config)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㳿
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4235.setVisibility(0);
            }
        });
        final android.view.View viewM4218 = m4218();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate6.findViewById(com.lineagem.botv3.R.id.btn_target_weapon_config)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䊮
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4218.setVisibility(0);
            }
        });
        m7064(com.lineagem.botv3.R.string.tab_normal, viewInflate6);
        android.view.View viewInflate7 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_assist, (android.view.ViewGroup) null);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.spn_lock_class_card)).setAdapter((android.widget.SpinnerAdapter) this.f3524);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.spn_lock_magic_doll)).setAdapter((android.widget.SpinnerAdapter) this.f3549);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.spn_lock_holy_stuff)).setAdapter((android.widget.SpinnerAdapter) this.f3534);
        final com.gamebot.sdk.view.EditTextEx editTextEx17 = (com.gamebot.sdk.view.EditTextEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.edt_auto_use_item);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_auto_use_item_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᬉ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9261.m4254(editTextEx17, view);
            }
        });
        com.lineagem.botv3.view.ExpandableSkillViewEx expandableSkillViewEx3 = (com.lineagem.botv3.view.ExpandableSkillViewEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.xsv_skill_list);
        final p016.C0933 c0935 = new p016.C0933(this);
        expandableSkillViewEx3.setAdapter(c0935);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.レ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0935.m4728(new com.lineagem.botv3.model.C0743());
            }
        });
        com.lineagem.botv3.view.ExpandableSkillRangeViewEx expandableSkillRangeViewEx2 = (com.lineagem.botv3.view.ExpandableSkillRangeViewEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.xsv_range_skill_list);
        final p016.C0898 c0899 = new p016.C0898(this);
        expandableSkillRangeViewEx2.setAdapter(c0899);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_range_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ጿ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0899.m4704(new com.lineagem.botv3.model.C0738());
            }
        });
        com.lineagem.botv3.view.ExpandableBuffSkillViewEx expandableBuffSkillViewEx3 = (com.lineagem.botv3.view.ExpandableBuffSkillViewEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.xsv_buff_skill_list);
        final p016.C0963 c0965 = new p016.C0963(this);
        expandableBuffSkillViewEx3.setAdapter(c0965);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_buff_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㱚
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0965.m4800(new com.lineagem.botv3.model.C0753());
            }
        });
        final android.view.View viewM4208 = m4208();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_target_skill_config)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ἷ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4208.setVisibility(0);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx18 = (com.gamebot.sdk.view.EditTextEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.edt_activate_monster_skill_read);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_activate_monster_skill_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㴟
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9570.m4233(editTextEx18, view);
            }
        });
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.chk_select_target)).setOnCheckedChangeListener(this);
        this.f3542 = new com.gamebot.sdk.view.EditTextEx[]{(com.gamebot.sdk.view.EditTextEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.edt_select_target_list_1), (com.gamebot.sdk.view.EditTextEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.edt_select_target_list_2), (com.gamebot.sdk.view.EditTextEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.edt_select_target_list_3)};
        androidx.appcompat.widget.AppCompatButton[] appCompatButtonArr = {(androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_select_target_read_player_1), (androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_select_target_read_player_2), (androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_select_target_read_player_3)};
        for (int i = 0; i < 3; i++) {
            final com.gamebot.sdk.view.EditTextEx editTextEx19 = this.f3542[i];
            appCompatButtonArr[i].setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.თ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    this.f9191.m4187(editTextEx19, view);
                }
            });
        }
        this.f3538 = (com.gamebot.sdk.view.EditTextEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.edt_select_target_list_guild);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate7.findViewById(com.lineagem.botv3.R.id.btn_select_target_read_guild)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㠇
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9355.m4234(view);
            }
        });
        this.f3525 = (com.gamebot.sdk.view.CheckBoxEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.chk_select_target_attack_after_selected);
        this.f3550 = (com.gamebot.sdk.view.CheckBoxEx) viewInflate7.findViewById(com.lineagem.botv3.R.id.chk_select_target_guild_include_hostile);
        m7064(com.lineagem.botv3.R.string.tab_assist, viewInflate7);
        android.view.View viewInflate8 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_party, (android.view.ViewGroup) null);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate8.findViewById(com.lineagem.botv3.R.id.spn_party_mode)).setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0782());
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate8.findViewById(com.lineagem.botv3.R.id.spn_party_member_following_mode)).setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0778(viewInflate8));
        int[] iArr = {com.lineagem.botv3.R.id.edt_party_heal_target_1, com.lineagem.botv3.R.id.edt_party_heal_target_2, com.lineagem.botv3.R.id.edt_party_heal_target_3, com.lineagem.botv3.R.id.edt_party_heal_target_4, com.lineagem.botv3.R.id.edt_party_heal_target_5};
        int[] iArr2 = {com.lineagem.botv3.R.id.btn_party_heal_target_read_1, com.lineagem.botv3.R.id.btn_party_heal_target_read_2, com.lineagem.botv3.R.id.btn_party_heal_target_read_3, com.lineagem.botv3.R.id.btn_party_heal_target_read_4, com.lineagem.botv3.R.id.btn_party_heal_target_read_5};
        for (int i2 = 0; i2 < 5; i2++) {
            final com.gamebot.sdk.view.EditTextEx editTextEx20 = (com.gamebot.sdk.view.EditTextEx) viewInflate8.findViewById(iArr[i2]);
            ((androidx.appcompat.widget.AppCompatButton) viewInflate8.findViewById(iArr2[i2])).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㠽
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    this.f9356.m4188(layoutInflater, editTextEx20, view);
                }
            });
        }
        m7064(com.lineagem.botv3.R.string.tab_party, viewInflate8);
        final android.view.View viewInflate9 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_switch, (android.view.ViewGroup) null);
        this.f3537 = (com.lineagem.botv3.view.SwitchListView) viewInflate9.findViewById(com.lineagem.botv3.R.id.rv_switch);
        this.f3532 = new p016.C0922(this);
        this.f3537.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager2 = new androidx.recyclerview.widget.LinearLayoutManager(this);
        this.f3537.setLayoutManager(linearLayoutManager2);
        this.f3537.m1743(new androidx.recyclerview.widget.C0496(this.f3537.getContext(), linearLayoutManager2.m1652()));
        p026.C1053.m5074(this.f3537).m5075(new com.lineagem.botv3.service.FloatingViewService.C0799());
        this.f3537.setAdapter(this.f3532);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner6 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate9.findViewById(com.lineagem.botv3.R.id.spn_switch_backup_index);
        appCompatSpinner6.setAdapter((android.widget.SpinnerAdapter) f3518);
        m4237((android.view.ViewGroup) viewInflate9);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate9.findViewById(com.lineagem.botv3.R.id.btn_switch_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᮋ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9263.m4185(viewInflate9, appCompatSpinner6, view);
            }
        });
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate9.findViewById(com.lineagem.botv3.R.id.spn_switch_backup_daily_action)).setAdapter((android.widget.SpinnerAdapter) f3518);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate9.findViewById(com.lineagem.botv3.R.id.spn_switch_backup_schedule_finished)).setAdapter((android.widget.SpinnerAdapter) f3518);
        ((com.gamebot.sdk.view.SpinnerEx) viewInflate9.findViewById(com.lineagem.botv3.R.id.spn_switch_backup_dead_count)).setAdapter((android.widget.SpinnerAdapter) f3518);
        m7064(com.lineagem.botv3.R.string.tab_switch, viewInflate9);
        android.view.View viewInflate10 = layoutInflater.inflate(com.lineagem.botv3.R.layout.setting_other, (android.view.ViewGroup) null);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_gacha_item)).setOnCheckedChangeListener(this);
        final com.gamebot.sdk.view.EditTextEx editTextEx21 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_fishing_exchange_equip_list);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_fishing_exchange_equip_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ⰱ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9299.m4178(editTextEx21, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx22 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_world_boss_lock_equip);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_world_boss_lock_equip_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ⴢ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9189.m4244(editTextEx22, view);
            }
        });
        final android.view.View viewM4231 = m4231();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_class_expedition_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ⳣ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4231.setVisibility(0);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx23 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_class_expedition_item_filter);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_class_expedition_item_filter)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᦱ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9253.m4162(editTextEx23, view);
            }
        });
        final android.view.View viewM4260 = m4260();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_magic_doll_expedition_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.Ổ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4260.setVisibility(0);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx24 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_magic_doll_expedition_item_filter);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_magic_doll_expedition_item_filter)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ଡ଼
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9178.m4247(editTextEx24, view);
            }
        });
        final android.view.View viewM4148 = m4148();
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_holy_stuff_expedition_setting)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᱽ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewM4148.setVisibility(0);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx25 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_holy_stuff_expedition_item_filter);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_holy_stuff_expedition_item_filter)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.எ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9180.m4199(editTextEx25, view);
            }
        });
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_class_expedition)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_magic_doll_expedition)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_holy_stuff_expedition)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_guild_raid)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_world_boss)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_trial_dungeon)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_party_dungeon)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_party_dungeon_death_knight)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_trial_tower)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_trial_tower_hard_mode)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_bm_shop)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_guild_quest)).setOnCheckedChangeListener(this);
        ((com.gamebot.sdk.view.CheckBoxEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.chk_broken_island)).setOnCheckedChangeListener(this);
        final com.gamebot.sdk.view.EditTextEx editTextEx26 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_guild_quest_exception);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_guild_quest_exception)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.〡
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9317.m4140(editTextEx26, view);
            }
        });
        final com.gamebot.sdk.view.EditTextEx editTextEx27 = (com.gamebot.sdk.view.EditTextEx) viewInflate10.findViewById(com.lineagem.botv3.R.id.edt_guild_raid_levels);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate10.findViewById(com.lineagem.botv3.R.id.btn_guild_raid_levels)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ㄪ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f9321.m4172(editTextEx27, view);
            }
        });
        m7064(com.lineagem.botv3.R.string.tab_other, viewInflate10);
    }

    /* JADX INFO: renamed from: 㴮, reason: contains not printable characters */
    public final void m4237(android.view.ViewGroup viewGroup) {
        java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("6bZvYlG594Wv2A==\n", "nd8CBwHQlO7Kqh960MAAvDm7k5k8dMXNmIcRCMliJMM=\n"));
        int size = arrayListM7467.size();
        int i = 0;
        while (i < size) {
            android.view.View view = arrayListM7467.get(i);
            i++;
            view.setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䀻
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view2) {
                    this.f9599.m4202(view2);
                }
            });
        }
    }

    /* JADX INFO: renamed from: 㴱, reason: contains not printable characters */
    public final /* synthetic */ void m4238(final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2643(new p138.AsyncTaskC2643.InterfaceC2644() { // from class: 㒌.㪕
            @Override // p138.AsyncTaskC2643.InterfaceC2644
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final void mo7173(p095.C2010 c2010) {
                this.f9367.m4214(editTextEx, c2010);
            }
        }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㵒, reason: contains not printable characters */
    public final /* synthetic */ void m4239(android.view.View view) {
        android.view.View viewInflate = ((android.view.LayoutInflater) getSystemService(p067.C1497.m6528("axjPx3UINt2cSuMEz/Kv\n", "B3m2qAB8abTyLI9lu5fdnAlxytc86BkF0jfZa41VmII=\n"))).inflate(com.lineagem.botv3.R.layout.dialog_edit_path_name, (android.view.ViewGroup) null);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_path_index);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_path_name);
        m4015();
        appCompatSpinner.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0783(editText));
        appCompatSpinner.setAdapter((android.widget.SpinnerAdapter) f3519);
        android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(this).setView(viewInflate).setPositiveButton(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.በ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                this.f9198.m4164(appCompatSpinner, editText, dialogInterface, i);
            }
        }).setNegativeButton(android.R.string.cancel, (android.content.DialogInterface.OnClickListener) null).create();
        alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: 㷃, reason: contains not printable characters */
    public final /* synthetic */ void m4240(java.lang.String str, java.lang.String str2) {
        this.f3531 = java.lang.System.currentTimeMillis();
        this.f3540.setAlpha(1.0f);
        this.f3540.setText(getString(com.lineagem.botv3.R.string.format_log, str, str2));
    }

    @Override // p087.InterfaceC1749
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo4241(final com.lineagem.botv3.model.C0728 c0728, boolean z) {
        final android.view.ViewGroup viewGroup = (android.view.ViewGroup) android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_schedule_detail, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        final com.lineagem.botv3.model.ScheduleSetting scheduleSettingM3684 = c0728.m3684();
        ((android.widget.TextView) viewGroup.findViewById(com.lineagem.botv3.R.id.tv_schedule_detail_title)).setText(com.lineagem.botv3.R.string.title_schedule_detail);
        final android.widget.ScrollView scrollView = (android.widget.ScrollView) viewGroup.findViewById(com.lineagem.botv3.R.id.sv_schedule_detail);
        android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.ll_schedule_setting);
        if (z) {
            linearLayout.setVisibility(8);
            java.util.ArrayList<android.view.View> arrayListM7467 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("AFukNpljDjgzONHWk/Wf\n", "ZjTWUfYXel1dcaK68pv77zNy2fNG7fJZLCJlenUlALA=\n"));
            int size = arrayListM7467.size();
            int i = 0;
            while (i < size) {
                android.view.View view = arrayListM7467.get(i);
                i++;
                view.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM7468 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("pjxvEglweZUsC9Cx\n", "zlULdmweP/pebqPF6G1otE928FWY95ROTKZ5kV9sY+8=\n"));
            int size2 = arrayListM7468.size();
            int i2 = 0;
            while (i2 < size2) {
                android.view.View view2 = arrayListM7468.get(i2);
                i2++;
                view2.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM7469 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("gNbIJXx9DqqT5yyl\n", "7bOlSg4ER9n/hkLBG2j/boMotCQ2X6wu1GEreqDCt+0=\n"));
            int size3 = arrayListM7469.size();
            int i3 = 0;
            while (i3 < size3) {
                android.view.View view3 = arrayListM7469.get(i3);
                i3++;
                view3.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74610 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("U1QrMqKRuXMeNJJ5\n", "MD1ZUdfi6gJrVeAcZQNjw2+ubzkKh8bp31ktwm1lrLk=\n"));
            int size4 = arrayListM74610.size();
            int i4 = 0;
            while (i4 < size4) {
                android.view.View view4 = arrayListM74610.get(i4);
                i4++;
                view4.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74611 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("3YYqV7EhLpBxMebLG3BM\n", "vOVePsdIWuk1RIisfh8iLWmLA+3iJfEFNwm3LaKEZrg=\n"));
            int size5 = arrayListM74611.size();
            int i5 = 0;
            while (i5 < size5) {
                android.view.View view5 = arrayListM74611.get(i5);
                i5++;
                view5.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74612 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("umx6hC9i8wN7c9QJFW2SpA==\n", "2w8O7VkLh3o/BrpucAL8ljb3x5Hl5pwz1DN6rpqEc8Q=\n"));
            int size6 = arrayListM74612.size();
            int i6 = 0;
            while (i6 < size6) {
                android.view.View view6 = arrayListM74612.get(i6);
                i6++;
                view6.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74613 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("N5Dk3jCk/KTFOMU8M02tP0EBKw==\n", "VvOQt0bNiN2BTatbViLDDnExGTWU6O4H+UCzCq/L7Oc=\n"));
            int size7 = arrayListM74613.size();
            int i7 = 0;
            while (i7 < size7) {
                android.view.View view7 = arrayListM74613.get(i7);
                i7++;
                view7.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74614 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("6LUnlIzHc8V/eyY6RuDXZYjEbA==\n", "idZT/fquB7w7DkhdI4+5Vb/0XxBvrPfhh/G8Qe1T6/M=\n"));
            int size8 = arrayListM74614.size();
            int i8 = 0;
            while (i8 < size8) {
                android.view.View view8 = arrayListM74614.get(i8);
                i8++;
                view8.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74615 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("65jW/QDeuw==\n", "nPG6mU2/yyONB8hhOzWezLODkSS3zzMYGSEKnLG+RtQ=\n"));
            int size9 = arrayListM74615.size();
            int i9 = 0;
            while (i9 < size9) {
                android.view.View view9 = arrayListM74615.get(i9);
                i9++;
                view9.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74616 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("dXEufpgYY2zA5H/sUZ8=\n", "BgFLHfF5Dyi1ihiJPvGzmOdTH4Ekwnh3NWU0nRn9XS4=\n"));
            int size10 = arrayListM74616.size();
            int i10 = 0;
            while (i10 < size10) {
                android.view.View view10 = arrayListM74616.get(i10);
                i10++;
                view10.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74617 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("p3ynLE+JyWgQrN4B\n", "0BPVQCvNvAZ3ybFvC+juOirgIpQFAH1k52nv/FbbXTE=\n"));
            int size11 = arrayListM74617.size();
            int i11 = 0;
            while (i11 < size11) {
                android.view.View view11 = arrayListM74617.get(i11);
                i11++;
                view11.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74618 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("oG1n1c+HCYroj9b6OH0I\n", "zAwJsYDhSOiJ4bKVVhhswZjz2+RP99QkgGEePem2mqE=\n"));
            int size12 = arrayListM74618.size();
            int i12 = 0;
            while (i12 < size12) {
                android.view.View view12 = arrayListM74618.get(i12);
                i12++;
                view12.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74619 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("pJMMCOuXjkAfCNEw\n", "wv9tZY7T+y54bb5emLvV6degq6BqP34AXC1VFa//w7U=\n"));
            int size13 = arrayListM74619.size();
            int i13 = 0;
            while (i13 < size13) {
                android.view.View view13 = arrayListM74619.get(i13);
                i13++;
                view13.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74620 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("S3W15mZHp+HY08sCw+E3\n", "PwfUjwguyYacpqVlpo5Zih6dk21pAgRO3JbbsHqvnUk=\n"));
            int size14 = arrayListM74620.size();
            int i14 = 0;
            while (i14 < size14) {
                android.view.View view14 = arrayListM74620.get(i14);
                i14++;
                view14.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74621 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("/FbRHVAZzX+XmNI=\n", "iz+9eRRsoxjy97zoP6j4yXlwpjc3gJsKZNVXlO0s+1s=\n"));
            int size15 = arrayListM74621.size();
            int i15 = 0;
            while (i15 < size15) {
                android.view.View view15 = arrayListM74621.get(i15);
                i15++;
                view15.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74622 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("XtCAl2BawNAKkgo=\n", "P7zi/g41grF5+2RicbGoddp8lIz7pySJ1kREi2WZ3ak=\n"));
            int size16 = arrayListM74622.size();
            int i16 = 0;
            while (i16 < size16) {
                android.view.View view16 = arrayListM74622.get(i16);
                i16++;
                view16.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74623 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("lmhwT0nooyPFn3bluug=\n", "9wYEDCiexmyj3B6E1ZvJI5SV/Q74vj8mOl5apXrsEBw=\n"));
            int size17 = arrayListM74623.size();
            int i17 = 0;
            while (i17 < size17) {
                android.view.View view17 = arrayListM74623.get(i17);
                i17++;
                view17.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74624 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("obMbjwfXxf78e6c=\n", "zdJ160ixgZuRFMmTVmdbplc2WqSfqAMDi5p4E23YI4o=\n"));
            int size18 = arrayListM74624.size();
            int i18 = 0;
            while (i18 < size18) {
                android.view.View view18 = arrayListM74624.get(i18);
                i18++;
                view18.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74625 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("WIVLumfvDPwlgU4=\n", "Mesb1gaMabFK5StWKZ6WwUf0PWhsaAqeBr3pe7vm9cQ=\n"));
            int size19 = arrayListM74625.size();
            int i19 = 0;
            while (i19 < size19) {
                android.view.View view19 = arrayListM74625.get(i19);
                i19++;
                view19.setVisibility(0);
            }
            java.util.ArrayList<android.view.View> arrayListM74626 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("j3WvbP+SoRDjzhNca8M=\n", "4RrbJZHCzXGAq14zD6Z734POI86WVZss5YU1aum9aS8=\n"));
            int size20 = arrayListM74626.size();
            int i20 = 0;
            while (i20 < size20) {
                android.view.View view20 = arrayListM74626.get(i20);
                i20++;
                view20.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74627 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("6SjL004vBg==\n", "j0G4uydBYevP1GdvL0IG4VfxANUxT6dEFO7bxc6SUPU=\n"));
            int size21 = arrayListM74627.size();
            int i21 = 0;
            while (i21 < size21) {
                android.view.View view21 = arrayListM74627.get(i21);
                i21++;
                view21.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74628 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("pB9xjDk46BHxwJQDM4Qhyg==\n", "wWsU/ldZhEKfr+NlWuFNrkicCYamLaMMoXCy5xXbnIQ=\n"));
            int size22 = arrayListM74628.size();
            int i22 = 0;
            while (i22 < size22) {
                android.view.View view22 = arrayListM74628.get(i22);
                i22++;
                view22.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74629 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("9Gfwo1+DGC4TE9UO3cwODRY=\n", "nA6UxzrtXFxydLpgjaBvbnO9FlLU7TCvY+694j0O5xM=\n"));
            int size23 = arrayListM74629.size();
            int i23 = 0;
            while (i23 < size23) {
                android.view.View view23 = arrayListM74629.get(i23);
                i23++;
                view23.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74630 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("KzFKiNPvl16VZ4KXnSa5OOqyTY0=\n", "Ql8+7aGL/jPwCfH+8kjYVLjbK/njcIGhvC74QbzTgJs=\n"));
            int size24 = arrayListM74630.size();
            int i24 = 0;
            while (i24 < size24) {
                android.view.View view24 = arrayListM74630.get(i24);
                i24++;
                view24.setVisibility(8);
            }
            java.util.ArrayList<android.view.View> arrayListM74631 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("Wea3zl2j1zvEtpP+\n", "Po/FrzPnolWj0/yQn+1xnAwJyPez9XwuUJNJ3yr4s64=\n"));
            int size25 = arrayListM74631.size();
            int i25 = 0;
            while (i25 < size25) {
                android.view.View view25 = arrayListM74631.get(i25);
                i25++;
                view25.setVisibility(8);
            }
            com.google.android.flexbox.FlexboxLayout flexboxLayout = (com.google.android.flexbox.FlexboxLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.fl_game_settings);
            android.view.View viewFindViewById = viewGroup.findViewById(com.lineagem.botv3.R.id.divider_game_settings);
            flexboxLayout.setVisibility(8);
            viewFindViewById.setVisibility(8);
        } else {
            java.util.ArrayList<android.view.View> arrayListM74632 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("N7D9Umc/RuEohnA=\n", "Xt6tPgZcI6xH4hXCl0w6SndGbxrR2NMJonXOEpZtYtg=\n"));
            int size26 = arrayListM74632.size();
            int i26 = 0;
            while (i26 < size26) {
                android.view.View view26 = arrayListM74632.get(i26);
                i26++;
                view26.setVisibility(8);
            }
        }
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_schedule_detail_map_type);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_schedule_detail_map);
        appCompatSpinner2.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0791(appCompatSpinner, appCompatSpinner2, viewGroup));
        appCompatSpinner.setOnItemSelectedListener(new com.lineagem.botv3.service.FloatingViewService.C0792(viewGroup, appCompatSpinner2, c0728));
        appCompatSpinner.setSelection(c0728.m3677());
        final androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_schedule_detail_start_time);
        appCompatButton.setText(c0728.m3646());
        final androidx.appcompat.widget.AppCompatButton appCompatButton2 = (androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_schedule_detail_finish_time);
        appCompatButton2.setText(c0728.m3648());
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_schedule_duration);
        appCompatCheckBox.setChecked(c0728.m3642());
        final android.widget.EditText editText = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_schedule_duration_minute);
        editText.setText(java.lang.String.valueOf(c0728.m3695()));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_in_place_trial_dungeon);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox3 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_in_place_world_boss);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox4 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_in_place_bm_shop);
        appCompatCheckBox2.setChecked(scheduleSettingM3684.f3160);
        appCompatCheckBox3.setChecked(scheduleSettingM3684.f3158);
        appCompatCheckBox4.setChecked(scheduleSettingM3684.f3159);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox5 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_rare);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox6 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_unique);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox7 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_black_dragon);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox8 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_serina);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox9 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_legend);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox10 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_epic);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox11 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fishing_rod_activity);
        appCompatCheckBox5.setChecked(scheduleSettingM3684.f3313);
        appCompatCheckBox6.setChecked(scheduleSettingM3684.f3311);
        appCompatCheckBox7.setChecked(scheduleSettingM3684.f3308);
        appCompatCheckBox8.setChecked(scheduleSettingM3684.f3310);
        appCompatCheckBox9.setChecked(scheduleSettingM3684.f3312);
        appCompatCheckBox10.setChecked(scheduleSettingM3684.f3307);
        appCompatCheckBox11.setChecked(scheduleSettingM3684.f3309);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox12 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_quest_completed);
        appCompatCheckBox12.setChecked(scheduleSettingM3684.f3184);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox13 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_quest_completed_activity_dungeon);
        appCompatCheckBox13.setChecked(scheduleSettingM3684.f3179);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox14 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_quest_completed_activity_dungeon_2);
        appCompatCheckBox14.setChecked(scheduleSettingM3684.f3182);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox15 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_quest_completed_training_dungeon);
        appCompatCheckBox15.setChecked(scheduleSettingM3684.f3187);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox16 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_quest_completed_flame_dungeon);
        appCompatCheckBox16.setChecked(scheduleSettingM3684.f3180);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox17 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_quest_completed_past_talking_island);
        appCompatCheckBox17.setChecked(scheduleSettingM3684.f3178);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox18 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_hidden_forest_npc);
        appCompatCheckBox18.setChecked(scheduleSettingM3684.f3304);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox19 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_finish_when_routine_completed);
        appCompatCheckBox19.setChecked(scheduleSettingM3684.f3188);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox20 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_max_number_of_entries);
        appCompatCheckBox20.setChecked(scheduleSettingM3684.f3303);
        final android.widget.EditText editText2 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_max_number_of_entries);
        editText2.setText(java.lang.String.valueOf(scheduleSettingM3684.f3302));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox21 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_time_refill_gem);
        appCompatCheckBox21.setChecked(scheduleSettingM3684.f3224);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox22 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_flame_dungeon_check_time);
        appCompatCheckBox22.setChecked(scheduleSettingM3684.f3233);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox23 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_teleport_using_diamond);
        appCompatCheckBox23.setChecked(scheduleSettingM3684.f3157);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox24 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_teleport_via_quest);
        appCompatCheckBox24.setChecked(scheduleSettingM3684.f3228);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox25 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_blessed_teleport);
        appCompatCheckBox25.setChecked(scheduleSettingM3684.f3252);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner3 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_blessed_teleport);
        appCompatSpinner3.setSelection(scheduleSettingM3684.f3251);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox26 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_arrive_teleport);
        appCompatCheckBox26.setChecked(scheduleSettingM3684.f3156);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox27 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_teleport_periodically);
        appCompatCheckBox27.setChecked(scheduleSettingM3684.f3192);
        final android.widget.EditText editText3 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_teleport_periodically_minute);
        editText3.setText(java.lang.String.valueOf(scheduleSettingM3684.f3191));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox28 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_recorded_path);
        appCompatCheckBox28.setChecked(scheduleSettingM3684.f3255);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner4 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_recorded_path);
        appCompatSpinner4.setAdapter((android.widget.SpinnerAdapter) f3519);
        appCompatSpinner4.setSelection(scheduleSettingM3684.f3254);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox29 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_range);
        appCompatCheckBox29.setChecked(scheduleSettingM3684.f3315);
        final android.widget.EditText editText4 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_range);
        editText4.setText(java.lang.String.valueOf(scheduleSettingM3684.f3314));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox30 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_pos);
        appCompatCheckBox30.setChecked(scheduleSettingM3684.f3194);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner5 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_lock_pos_mode);
        appCompatSpinner5.setSelection(scheduleSettingM3684.f3193);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox31 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_restart_range);
        appCompatCheckBox31.setChecked(scheduleSettingM3684.f3306);
        final android.widget.EditText editText5 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_restart_range);
        editText5.setText(java.lang.String.valueOf(scheduleSettingM3684.f3305));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox32 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_when_switch);
        appCompatCheckBox32.setChecked(scheduleSettingM3684.f3155);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox33 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_clear_monster);
        appCompatCheckBox33.setChecked(scheduleSettingM3684.f3197);
        final android.widget.EditText editText6 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_clear_monster);
        editText6.setText(java.lang.String.valueOf(scheduleSettingM3684.f3196));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox34 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_turn_on_auto_when_stuck);
        appCompatCheckBox34.setChecked(scheduleSettingM3684.f3195);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox35 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_speed_3x_when_pathfinding);
        appCompatCheckBox35.setChecked(scheduleSettingM3684.f3212);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox36 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_teleport_to_npc);
        appCompatCheckBox36.setChecked(scheduleSettingM3684.f3151NPC);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox37 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_skip_world_boss);
        appCompatCheckBox37.setChecked(scheduleSettingM3684.f3301);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox38 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_albino_basin_powder);
        appCompatCheckBox38.setChecked(scheduleSettingM3684.f3267);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox39 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_memory_island_growth_potion);
        appCompatCheckBox39.setChecked(scheduleSettingM3684.f3295);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox40 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_monster_amount_teleport);
        appCompatCheckBox40.setChecked(scheduleSettingM3684.f3215);
        final android.widget.EditText editText7 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_monster_amount_teleport);
        editText7.setText(java.lang.String.valueOf(scheduleSettingM3684.f3214));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox41 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_manner_mode);
        appCompatCheckBox41.setChecked(scheduleSettingM3684.f3253);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox42 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_aggressive_monster_priority);
        appCompatCheckBox42.setChecked(scheduleSettingM3684.f3153);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox43 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_party_mode);
        appCompatCheckBox43.setChecked(scheduleSettingM3684.f3262);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox44 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_equip_set);
        appCompatCheckBox44.setChecked(scheduleSettingM3684.f3322);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner6 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_lock_equip_set);
        appCompatSpinner6.setSelection(scheduleSettingM3684.f3321);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox45 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_equip_projectile);
        appCompatCheckBox45.setChecked(scheduleSettingM3684.f3294);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner7 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_equip_projectile);
        appCompatSpinner7.setSelection(scheduleSettingM3684.f3293);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox46 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_equip);
        appCompatCheckBox46.setChecked(scheduleSettingM3684.f3323);
        final android.widget.EditText editText8 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_lock_equip);
        editText8.setText(android.text.TextUtils.join(p067.C1497.m6528("vw==\n", "kw794SuRiCgPni/iMiqoWjwBmfouuSTNG9GCROwuHpI=\n"), scheduleSettingM3684.f3320));
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_lock_equip_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㷘
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view27) {
                this.f9581.m4152(editText8, view27);
            }
        });
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox47 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_appellation);
        appCompatCheckBox47.setChecked(scheduleSettingM3684.f3317);
        final android.widget.EditText editText9 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_lock_appellation);
        editText9.setText(scheduleSettingM3684.f3316);
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_lock_appellation_select)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㿊
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view27) {
                this.f9597.m4213(editText9, view27);
            }
        });
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox48 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_class_card);
        appCompatCheckBox48.setChecked(scheduleSettingM3684.f3324);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner8 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_lock_class_card);
        appCompatSpinner8.setAdapter((android.widget.SpinnerAdapter) this.f3524);
        appCompatSpinner8.setSelection(scheduleSettingM3684.f3325);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox49 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_magic_doll);
        appCompatCheckBox49.setChecked(scheduleSettingM3684.f3326);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner9 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_lock_magic_doll);
        appCompatSpinner9.setAdapter((android.widget.SpinnerAdapter) this.f3549);
        appCompatSpinner9.setSelection(scheduleSettingM3684.f3327);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox50 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_lock_holy_stuff);
        appCompatCheckBox50.setChecked(scheduleSettingM3684.f3318);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner10 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_lock_holy_stuff);
        appCompatSpinner10.setAdapter((android.widget.SpinnerAdapter) this.f3534);
        appCompatSpinner10.setSelection(scheduleSettingM3684.f3319);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox51 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_poison_potion);
        appCompatCheckBox51.setChecked(scheduleSettingM3684.f3263);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner11 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_poison_potion);
        appCompatSpinner11.setSelection(scheduleSettingM3684.f3264);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox52 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_petrified_potion);
        appCompatCheckBox52.setChecked(scheduleSettingM3684.f3265);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner12 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_petrified_potion);
        appCompatSpinner12.setSelection(scheduleSettingM3684.f3266);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox53 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_dragon_pearl);
        appCompatCheckBox53.setChecked(scheduleSettingM3684.f3343);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox54 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_battle_scroll);
        appCompatCheckBox54.setChecked(scheduleSettingM3684.f3213);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox55 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_defense_scroll);
        appCompatCheckBox55.setChecked(scheduleSettingM3684.f3333);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox56 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_enchant_weapon);
        appCompatCheckBox56.setChecked(scheduleSettingM3684.f3336);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox57 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_enchant_status);
        appCompatCheckBox57.setChecked(scheduleSettingM3684.f3334);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner13 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_enchant_status);
        appCompatSpinner13.setSelection(scheduleSettingM3684.f3335);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox58 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_blessed_armor);
        appCompatCheckBox58.setChecked(scheduleSettingM3684.f3328);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner14 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_blessed_armor);
        appCompatSpinner14.setSelection(scheduleSettingM3684.f3329);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox59 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_food);
        appCompatCheckBox59.setChecked(scheduleSettingM3684.f3337);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner15 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_food);
        appCompatSpinner15.setSelection(scheduleSettingM3684.f3338);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox60 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_activity_scroll);
        appCompatCheckBox60.setChecked(scheduleSettingM3684.f3229);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner16 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_activity_scroll);
        appCompatSpinner16.setSelection(scheduleSettingM3684.f3230);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox61 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_activity_buff_potion);
        appCompatCheckBox61.setChecked(scheduleSettingM3684.f3231);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox62 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_exp_buff_scroll);
        appCompatCheckBox62.setChecked(scheduleSettingM3684.f3216);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox63 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_exp_buff_potion_10_percent);
        appCompatCheckBox63.setChecked(scheduleSettingM3684.f3217);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox64 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_exp_buff_potion);
        appCompatCheckBox64.setChecked(scheduleSettingM3684.f3154);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox65 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_activity_dragonbox);
        appCompatCheckBox65.setChecked(scheduleSettingM3684.f3344);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner17 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_activity_dragonbox);
        appCompatSpinner17.setSelection(scheduleSettingM3684.f3345);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox66 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_growth_potion_albino);
        appCompatCheckBox66.setChecked(scheduleSettingM3684.f3296);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox67 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_growth_potion_fishing);
        appCompatCheckBox67.setChecked(scheduleSettingM3684.f3339);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox68 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_growth_potion_void);
        appCompatCheckBox68.setChecked(scheduleSettingM3684.f3268);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox69 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_growth_potion_nemesis);
        appCompatCheckBox69.setChecked(scheduleSettingM3684.f3232);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox70 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_magic_shield);
        appCompatCheckBox70.setChecked(scheduleSettingM3684.f3341);
        final android.widget.EditText editText10 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_magic_shield);
        editText10.setText(java.lang.String.valueOf(scheduleSettingM3684.f3340));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner18 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_magic_shield);
        appCompatSpinner18.setSelection(scheduleSettingM3684.f3342);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox71 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_fill_leaf);
        appCompatCheckBox71.setChecked(scheduleSettingM3684.f3225);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox72 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_not_using_activate_skill);
        appCompatCheckBox72.setChecked(scheduleSettingM3684.f3152);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox73 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_teleport_when_low_hp);
        appCompatCheckBox73.setChecked(scheduleSettingM3684.f3274);
        final android.widget.EditText editText11 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_teleport_when_low_hp);
        editText11.setText(java.lang.String.valueOf(scheduleSettingM3684.f3273));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox74 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_on_off_skill);
        appCompatCheckBox74.setChecked(scheduleSettingM3684.f3331);
        final android.widget.EditText editText12 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_on_off_skill_mp);
        editText12.setText(java.lang.String.valueOf(scheduleSettingM3684.f3332));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner19 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_on_off_skill);
        appCompatSpinner19.setSelection(scheduleSettingM3684.f3330);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox75 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_range_on_off_skill);
        appCompatCheckBox75.setChecked(scheduleSettingM3684.f3261);
        final android.widget.EditText editText13 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_range_on_off_skill_amount);
        editText13.setText(java.lang.String.valueOf(scheduleSettingM3684.f3258));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner20 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_range_on_off_skill);
        appCompatSpinner20.setSelection(scheduleSettingM3684.f3260);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox76 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_range_on_off_skill_2);
        appCompatCheckBox76.setChecked(scheduleSettingM3684.f3256);
        final android.widget.EditText editText14 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_range_on_off_skill_amount_2);
        editText14.setText(java.lang.String.valueOf(scheduleSettingM3684.f3257));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner21 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_range_on_off_skill_2);
        appCompatSpinner21.setSelection(scheduleSettingM3684.f3259);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox77 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_gunner_magic_bullet);
        appCompatCheckBox77.setChecked(scheduleSettingM3684.f3226);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner22 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_gunner_magic_bullet_type);
        appCompatSpinner22.setSelection(scheduleSettingM3684.f3227);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox78 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_berserker_dragon_mastery);
        appCompatCheckBox78.setChecked(scheduleSettingM3684.f3346);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner23 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_berserker_dragon_mastery_type);
        appCompatSpinner23.setSelection(scheduleSettingM3684.f3347);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox79 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_exception_attack);
        appCompatCheckBox79.setChecked(scheduleSettingM3684.f3248);
        final android.widget.EditText editText15 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_exception_attack);
        editText15.setText(java.lang.String.valueOf(scheduleSettingM3684.f3247));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox80 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_exception_exp);
        appCompatCheckBox80.setChecked(scheduleSettingM3684.f3250);
        final android.widget.EditText editText16 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_exception_exp);
        editText16.setText(java.lang.String.valueOf(scheduleSettingM3684.f3249));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox81 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_potion);
        appCompatCheckBox81.setChecked(scheduleSettingM3684.f3286);
        final android.widget.EditText editText17 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_replenish_potion_amount);
        editText17.setText(java.lang.String.valueOf(scheduleSettingM3684.f3283));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox82 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_potion_weight);
        appCompatCheckBox82.setChecked(scheduleSettingM3684.f3285);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner24 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_replenish_potion_weight);
        appCompatSpinner24.setSelection(scheduleSettingM3684.f3284);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox83 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_large_potion);
        appCompatCheckBox83.setChecked(scheduleSettingM3684.f3278);
        final android.widget.EditText editText18 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_replenish_large_potion_amount);
        editText18.setText(java.lang.String.valueOf(scheduleSettingM3684.f3275));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox84 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_large_potion_weight);
        appCompatCheckBox84.setChecked(scheduleSettingM3684.f3277);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner25 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_replenish_large_potion_weight);
        appCompatSpinner25.setSelection(scheduleSettingM3684.f3276);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox85 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_ultimate_potion);
        appCompatCheckBox85.setChecked(scheduleSettingM3684.f3282);
        final android.widget.EditText editText19 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_replenish_ultimate_potion_amount);
        editText19.setText(java.lang.String.valueOf(scheduleSettingM3684.f3279));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox86 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_ultimate_potion_weight);
        appCompatCheckBox86.setChecked(scheduleSettingM3684.f3281);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner26 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_replenish_ultimate_potion_weight);
        appCompatSpinner26.setSelection(scheduleSettingM3684.f3280);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox87 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_forgotten_island_scroll);
        appCompatCheckBox87.setChecked(scheduleSettingM3684.f3292);
        final android.widget.EditText editText20 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_replenish_forgotten_island_scroll_amount);
        editText20.setText(java.lang.String.valueOf(scheduleSettingM3684.f3291));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox88 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_memory_island_potion);
        appCompatCheckBox88.setChecked(scheduleSettingM3684.f3290);
        final android.widget.EditText editText21 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_replenish_memory_island_potion_amount);
        editText21.setText(java.lang.String.valueOf(scheduleSettingM3684.f3289));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox89 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_replenish_memory_island_growth_potion);
        appCompatCheckBox89.setChecked(scheduleSettingM3684.f3288);
        final android.widget.EditText editText22 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_replenish_memory_island_growth_potion_amount);
        editText22.setText(java.lang.String.valueOf(scheduleSettingM3684.f3287));
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox90 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_skilltree_zoewoo);
        appCompatCheckBox90.setChecked(scheduleSettingM3684.f3165);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner27 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_skilltree_zoewoo);
        appCompatSpinner27.setSelection(scheduleSettingM3684.f3166);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox91 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_skilltree_atune);
        appCompatCheckBox91.setChecked(scheduleSettingM3684.f3169);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner28 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_skilltree_atune);
        appCompatSpinner28.setSelection(scheduleSettingM3684.f3170);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox92 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_skilltree_crister);
        appCompatCheckBox92.setChecked(scheduleSettingM3684.f3167);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner29 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_skilltree_crister);
        appCompatSpinner29.setSelection(scheduleSettingM3684.f3168);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox93 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_skilltree_ecilote);
        appCompatCheckBox93.setChecked(scheduleSettingM3684.f3161);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner30 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_skilltree_ecilote);
        appCompatSpinner30.setSelection(scheduleSettingM3684.f3162);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox94 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_skilltree_kerenis);
        appCompatCheckBox94.setChecked(scheduleSettingM3684.f3163);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner31 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_skilltree_kerenis);
        appCompatSpinner31.setSelection(scheduleSettingM3684.f3164);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox95 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_along_path);
        appCompatCheckBox95.setChecked(scheduleSettingM3684.f3300);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner32 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_along_path_mode);
        appCompatSpinner32.setSelection(scheduleSettingM3684.f3298);
        final android.widget.EditText editText23 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_along_path_timeout);
        editText23.setText(java.lang.String.valueOf(scheduleSettingM3684.f3299));
        final android.widget.EditText editText24 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_along_path_coordinate);
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        java.util.Iterator<android.graphics.Point> it = scheduleSettingM3684.f3297.iterator();
        while (it.hasNext()) {
            java.util.Iterator<android.graphics.Point> it2 = it;
            android.graphics.Point next = it.next();
            sb.append(next.x + p067.C1497.m6528("rQ==\n", "gRB7cMgOnq+x5Q/trWh71R61bugcYWUM+ffvW+WA3b0=\n") + next.y + p067.C1497.m6528("Rg==\n", "fSnraJXVLVEU+0AQnHE8qq8nBNQ6MmXYgNRBWxBfs3w=\n"));
            appCompatCheckBox8 = appCompatCheckBox8;
            it = it2;
            appCompatCheckBox9 = appCompatCheckBox9;
            appCompatCheckBox10 = appCompatCheckBox10;
        }
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox96 = appCompatCheckBox8;
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox97 = appCompatCheckBox9;
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox98 = appCompatCheckBox10;
        if (sb.length() > 0) {
            sb.setLength(sb.length() - 1);
        }
        editText24.setText(sb.toString());
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_along_path_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䆛
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view27) {
                new p138.AsyncTaskC2625(new p138.AsyncTaskC2625.InterfaceC2626() { // from class: 㒌.䈻
                    @Override // p138.AsyncTaskC2625.InterfaceC2626
                    /* JADX INFO: renamed from: Ⲩ */
                    public final void mo7123(p095.C2017 c2017) {
                        com.lineagem.botv3.service.FloatingViewService.m4121(editText, c2017);
                    }
                }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_along_path_copy)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᔫ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view27) {
                this.f9231.m4142(editText24, view27);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_along_path_clear)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ܓ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view27) {
                editText24.setText("");
            }
        });
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox99 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_hostile);
        appCompatCheckBox99.setChecked(scheduleSettingM3684.f3223);
        final android.widget.EditText editText25 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_hostile_distance);
        editText25.setText(java.lang.String.valueOf(scheduleSettingM3684.f3222));
        final android.widget.EditText editText26 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_hostile_number);
        editText26.setText(java.lang.String.valueOf(scheduleSettingM3684.f3220));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner33 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_hostile_action);
        appCompatSpinner33.setSelection(scheduleSettingM3684.f3221);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox100 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_guild_blacklist);
        appCompatCheckBox100.setChecked(scheduleSettingM3684.f3272);
        final android.widget.EditText editText27 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_guild_blacklist_distance);
        editText27.setText(java.lang.String.valueOf(scheduleSettingM3684.f3271));
        final android.widget.EditText editText28 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_guild_blacklist_number);
        editText28.setText(java.lang.String.valueOf(scheduleSettingM3684.f3269));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner34 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_guild_blacklist_action);
        appCompatSpinner34.setSelection(scheduleSettingM3684.f3270);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox101 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_player_blacklist);
        appCompatCheckBox101.setChecked(scheduleSettingM3684.f3246);
        final android.widget.EditText editText29 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_player_blacklist_distance);
        editText29.setText(java.lang.String.valueOf(scheduleSettingM3684.f3245));
        final android.widget.EditText editText30 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_player_blacklist_number);
        editText30.setText(java.lang.String.valueOf(scheduleSettingM3684.f3243));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner35 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_player_blacklist_action);
        appCompatSpinner35.setSelection(scheduleSettingM3684.f3244);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox102 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_move_hostile);
        appCompatCheckBox102.setChecked(scheduleSettingM3684.f3203);
        final android.widget.EditText editText31 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_move_hostile_distance);
        editText31.setText(java.lang.String.valueOf(scheduleSettingM3684.f3202));
        final android.widget.EditText editText32 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_move_hostile_number);
        editText32.setText(java.lang.String.valueOf(scheduleSettingM3684.f3200));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner36 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_move_hostile_action);
        appCompatSpinner36.setSelection(scheduleSettingM3684.f3201);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox103 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_move_guild_blacklist);
        appCompatCheckBox103.setChecked(scheduleSettingM3684.f3211);
        final android.widget.EditText editText33 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_move_guild_blacklist_distance);
        editText33.setText(java.lang.String.valueOf(scheduleSettingM3684.f3210));
        final android.widget.EditText editText34 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_move_guild_blacklist_number);
        editText34.setText(java.lang.String.valueOf(scheduleSettingM3684.f3208));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner37 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_move_guild_blacklist_action);
        appCompatSpinner37.setSelection(scheduleSettingM3684.f3209);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox104 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_move_player_blacklist);
        appCompatCheckBox104.setChecked(scheduleSettingM3684.f3207);
        final android.widget.EditText editText35 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_move_player_blacklist_distance);
        editText35.setText(java.lang.String.valueOf(scheduleSettingM3684.f3206));
        final android.widget.EditText editText36 = (android.widget.EditText) viewGroup.findViewById(com.lineagem.botv3.R.id.edt_protect_move_player_blacklist_number);
        editText36.setText(java.lang.String.valueOf(scheduleSettingM3684.f3204));
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner38 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_move_player_blacklist_action);
        appCompatSpinner38.setSelection(scheduleSettingM3684.f3205);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox105 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_react_attack);
        appCompatCheckBox105.setChecked(scheduleSettingM3684.f3219);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner39 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_react_attack_action);
        appCompatSpinner39.setSelection(scheduleSettingM3684.f3218);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox106 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_protect_react_move_attack);
        appCompatCheckBox106.setChecked(scheduleSettingM3684.f3199);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner40 = (androidx.appcompat.widget.AppCompatSpinner) viewGroup.findViewById(com.lineagem.botv3.R.id.spn_protect_react_move_attack_action);
        appCompatSpinner40.setSelection(scheduleSettingM3684.f3198);
        java.util.ArrayList<android.view.View> arrayListM74633 = p099.C2075.m7467(viewGroup, p067.C1497.m6528("0emx8BkCt1ezxw==\n", "pYDclUlr1DzWtR8i0HK+yzHe22gAf4BIbzQ8htj+htQ=\n"));
        int size27 = arrayListM74633.size();
        int i27 = 0;
        while (i27 < size27) {
            android.view.View view27 = arrayListM74633.get(i27);
            i27++;
            java.util.ArrayList<android.view.View> arrayList = arrayListM74633;
            view27.setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䅗
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view28) {
                    this.f9609.m4219(view28);
                }
            });
            size27 = size27;
            arrayListM74633 = arrayList;
        }
        final android.widget.LinearLayout linearLayout2 = (android.widget.LinearLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.ll_independent_hotkey);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox107 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_independent_hotkey);
        appCompatCheckBox107.setChecked(scheduleSettingM3684.f3237);
        if (appCompatCheckBox107.isChecked()) {
            linearLayout2.setVisibility(0);
        } else {
            linearLayout2.setVisibility(8);
        }
        appCompatCheckBox107.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: 㒌.ฝ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z2) {
                com.lineagem.botv3.service.FloatingViewService.m4046(linearLayout2, compoundButton, z2);
            }
        });
        appCompatCheckBox107.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: 㒌.わ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z2) {
                com.lineagem.botv3.service.FloatingViewService.m3999(linearLayout2, compoundButton, z2);
            }
        });
        com.lineagem.botv3.view.ExpandableHotkeyView expandableHotkeyView = (com.lineagem.botv3.view.ExpandableHotkeyView) viewGroup.findViewById(com.lineagem.botv3.R.id.xsv_hotkey_list);
        final p016.C0958 c0958 = new p016.C0958(this);
        for (java.util.Iterator<com.lineagem.botv3.model.C0742> it3 = scheduleSettingM3684.f3236.iterator(); it3.hasNext(); it3 = it3) {
            c0958.m4728(it3.next());
        }
        expandableHotkeyView.setAdapter(c0958);
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_hotkey_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㧷
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view28) {
                c0958.m4728(new com.lineagem.botv3.model.C0742());
            }
        });
        final android.widget.LinearLayout linearLayout3 = (android.widget.LinearLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.ll_independent_attack_skill);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox108 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_independent_attack_skill);
        appCompatCheckBox108.setChecked(scheduleSettingM3684.f3239);
        if (appCompatCheckBox108.isChecked()) {
            linearLayout3.setVisibility(0);
        } else {
            linearLayout3.setVisibility(8);
        }
        appCompatCheckBox108.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: 㒌.㬸
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z2) {
                com.lineagem.botv3.service.FloatingViewService.m4112(linearLayout3, compoundButton, z2);
            }
        });
        com.lineagem.botv3.view.ExpandableSkillView expandableSkillView = (com.lineagem.botv3.view.ExpandableSkillView) viewGroup.findViewById(com.lineagem.botv3.R.id.xsv_attack_skill_list);
        final p016.C0933 c0933 = new p016.C0933(this);
        for (java.util.Iterator<com.lineagem.botv3.model.C0743> it4 = scheduleSettingM3684.f3238.iterator(); it4.hasNext(); it4 = it4) {
            c0933.m4728(it4.next());
        }
        expandableSkillView.setAdapter(c0933);
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_attack_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䊌
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view28) {
                c0933.m4728(new com.lineagem.botv3.model.C0743());
            }
        });
        final android.widget.LinearLayout linearLayout4 = (android.widget.LinearLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.ll_independent_buff_skill);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox109 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_independent_buff_skill);
        appCompatCheckBox109.setChecked(scheduleSettingM3684.f3235BUFF);
        if (appCompatCheckBox109.isChecked()) {
            linearLayout4.setVisibility(0);
        } else {
            linearLayout4.setVisibility(8);
        }
        appCompatCheckBox109.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: 㒌.ⱍ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z2) {
                com.lineagem.botv3.service.FloatingViewService.m3982(linearLayout4, compoundButton, z2);
            }
        });
        com.lineagem.botv3.view.ExpandableBuffSkillView expandableBuffSkillView = (com.lineagem.botv3.view.ExpandableBuffSkillView) viewGroup.findViewById(com.lineagem.botv3.R.id.xsv_buff_skill_list);
        final p016.C0963 c0963 = new p016.C0963(this);
        for (java.util.Iterator<com.lineagem.botv3.model.C0753> it5 = scheduleSettingM3684.f3234BUFF.iterator(); it5.hasNext(); it5 = it5) {
            c0963.m4800(it5.next());
        }
        expandableBuffSkillView.setAdapter(c0963);
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_buff_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㫗
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view28) {
                c0963.m4800(new com.lineagem.botv3.model.C0753());
            }
        });
        final android.widget.LinearLayout linearLayout5 = (android.widget.LinearLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.ll_independent_range_skill);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox110 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_independent_range_skill);
        appCompatCheckBox110.setChecked(scheduleSettingM3684.f3241);
        if (appCompatCheckBox110.isChecked()) {
            linearLayout5.setVisibility(0);
        } else {
            linearLayout5.setVisibility(8);
        }
        appCompatCheckBox110.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: 㒌.Խ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z2) {
                com.lineagem.botv3.service.FloatingViewService.m4064(linearLayout5, compoundButton, z2);
            }
        });
        com.lineagem.botv3.view.ExpandableSkillRangeView expandableSkillRangeView = (com.lineagem.botv3.view.ExpandableSkillRangeView) viewGroup.findViewById(com.lineagem.botv3.R.id.xsv_range_skill_list);
        final p016.C0898 c0898 = new p016.C0898(this);
        for (java.util.Iterator<com.lineagem.botv3.model.C0738> it6 = scheduleSettingM3684.f3240.iterator(); it6.hasNext(); it6 = it6) {
            c0898.m4704(it6.next());
        }
        expandableSkillRangeView.setAdapter(c0898);
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_range_skill_list_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᜩ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view28) {
                c0898.m4704(new com.lineagem.botv3.model.C0738());
            }
        });
        final android.widget.LinearLayout linearLayout6 = (android.widget.LinearLayout) viewGroup.findViewById(com.lineagem.botv3.R.id.ll_independent_protect);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox111 = (androidx.appcompat.widget.AppCompatCheckBox) viewGroup.findViewById(com.lineagem.botv3.R.id.chk_independent_protect);
        appCompatCheckBox111.setChecked(scheduleSettingM3684.f3242);
        if (appCompatCheckBox111.isChecked()) {
            linearLayout6.setVisibility(0);
        } else {
            linearLayout6.setVisibility(8);
        }
        appCompatCheckBox111.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: 㒌.䅮
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z2) {
                com.lineagem.botv3.service.FloatingViewService.m4133(linearLayout6, scrollView, compoundButton, z2);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewGroup.findViewById(com.lineagem.botv3.R.id.btn_schedule_detail_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㭈
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view28) {
                this.f9436.m4183(appCompatSpinner2, c0728, appCompatSpinner, appCompatButton, appCompatButton2, appCompatCheckBox, editText, scheduleSettingM3684, appCompatCheckBox2, appCompatCheckBox3, appCompatCheckBox4, appCompatCheckBox5, appCompatCheckBox6, appCompatCheckBox7, appCompatCheckBox96, appCompatCheckBox97, appCompatCheckBox98, appCompatCheckBox11, appCompatCheckBox12, appCompatCheckBox13, appCompatCheckBox14, appCompatCheckBox15, appCompatCheckBox16, appCompatCheckBox17, appCompatCheckBox18, appCompatCheckBox19, appCompatCheckBox20, editText2, appCompatCheckBox21, appCompatCheckBox22, appCompatCheckBox23, appCompatCheckBox24, appCompatCheckBox25, appCompatSpinner3, appCompatCheckBox28, appCompatSpinner4, appCompatCheckBox26, appCompatCheckBox27, editText3, appCompatCheckBox29, editText4, appCompatCheckBox30, appCompatSpinner5, appCompatCheckBox31, editText5, appCompatCheckBox32, appCompatCheckBox33, editText6, appCompatCheckBox34, appCompatCheckBox35, appCompatCheckBox36, appCompatCheckBox37, appCompatCheckBox38, appCompatCheckBox39, appCompatCheckBox40, editText7, appCompatCheckBox41, appCompatCheckBox42, appCompatCheckBox43, appCompatCheckBox44, appCompatSpinner6, appCompatCheckBox45, appCompatSpinner7, appCompatCheckBox46, editText8, appCompatCheckBox47, editText9, appCompatCheckBox48, appCompatSpinner8, appCompatCheckBox49, appCompatSpinner9, appCompatCheckBox50, appCompatSpinner10, appCompatCheckBox51, appCompatSpinner11, appCompatCheckBox52, appCompatSpinner12, appCompatCheckBox53, appCompatCheckBox54, appCompatCheckBox55, appCompatCheckBox56, appCompatCheckBox57, appCompatSpinner13, appCompatCheckBox58, appCompatSpinner14, appCompatCheckBox59, appCompatSpinner15, appCompatCheckBox60, appCompatSpinner16, appCompatCheckBox61, appCompatCheckBox62, appCompatCheckBox63, appCompatCheckBox64, appCompatCheckBox65, appCompatSpinner17, appCompatCheckBox66, appCompatCheckBox67, appCompatCheckBox68, appCompatCheckBox69, appCompatCheckBox70, editText10, appCompatSpinner18, appCompatCheckBox71, appCompatCheckBox72, appCompatCheckBox73, editText11, appCompatCheckBox74, editText12, appCompatSpinner19, appCompatCheckBox75, editText13, appCompatSpinner20, appCompatCheckBox76, editText14, appCompatSpinner21, appCompatCheckBox77, appCompatSpinner22, appCompatCheckBox78, appCompatSpinner23, appCompatCheckBox95, appCompatSpinner32, editText23, editText24, appCompatCheckBox81, editText17, appCompatCheckBox82, appCompatSpinner24, appCompatCheckBox83, editText18, appCompatCheckBox84, appCompatSpinner25, appCompatCheckBox85, editText19, appCompatCheckBox86, appCompatSpinner26, appCompatCheckBox87, editText20, appCompatCheckBox88, editText21, appCompatCheckBox89, editText22, appCompatCheckBox90, appCompatSpinner27, appCompatCheckBox91, appCompatSpinner28, appCompatCheckBox92, appCompatSpinner29, appCompatCheckBox93, appCompatSpinner30, appCompatCheckBox94, appCompatSpinner31, appCompatCheckBox79, editText15, appCompatCheckBox80, editText16, appCompatCheckBox107, c0958, appCompatCheckBox108, c0933, appCompatCheckBox109, c0963, appCompatCheckBox110, c0898, appCompatCheckBox111, appCompatCheckBox99, editText25, editText26, appCompatSpinner33, appCompatCheckBox100, editText27, editText28, appCompatSpinner34, appCompatCheckBox101, editText29, editText30, appCompatSpinner35, appCompatCheckBox102, editText31, editText32, appCompatSpinner36, appCompatCheckBox103, editText33, editText34, appCompatSpinner37, appCompatCheckBox104, editText35, editText36, appCompatSpinner38, appCompatCheckBox105, appCompatSpinner39, appCompatCheckBox106, appCompatSpinner40, viewGroup, view28);
            }
        });
        m7049().addView(viewGroup, layoutParams);
    }

    /* JADX INFO: renamed from: 㷛, reason: contains not printable characters */
    public final /* synthetic */ void m4242(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, android.widget.EditText editText, android.content.DialogInterface dialogInterface, int i) {
        int selectedItemPosition = appCompatSpinner.getSelectedItemPosition();
        if (selectedItemPosition != 0) {
            if (selectedItemPosition == 1) {
                final java.lang.String string = editText.getText().toString();
                new p138.AsyncTaskC2629(this, new p138.AsyncTaskC2629.InterfaceC2630() { // from class: 㒌.㾪
                    @Override // p138.AsyncTaskC2629.InterfaceC2630
                    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
                    public final void mo7175(java.lang.String[] strArr) {
                        this.f9592.m4182(string, strArr);
                    }
                }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, string);
                return;
            }
            return;
        }
        p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("ElDy2xAc\n", "+vhfPr6GwzUdKmKhyzW1lKQzstcLuQr0Lqc1tV0D4lc=\n") + (appCompatSpinner2.getSelectedItemPosition() + 1) + p067.C1497.m6528("vmKBrA==\n", "kAbg2H3E6Xhea4vaV66SSuer2hKiW2OFGCKFNV8l9lI=\n"));
        if (c2066M7446 == null) {
            m4170(p067.C1497.m6528("9eKtQzWI3KpEogUm/AvlbRveM/dr\n", "E2sTp40FOSL0R4e/GLBYi41Z10zdip1hvzvFuV3aZsg=\n"));
            return;
        }
        p059.C1353 c1353 = (p059.C1353) p086.C1742.m7105(new java.lang.String(android.util.Base64.decode(c2066M7446.m7448(), 2)), p059.C1353.class);
        m3976(c1353, false);
        m4084(m7049(), c1353);
        this.f3535.setText(c2066M7446.m7447());
        m4170(p067.C1497.m6528("PshmrFJE9uq/hpjatB0LTHMJ\n", "1mbmSd3SE2gmYiNnUpWbqfmWWuoCkhZdoZliF6mR4DE=\n"));
    }

    /* JADX INFO: renamed from: 㷹, reason: contains not printable characters */
    public final /* synthetic */ void m4243(androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2, android.widget.EditText editText, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner3, android.view.View view) {
        java.lang.String[] stringArray = getResources().getStringArray(com.lineagem.botv3.R.array.replenish_item_list);
        com.lineagem.botv3.model.C0727 c0727 = new com.lineagem.botv3.model.C0727();
        c0727.m3624(appCompatSpinner.getSelectedItemPosition());
        c0727.m3616(stringArray[appCompatSpinner2.getSelectedItemPosition()]);
        c0727.m3614(m7062(editText.getText().toString()));
        c0727.m3627(appCompatCheckBox.isChecked());
        c0727.m3613(appCompatCheckBox2.isChecked());
        c0727.m3625(appCompatSpinner3.getSelectedItemPosition());
        for (com.lineagem.botv3.model.C0727 c0728 : this.f3541.mo4694()) {
            if (c0728.m3620() == c0727.m3620() && c0728.m3617().equals(c0727.m3617())) {
                c0728.m3614(c0727.m3618());
                c0728.m3613(c0727.m3626());
                c0728.m3625(c0727.m3623());
                c0728.m3627(c0727.m3628());
                this.f3541.notifyDataSetChanged();
                return;
            }
        }
        this.f3541.m4693(c0727);
    }

    /* JADX INFO: renamed from: 㸚, reason: contains not printable characters */
    public final /* synthetic */ void m4244(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㺢, reason: contains not printable characters */
    public final /* synthetic */ void m4245(android.widget.EditText editText, android.view.View view) {
        android.content.ClipboardManager clipboardManager = (android.content.ClipboardManager) getSystemService(p067.C1497.m6528("G++w8dkSV9xr\n", "eIPZgbt9Nq4PdR8nyHCBrm0c3Vzc/lowDdGM+ivq+k4=\n"));
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(android.content.ClipData.newPlainText(null, editText.getText()));
            m4170(p067.C1497.m6528("HGrrLkfMcfRzGfNHS1GNHNJ4ofPZ7w6kIfoleOAZO1BfA9N0KM4p\n", "9ethyM9+lmHY8G7lrcQ1+kHiRERrB6ojyVmYnWip3tk=\n"));
        }
    }

    /* JADX INFO: renamed from: 㺭, reason: contains not printable characters */
    public final /* synthetic */ void m4246(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9034, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 㼛, reason: contains not printable characters */
    public final /* synthetic */ void m4247(final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (p062.C1447.C1448 c1448 : p062.C1447.f6844) {
            if (!arrayList.contains(c1448.m6392())) {
                arrayList.add(c1448.m6392());
            }
        }
        java.util.Collections.sort(arrayList);
        final java.lang.String[] strArr = (java.lang.String[]) arrayList.toArray(new java.lang.String[arrayList.size()]);
        java.lang.String[] strArrSplit = editTextEx.getText().toString().split(p067.C1497.m6528("qw==\n", "h0kmvNzqDdk1bC1gEEc/KfFbntUc5AGM13MD3I4Nj2U=\n"));
        final boolean[] zArr = new boolean[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            if (p099.C2069.m7451(strArrSplit, strArr[i])) {
                zArr[i] = true;
            }
        }
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m217(strArr, zArr, new android.content.DialogInterface.OnMultiChoiceClickListener() { // from class: 㒌.Ճ
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2, boolean z) {
                com.lineagem.botv3.service.FloatingViewService.m4096(zArr, dialogInterface, i2, z);
            }
        }).m206(android.R.string.ok, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.㙏
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                com.lineagem.botv3.service.FloatingViewService.m4041(strArr, zArr, editTextEx, dialogInterface, i2);
            }
        }).m212();
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public void mo4248() {
        p015.C0882 c0882 = this.f3521;
        if (c0882 != null) {
            c0882.interrupt();
        }
        m7037();
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void mo4249(final boolean z, final boolean z2) {
        new android.os.Handler(getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.ܟ
            @Override // java.lang.Runnable
            public final void run() {
                this.f9162.m4194(z, z2);
            }
        });
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void mo4250() {
        android.view.WindowManager windowManager = (android.view.WindowManager) getApplication().getSystemService(p067.C1497.m6528("Cwla95Q2\n", "fGA0k/tBck0oRioq+argWznshCNBYtrFnyme+/Hdevk=\n"));
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.type = p067.C1496.f8041;
        layoutParams.format = 1;
        layoutParams.flags = 24;
        layoutParams.gravity = 83;
        layoutParams.x = 0;
        layoutParams.y = 0;
        android.graphics.Point pointM7098 = p086.C1741.m7098(this);
        layoutParams.width = -1;
        layoutParams.height = (int) (pointM7098.y * 0.0375f);
        android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.view_overlay_log, (android.view.ViewGroup) null);
        this.f3547 = linearLayout;
        this.f3526 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_log);
        this.f3540 = (android.widget.TextView) this.f3547.findViewById(com.lineagem.botv3.R.id.tv_stat);
        windowManager.addView(this.f3547, layoutParams);
    }

    /* JADX INFO: renamed from: 䁏, reason: contains not printable characters */
    public final /* synthetic */ void m4251(p095.C2010 c2010) {
        if (c2010 == null || c2010.m7252() == null) {
            return;
        }
        p099.C2067.m7449(this.f3541.mo4694(), new p099.C2067.InterfaceC2068() { // from class: 㒌.㡅
            @Override // p099.C2067.InterfaceC2068
            public final boolean test(java.lang.Object obj) {
                return ((com.lineagem.botv3.model.C0727) obj).m3615();
            }
        });
        for (com.lineagem.botv3.model.C0751 c0751 : (java.util.List) c2010.m7252()) {
            if (c0751.m3836() > 0 && c0751.m3837() == 0 && (c0751.m3835() == 13 || c0751.m3835() == 52)) {
                com.lineagem.botv3.model.C0727 c0727 = new com.lineagem.botv3.model.C0727();
                c0727.m3624(0);
                c0727.m3616(c0751.m3834());
                c0727.m3614(c0751.m3836());
                c0727.m3627(true);
                this.f3541.m4693(c0727);
            }
        }
        this.f3541.notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: 䄀, reason: contains not printable characters */
    public final /* synthetic */ void m4252(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2646(new p087.C1766(this, editTextEx)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 䄦, reason: contains not printable characters */
    public final /* synthetic */ void m4253(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1762(this, p087.C1762.EnumC1763.f9033, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 䄪, reason: contains not printable characters */
    public final /* synthetic */ void m4254(com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        new p138.AsyncTaskC2631(new p087.C1764(this, editTextEx, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 䄶, reason: contains not printable characters */
    public final /* synthetic */ void m4255(android.widget.EditText editText, android.view.View view) {
        new p138.AsyncTaskC2637(new p087.C1760(this, editText, false)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void mo4256(int i) {
        final com.gamebot.sdk.view.EditTextEx editTextEx = this.f3542[i];
        new p138.AsyncTaskC2641(new p138.AsyncTaskC2641.InterfaceC2642() { // from class: 㒌.㾾
            @Override // p138.AsyncTaskC2641.InterfaceC2642
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final void mo7176(com.lineagem.botv3.model.C0744 c0744) {
                this.f9594.m4198(editTextEx, c0744);
            }
        }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void mo4257(final java.lang.String str, final java.lang.String str2) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.㝨
            @Override // java.lang.Runnable
            public final void run() {
                this.f9351.m4184(str, str2);
            }
        });
    }

    /* JADX INFO: renamed from: 䈤, reason: contains not printable characters */
    public final /* synthetic */ void m4258(final com.gamebot.sdk.view.EditTextEx editTextEx, android.view.View view) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<p062.C1457.C1458> it = p062.C1457.f7262.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().m6437());
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 㒌.ر
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                editTextEx.setText(strArr[i]);
            }
        }).m216(true).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 㒌.䄏
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                this.f9606.m4161(dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    @Override // p081.AbstractServiceC1721
    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public void mo4259() {
        super.mo4259();
        if (p136.C2602.m9333(p067.C1497.m6528("7w8xIfc33XSdJgexsUzNL5MP\n", "CqCXx0S2Ou8pwJUcV+Rsyi+AMlG/YV+cbOLZF97l88g=\n"))) {
            this.f3547.setVisibility(8);
        } else {
            this.f3547.setVisibility(0);
        }
        this.f3551.setVisibility(8);
    }

    /* JADX INFO: renamed from: 䉟, reason: contains not printable characters */
    public final android.view.View m4260() {
        com.lineagem.botv3.model.C0736[] c0736Arr;
        android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) m7049();
        final android.view.View viewInflate = android.view.LayoutInflater.from(this).inflate(com.lineagem.botv3.R.layout.popup_magic_doll_expedition, (android.view.ViewGroup) null);
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        relativeLayout.addView(viewInflate, layoutParams);
        viewInflate.setVisibility(8);
        com.lineagem.botv3.view.RecyclerViewEx recyclerViewEx = (com.lineagem.botv3.view.RecyclerViewEx) viewInflate.findViewById(com.lineagem.botv3.R.id.rv_magic_doll_expedition);
        recyclerViewEx.setHasFixedSize(true);
        androidx.recyclerview.widget.LinearLayoutManager linearLayoutManager = new androidx.recyclerview.widget.LinearLayoutManager(this);
        recyclerViewEx.setLayoutManager(linearLayoutManager);
        final p016.C0961 c0961 = new p016.C0961(this, 2);
        recyclerViewEx.setAdapter(c0961);
        recyclerViewEx.m1743(new androidx.recyclerview.widget.C0496(recyclerViewEx.getContext(), linearLayoutManager.m1652()));
        p026.C1053.m5074(recyclerViewEx).m5075(new com.lineagem.botv3.service.FloatingViewService.C0785());
        java.lang.String strM9334 = p136.C2602.m9334(recyclerViewEx.getUniqueKey(), "");
        if (!"".equals(strM9334) && (c0736Arr = (com.lineagem.botv3.model.C0736[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0736[].class)) != null) {
            for (com.lineagem.botv3.model.C0736 c0736 : c0736Arr) {
                c0961.m4794(c0736, false);
            }
            c0961.m1854();
        }
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_magic_doll);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (p062.C1453.C1454 c1454 : p062.C1453.f7246) {
            if (c1454.m6431() && c1454.m6432() >= 3) {
                arrayList.add(c1454.m6433());
            }
        }
        android.widget.ArrayAdapter arrayAdapter = new android.widget.ArrayAdapter(this, android.R.layout.simple_spinner_item, arrayList);
        arrayAdapter.setDropDownViewResource(com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item);
        appCompatSpinner.setAdapter((android.widget.SpinnerAdapter) arrayAdapter);
        final androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_magic_doll_area);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_buff_hp);
        final androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox2 = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_buff_recover_hp);
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_magic_doll_expedition_add)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.ᑥ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.lineagem.botv3.service.FloatingViewService.m4097(appCompatSpinner, appCompatSpinner2, appCompatCheckBox, appCompatCheckBox2, c0961, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_magic_doll_expedition_read)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.㶊
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.lineagem.botv3.service.FloatingViewService.m4077(c0961, view);
            }
        });
        ((androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_magic_doll_expedition_save)).setOnClickListener(new android.view.View.OnClickListener() { // from class: 㒌.䂄
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                viewInflate.setVisibility(8);
            }
        });
        return viewInflate;
    }

    @Override // p087.InterfaceC1758
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void mo4261(final java.lang.String str, final java.lang.String str2) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㒌.Ὗ
            @Override // java.lang.Runnable
            public final void run() {
                this.f9290.m4211(str, str2);
            }
        });
    }

    /* JADX INFO: renamed from: 䊙, reason: contains not printable characters */
    public final /* synthetic */ void m4262(android.view.View view) {
        new p138.AsyncTaskC2622(new p138.AsyncTaskC2622.InterfaceC2623() { // from class: 㒌.ᕎ
            @Override // p138.AsyncTaskC2622.InterfaceC2623
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final void mo7167(p095.C2010 c2010) {
                this.f9233.m4157(c2010);
            }
        }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: 䊨, reason: contains not printable characters */
    public final /* synthetic */ void m4263(android.widget.EditText editText, android.widget.EditText editText2, androidx.appcompat.widget.AppCompatSpinner appCompatSpinner, android.widget.EditText editText3, android.widget.EditText editText4, androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox, p016.C0952 c0952, android.view.View view) {
        java.lang.String string = editText.getText().toString();
        if (p099.C2074.m7465(editText2.getText().toString())) {
            return;
        }
        java.lang.String[] strArrSplit = string.split(p067.C1497.m6528("Dw==\n", "I72ipv56CpRz06DEREc5OKP9RZCJnEFUY5en6hnCdWw=\n"));
        for (int i = 0; i < strArrSplit.length; i++) {
            if (!p099.C2074.m7465(strArrSplit[i])) {
                com.lineagem.botv3.model.C0752 c0752 = new com.lineagem.botv3.model.C0752();
                c0752.m3850(strArrSplit[i]);
                c0752.m3841(appCompatSpinner.getSelectedItemPosition());
                c0752.m3839(m7062(editText3.getText().toString()));
                c0752.m3852(m7062(editText4.getText().toString()));
                c0752.m3842(editText2.getText().toString());
                c0752.m3851(appCompatCheckBox.isChecked());
                c0952.m4778(c0752, true);
            }
        }
    }
}
