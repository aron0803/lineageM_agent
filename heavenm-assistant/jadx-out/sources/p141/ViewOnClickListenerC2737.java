package p141;

/* JADX INFO: renamed from: 䆛.㾪, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ViewOnClickListenerC2737 extends p060.AbstractC1413 implements android.view.View.OnClickListener {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int f11752;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public int f11753;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final java.util.WeakHashMap<java.lang.String, android.graphics.drawable.Drawable.ConstantState> f11754;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f11755;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int f11756;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final android.content.Context f11757;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final android.app.SearchableInfo f11758;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int f11759;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int f11760;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f11761;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public android.content.res.ColorStateList f11762;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int f11763;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final int f11764;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final androidx.appcompat.widget.SearchView f11765;

    /* JADX INFO: renamed from: 䆛.㾪$Ⲩ, reason: contains not printable characters */
    public static final class C2738 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.widget.TextView f11766;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.widget.ImageView f11767;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.widget.TextView f11768;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final android.widget.ImageView f11769;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.widget.ImageView f11770;

        public C2738(android.view.View view) {
            this.f11768 = (android.widget.TextView) view.findViewById(android.R.id.text1);
            this.f11766 = (android.widget.TextView) view.findViewById(android.R.id.text2);
            this.f11767 = (android.widget.ImageView) view.findViewById(android.R.id.icon1);
            this.f11769 = (android.widget.ImageView) view.findViewById(android.R.id.icon2);
            this.f11770 = (android.widget.ImageView) view.findViewById(p078.C1687.f8504);
        }
    }

    public ViewOnClickListenerC2737(android.content.Context context, androidx.appcompat.widget.SearchView searchView, android.app.SearchableInfo searchableInfo, java.util.WeakHashMap<java.lang.String, android.graphics.drawable.Drawable.ConstantState> weakHashMap) {
        super(context, searchView.getSuggestionRowLayout(), null, true);
        this.f11755 = false;
        this.f11761 = 1;
        this.f11763 = -1;
        this.f11759 = -1;
        this.f11760 = -1;
        this.f11756 = -1;
        this.f11753 = -1;
        this.f11752 = -1;
        this.f11765 = searchView;
        this.f11758 = searchableInfo;
        this.f11764 = searchView.getSuggestionCommitIconResId();
        this.f11757 = context;
        this.f11754 = weakHashMap;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static java.lang.String m9757(android.database.Cursor cursor, java.lang.String str) {
        return m9758(cursor, cursor.getColumnIndex(str));
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static java.lang.String m9758(android.database.Cursor cursor, int i) {
        if (i == -1) {
            return null;
        }
        try {
            return cursor.getString(i);
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    @Override // p060.AbstractC1414, p060.C1411.InterfaceC1412
    public java.lang.CharSequence convertToString(android.database.Cursor cursor) {
        java.lang.String strM9757;
        java.lang.String strM9758;
        if (cursor == null) {
            return null;
        }
        java.lang.String strM9759 = m9757(cursor, "suggest_intent_query");
        if (strM9759 != null) {
            return strM9759;
        }
        if (this.f11758.shouldRewriteQueryFromData() && (strM9758 = m9757(cursor, "suggest_intent_data")) != null) {
            return strM9758;
        }
        if (!this.f11758.shouldRewriteQueryFromText() || (strM9757 = m9757(cursor, "suggest_text_1")) == null) {
            return null;
        }
        return strM9757;
    }

    @Override // p060.AbstractC1414, android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public android.view.View getDropDownView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        try {
            return super.getDropDownView(i, view, viewGroup);
        } catch (java.lang.RuntimeException e) {
            android.view.View viewMo6279 = mo6279(this.f11757, mo6276(), viewGroup);
            if (viewMo6279 != null) {
                ((p141.ViewOnClickListenerC2737.C2738) viewMo6279.getTag()).f11768.setText(e.toString());
            }
            return viewMo6279;
        }
    }

    @Override // p060.AbstractC1414, android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        try {
            return super.getView(i, view, viewGroup);
        } catch (java.lang.RuntimeException e) {
            android.view.View viewMo6280 = mo6280(this.f11757, mo6276(), viewGroup);
            if (viewMo6280 != null) {
                ((p141.ViewOnClickListenerC2737.C2738) viewMo6280.getTag()).f11768.setText(e.toString());
            }
            return viewMo6280;
        }
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public boolean hasStableIds() {
        return false;
    }

    @Override // android.widget.BaseAdapter
    public void notifyDataSetChanged() {
        super.notifyDataSetChanged();
        m9774(mo6276());
    }

    @Override // android.widget.BaseAdapter
    public void notifyDataSetInvalidated() {
        super.notifyDataSetInvalidated();
        m9774(mo6276());
    }

    @Override // android.view.View.OnClickListener
    public void onClick(android.view.View view) {
        java.lang.Object tag = view.getTag();
        if (tag instanceof java.lang.CharSequence) {
            this.f11765.m497((java.lang.CharSequence) tag);
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m9759(java.lang.String str, android.graphics.drawable.Drawable drawable) {
        if (drawable != null) {
            this.f11754.put(str, drawable.getConstantState());
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m9760(android.widget.TextView textView, java.lang.CharSequence charSequence) {
        textView.setText(charSequence);
        if (android.text.TextUtils.isEmpty(charSequence)) {
            textView.setVisibility(8);
        } else {
            textView.setVisibility(0);
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9761(android.net.Uri uri) {
        try {
            if ("android.resource".equals(uri.getScheme())) {
                try {
                    return m9771(uri);
                } catch (android.content.res.Resources.NotFoundException unused) {
                    throw new java.io.FileNotFoundException("Resource does not exist: " + uri);
                }
            }
            java.io.InputStream inputStreamOpenInputStream = this.f11757.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream == null) {
                throw new java.io.FileNotFoundException("Failed to open " + uri);
            }
            try {
                android.graphics.drawable.Drawable drawableCreateFromStream = android.graphics.drawable.Drawable.createFromStream(inputStreamOpenInputStream, null);
                try {
                    inputStreamOpenInputStream.close();
                    return drawableCreateFromStream;
                } catch (java.io.IOException unused2) {
                    uri.toString();
                    return drawableCreateFromStream;
                }
            } catch (java.lang.Throwable th) {
                try {
                    inputStreamOpenInputStream.close();
                } catch (java.io.IOException unused3) {
                    uri.toString();
                }
                throw th;
            }
        } catch (java.io.FileNotFoundException e) {
            java.util.Objects.toString(uri);
            e.getMessage();
            return null;
        }
        java.util.Objects.toString(uri);
        e.getMessage();
        return null;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9762(java.lang.String str) {
        if (str == null || str.isEmpty() || "0".equals(str)) {
            return null;
        }
        try {
            int i = java.lang.Integer.parseInt(str);
            java.lang.String str2 = "android.resource://" + this.f11757.getPackageName() + "/" + i;
            android.graphics.drawable.Drawable drawableM9772 = m9772(str2);
            if (drawableM9772 != null) {
                return drawableM9772;
            }
            android.graphics.drawable.Drawable drawableM6511 = p066.C1488.m6511(this.f11757, i);
            m9759(str2, drawableM6511);
            return drawableM6511;
        } catch (android.content.res.Resources.NotFoundException unused) {
            return null;
        } catch (java.lang.NumberFormatException unused2) {
            android.graphics.drawable.Drawable drawableM9773 = m9772(str);
            if (drawableM9773 != null) {
                return drawableM9773;
            }
            android.graphics.drawable.Drawable drawableM9761 = m9761(android.net.Uri.parse(str));
            m9759(str, drawableM9761);
            return drawableM9761;
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m9763(android.widget.ImageView imageView, android.graphics.drawable.Drawable drawable, int i) {
        imageView.setImageDrawable(drawable);
        if (drawable == null) {
            imageView.setVisibility(i);
            return;
        }
        imageView.setVisibility(0);
        drawable.setVisible(false, false);
        drawable.setVisible(true, false);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9764() {
        android.graphics.drawable.Drawable drawableM9773 = m9773(this.f11758.getSearchActivity());
        return drawableM9773 != null ? drawableM9773 : this.f11757.getPackageManager().getDefaultActivityIcon();
    }

    @Override // p060.C1411.InterfaceC1412
    /* JADX INFO: renamed from: ⰼ */
    public android.database.Cursor mo6277(java.lang.CharSequence charSequence) {
        java.lang.String string = charSequence == null ? "" : charSequence.toString();
        if (this.f11765.getVisibility() == 0 && this.f11765.getWindowVisibility() == 0) {
            try {
                android.database.Cursor cursorM9768 = m9768(this.f11758, string, 50);
                if (cursorM9768 != null) {
                    cursorM9768.getCount();
                    return cursorM9768;
                }
            } catch (java.lang.RuntimeException unused) {
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m9765(int i) {
        this.f11761 = i;
    }

    @Override // p060.AbstractC1414, p060.C1411.InterfaceC1412
    /* JADX INFO: renamed from: Ⲩ */
    public void mo6278(android.database.Cursor cursor) {
        if (this.f11755) {
            if (cursor != null) {
                cursor.close();
                return;
            }
            return;
        }
        try {
            super.mo6278(cursor);
            if (cursor != null) {
                this.f11763 = cursor.getColumnIndex("suggest_text_1");
                this.f11759 = cursor.getColumnIndex("suggest_text_2");
                this.f11760 = cursor.getColumnIndex("suggest_text_2_url");
                this.f11756 = cursor.getColumnIndex("suggest_icon_1");
                this.f11753 = cursor.getColumnIndex("suggest_icon_2");
                this.f11752 = cursor.getColumnIndex("suggest_flags");
            }
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9766(android.database.Cursor cursor) {
        int i = this.f11756;
        if (i == -1) {
            return null;
        }
        android.graphics.drawable.Drawable drawableM9762 = m9762(cursor.getString(i));
        return drawableM9762 != null ? drawableM9762 : m9764();
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9767(android.database.Cursor cursor) {
        int i = this.f11753;
        if (i == -1) {
            return null;
        }
        return m9762(cursor.getString(i));
    }

    @Override // p060.AbstractC1413, p060.AbstractC1414
    /* JADX INFO: renamed from: 㫗 */
    public android.view.View mo6280(android.content.Context context, android.database.Cursor cursor, android.view.ViewGroup viewGroup) {
        android.view.View viewMo6280 = super.mo6280(context, cursor, viewGroup);
        viewMo6280.setTag(new p141.ViewOnClickListenerC2737.C2738(viewMo6280));
        ((android.widget.ImageView) viewMo6280.findViewById(p078.C1687.f8504)).setImageResource(this.f11764);
        return viewMo6280;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.database.Cursor m9768(android.app.SearchableInfo searchableInfo, java.lang.String str, int i) {
        java.lang.String suggestAuthority;
        java.lang.String[] strArr = null;
        if (searchableInfo == null || (suggestAuthority = searchableInfo.getSuggestAuthority()) == null) {
            return null;
        }
        android.net.Uri.Builder builderFragment = new android.net.Uri.Builder().scheme("content").authority(suggestAuthority).query("").fragment("");
        java.lang.String suggestPath = searchableInfo.getSuggestPath();
        if (suggestPath != null) {
            builderFragment.appendEncodedPath(suggestPath);
        }
        builderFragment.appendPath("search_suggest_query");
        java.lang.String suggestSelection = searchableInfo.getSuggestSelection();
        if (suggestSelection != null) {
            strArr = new java.lang.String[]{str};
        } else {
            builderFragment.appendPath(str);
        }
        java.lang.String[] strArr2 = strArr;
        if (i > 0) {
            builderFragment.appendQueryParameter("limit", java.lang.String.valueOf(i));
        }
        return this.f11757.getContentResolver().query(builderFragment.build(), null, suggestSelection, strArr2, null);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final java.lang.CharSequence m9769(java.lang.CharSequence charSequence) {
        if (this.f11762 == null) {
            android.util.TypedValue typedValue = new android.util.TypedValue();
            this.f11757.getTheme().resolveAttribute(p078.C1688.f8518, typedValue, true);
            this.f11762 = this.f11757.getResources().getColorStateList(typedValue.resourceId);
        }
        android.text.SpannableString spannableString = new android.text.SpannableString(charSequence);
        spannableString.setSpan(new android.text.style.TextAppearanceSpan(null, 0, 0, this.f11762, null), 0, charSequence.length(), 33);
        return spannableString;
    }

    @Override // p060.AbstractC1414
    /* JADX INFO: renamed from: 㷘 */
    public void mo6283(android.view.View view, android.content.Context context, android.database.Cursor cursor) {
        p141.ViewOnClickListenerC2737.C2738 c2738 = (p141.ViewOnClickListenerC2737.C2738) view.getTag();
        int i = this.f11752;
        int i2 = i != -1 ? cursor.getInt(i) : 0;
        if (c2738.f11768 != null) {
            m9760(c2738.f11768, m9758(cursor, this.f11763));
        }
        if (c2738.f11766 != null) {
            java.lang.String strM9758 = m9758(cursor, this.f11760);
            java.lang.CharSequence charSequenceM9769 = strM9758 != null ? m9769(strM9758) : m9758(cursor, this.f11759);
            if (android.text.TextUtils.isEmpty(charSequenceM9769)) {
                android.widget.TextView textView = c2738.f11768;
                if (textView != null) {
                    textView.setSingleLine(false);
                    c2738.f11768.setMaxLines(2);
                }
            } else {
                android.widget.TextView textView2 = c2738.f11768;
                if (textView2 != null) {
                    textView2.setSingleLine(true);
                    c2738.f11768.setMaxLines(1);
                }
            }
            m9760(c2738.f11766, charSequenceM9769);
        }
        android.widget.ImageView imageView = c2738.f11767;
        if (imageView != null) {
            m9763(imageView, m9766(cursor), 4);
        }
        android.widget.ImageView imageView2 = c2738.f11769;
        if (imageView2 != null) {
            m9763(imageView2, m9767(cursor), 8);
        }
        int i3 = this.f11761;
        if (i3 != 2 && (i3 != 1 || (i2 & 1) == 0)) {
            c2738.f11770.setVisibility(8);
            return;
        }
        c2738.f11770.setVisibility(0);
        c2738.f11770.setTag(c2738.f11768.getText());
        c2738.f11770.setOnClickListener(this);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9770(android.content.ComponentName componentName) {
        android.content.pm.PackageManager packageManager = this.f11757.getPackageManager();
        try {
            android.content.pm.ActivityInfo activityInfo = packageManager.getActivityInfo(componentName, 128);
            int iconResource = activityInfo.getIconResource();
            if (iconResource == 0) {
                return null;
            }
            android.graphics.drawable.Drawable drawable = packageManager.getDrawable(componentName.getPackageName(), iconResource, activityInfo.applicationInfo);
            if (drawable != null) {
                return drawable;
            }
            componentName.flattenToShortString();
            return null;
        } catch (android.content.pm.PackageManager.NameNotFoundException e) {
            e.toString();
            return null;
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m9771(android.net.Uri uri) throws java.io.FileNotFoundException {
        int identifier;
        java.lang.String authority = uri.getAuthority();
        if (android.text.TextUtils.isEmpty(authority)) {
            throw new java.io.FileNotFoundException("No authority: " + uri);
        }
        try {
            android.content.res.Resources resourcesForApplication = this.f11757.getPackageManager().getResourcesForApplication(authority);
            java.util.List<java.lang.String> pathSegments = uri.getPathSegments();
            if (pathSegments == null) {
                throw new java.io.FileNotFoundException("No path: " + uri);
            }
            int size = pathSegments.size();
            if (size == 1) {
                try {
                    identifier = java.lang.Integer.parseInt(pathSegments.get(0));
                } catch (java.lang.NumberFormatException unused) {
                    throw new java.io.FileNotFoundException("Single path segment is not a resource ID: " + uri);
                }
            } else {
                if (size != 2) {
                    throw new java.io.FileNotFoundException("More than two path segments: " + uri);
                }
                identifier = resourcesForApplication.getIdentifier(pathSegments.get(1), pathSegments.get(0), authority);
            }
            if (identifier != 0) {
                return resourcesForApplication.getDrawable(identifier);
            }
            throw new java.io.FileNotFoundException("No resource found for: " + uri);
        } catch (android.content.pm.PackageManager.NameNotFoundException unused2) {
            throw new java.io.FileNotFoundException("No package found for authority: " + uri);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9772(java.lang.String str) {
        android.graphics.drawable.Drawable.ConstantState constantState = this.f11754.get(str);
        if (constantState == null) {
            return null;
        }
        return constantState.newDrawable();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9773(android.content.ComponentName componentName) {
        java.lang.String strFlattenToShortString = componentName.flattenToShortString();
        if (!this.f11754.containsKey(strFlattenToShortString)) {
            android.graphics.drawable.Drawable drawableM9770 = m9770(componentName);
            this.f11754.put(strFlattenToShortString, drawableM9770 != null ? drawableM9770.getConstantState() : null);
            return drawableM9770;
        }
        android.graphics.drawable.Drawable.ConstantState constantState = this.f11754.get(strFlattenToShortString);
        if (constantState == null) {
            return null;
        }
        return constantState.newDrawable(this.f11757.getResources());
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final void m9774(android.database.Cursor cursor) {
        android.os.Bundle extras = cursor != null ? cursor.getExtras() : null;
        if (extras != null) {
            extras.getBoolean("in_progress");
        }
    }
}
