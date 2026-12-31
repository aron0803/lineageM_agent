package p016;

/* JADX INFO: renamed from: ଡ଼.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0945 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p016.C0945 f4474;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p016.C0945 f4475;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p016.C0945 f4476;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4477;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<p062.C1453.C1454> f4478 = new java.util.ArrayList();

    public C0945(android.content.Context context, int i) {
        this.f4477 = new java.lang.ref.WeakReference<>(context);
        android.content.res.AssetManager assets = context.getAssets();
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.io.InputStream inputStreamOpen = assets.open(p067.C1497.m6528("+gSmHwBm3MbPByYMcw==\n", "uHHAeUMHrqLhbVVjHX7yY61yLSsg/FjSiYyvUZ9M6N0=\n"));
            try {
                java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(inputStreamOpen, java.nio.charset.StandardCharsets.UTF_8));
                while (true) {
                    java.lang.String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    } else {
                        sb.append(line);
                    }
                    e.printStackTrace();
                }
                bufferedReader.close();
                if (inputStreamOpen != null) {
                    inputStreamOpen.close();
                }
                for (p062.C1453.C1454 c1454 : (p062.C1453.C1454[]) p086.C1742.m7105(sb.toString(), p062.C1453.C1454[].class)) {
                    if (c1454.m6430() == i && c1454.m6432() >= 3) {
                        this.f4478.add(c1454);
                    }
                }
            } catch (java.lang.Throwable th) {
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (java.lang.Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p016.C0945 m4767(int i) {
        if (i == 1) {
            return f4475;
        }
        if (i == 2) {
            return f4476;
        }
        if (i == 98) {
            return f4474;
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p016.C0945 m4768(android.content.Context context, int i) {
        if (i == 1) {
            p016.C0945 c0945 = new p016.C0945(context, 1);
            f4475 = c0945;
            return c0945;
        }
        if (i == 2) {
            p016.C0945 c0946 = new p016.C0945(context, 2);
            f4476 = c0946;
            return c0946;
        }
        if (i != 98) {
            return null;
        }
        p016.C0945 c0947 = new p016.C0945(context, 98);
        f4474 = c0947;
        return c0947;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4478.size();
    }

    @Override // android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public android.view.View getDropDownView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.content.Context context = this.f4477.get();
        if (context != null) {
            return m4770(android.view.LayoutInflater.from(context), i, view, viewGroup, com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item);
        }
        return null;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.content.Context context = this.f4477.get();
        if (context != null) {
            return m4770(android.view.LayoutInflater.from(context), i, view, viewGroup, android.R.layout.simple_spinner_item);
        }
        return null;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p062.C1453.C1454 getItem(int i) {
        return this.f4478.get(i);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.View m4770(android.view.LayoutInflater layoutInflater, int i, android.view.View view, android.view.ViewGroup viewGroup, int i2) {
        if (view == null) {
            view = layoutInflater.inflate(i2, viewGroup, false);
        }
        ((android.widget.TextView) view).setText(getItem(i).m6433());
        return view;
    }
}
