package p110;

/* JADX INFO: renamed from: 㨒.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2243 {

    /* JADX INFO: renamed from: 㨒.䆛$Ⲩ, reason: contains not printable characters */
    public static class ActionModeCallbackC2244 implements android.view.ActionMode.Callback {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.widget.TextView f10479;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.Class<?> f10480;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f10481 = false;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.ActionMode.Callback f10482;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.reflect.Method f10483;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f10484;

        public ActionModeCallbackC2244(android.view.ActionMode.Callback callback, android.widget.TextView textView) {
            this.f10482 = callback;
            this.f10479 = textView;
        }

        @Override // android.view.ActionMode.Callback
        public boolean onActionItemClicked(android.view.ActionMode actionMode, android.view.MenuItem menuItem) {
            return this.f10482.onActionItemClicked(actionMode, menuItem);
        }

        @Override // android.view.ActionMode.Callback
        public boolean onCreateActionMode(android.view.ActionMode actionMode, android.view.Menu menu) {
            return this.f10482.onCreateActionMode(actionMode, menu);
        }

        @Override // android.view.ActionMode.Callback
        public void onDestroyActionMode(android.view.ActionMode actionMode) {
            this.f10482.onDestroyActionMode(actionMode);
        }

        @Override // android.view.ActionMode.Callback
        public boolean onPrepareActionMode(android.view.ActionMode actionMode, android.view.Menu menu) {
            m8054(menu);
            return this.f10482.onPrepareActionMode(actionMode, menu);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.content.Intent m8050(android.content.pm.ResolveInfo resolveInfo, android.widget.TextView textView) {
            android.content.Intent intentPutExtra = m8053().putExtra("android.intent.extra.PROCESS_TEXT_READONLY", !m8056(textView));
            android.content.pm.ActivityInfo activityInfo = resolveInfo.activityInfo;
            return intentPutExtra.setClassName(activityInfo.packageName, activityInfo.name);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.util.List<android.content.pm.ResolveInfo> m8051(android.content.Context context, android.content.pm.PackageManager packageManager) {
            java.util.ArrayList arrayList = new java.util.ArrayList();
            if (context instanceof android.app.Activity) {
                for (android.content.pm.ResolveInfo resolveInfo : packageManager.queryIntentActivities(m8053(), 0)) {
                    if (m8052(resolveInfo, context)) {
                        arrayList.add(resolveInfo);
                    }
                }
            }
            return arrayList;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final boolean m8052(android.content.pm.ResolveInfo resolveInfo, android.content.Context context) {
            if (context.getPackageName().equals(resolveInfo.activityInfo.packageName)) {
                return true;
            }
            android.content.pm.ActivityInfo activityInfo = resolveInfo.activityInfo;
            if (!activityInfo.exported) {
                return false;
            }
            java.lang.String str = activityInfo.permission;
            return str == null || context.checkSelfPermission(str) == 0;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.Intent m8053() {
            return new android.content.Intent().setAction("android.intent.action.PROCESS_TEXT").setType("text/plain");
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final void m8054(android.view.Menu menu) {
            android.content.Context context = this.f10479.getContext();
            android.content.pm.PackageManager packageManager = context.getPackageManager();
            boolean z = this.f10481;
            java.lang.Class cls = java.lang.Integer.TYPE;
            if (!z) {
                this.f10481 = true;
                try {
                    java.lang.Class<?> cls2 = java.lang.Class.forName("com.android.internal.view.menu.MenuBuilder");
                    this.f10480 = cls2;
                    this.f10483 = cls2.getDeclaredMethod("removeItemAt", cls);
                    this.f10484 = true;
                } catch (java.lang.ClassNotFoundException | java.lang.NoSuchMethodException unused) {
                    this.f10480 = null;
                    this.f10483 = null;
                    this.f10484 = false;
                }
            }
            try {
                java.lang.reflect.Method declaredMethod = (this.f10484 && this.f10480.isInstance(menu)) ? this.f10483 : menu.getClass().getDeclaredMethod("removeItemAt", cls);
                for (int size = menu.size() - 1; size >= 0; size--) {
                    android.view.MenuItem item = menu.getItem(size);
                    if (item.getIntent() != null && "android.intent.action.PROCESS_TEXT".equals(item.getIntent().getAction())) {
                        declaredMethod.invoke(menu, java.lang.Integer.valueOf(size));
                    }
                }
                java.util.List<android.content.pm.ResolveInfo> listM8051 = m8051(context, packageManager);
                for (int i = 0; i < listM8051.size(); i++) {
                    android.content.pm.ResolveInfo resolveInfo = listM8051.get(i);
                    menu.add(0, 0, i + 100, resolveInfo.loadLabel(packageManager)).setIntent(m8050(resolveInfo, this.f10479)).setShowAsAction(1);
                }
            } catch (java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused2) {
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.view.ActionMode.Callback m8055() {
            return this.f10482;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final boolean m8056(android.widget.TextView textView) {
            return (textView instanceof android.text.Editable) && textView.onCheckIsTextEditor() && textView.isEnabled();
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m8033(android.widget.TextView textView, android.graphics.PorterDuff.Mode mode) {
        p132.C2588.m9306(textView);
        textView.setCompoundDrawableTintMode(mode);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static android.view.ActionMode.Callback m8034(android.view.ActionMode.Callback callback) {
        return (!(callback instanceof p110.C2243.ActionModeCallbackC2244) || android.os.Build.VERSION.SDK_INT < 26) ? callback : ((p110.C2243.ActionModeCallbackC2244) callback).m8055();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static void m8035(android.widget.TextView textView, p093.C1997.C1998 c1998) {
        textView.setTextDirection(m8044(c1998.m7226()));
        textView.getPaint().set(c1998.m7227());
        textView.setBreakStrategy(c1998.m7223());
        textView.setHyphenationFrequency(c1998.m7224());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m8036(android.widget.TextView textView, android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        textView.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static void m8037(android.widget.TextView textView, int i) {
        textView.setTextAppearance(i);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m8038(android.widget.TextView textView) {
        return textView.getPaddingTop() - textView.getPaint().getFontMetricsInt().top;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m8039(android.widget.TextView textView) {
        return textView.getPaddingBottom() + textView.getPaint().getFontMetricsInt().bottom;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p093.C1997.C1998 m8040(android.widget.TextView textView) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return new p093.C1997.C1998(textView.getTextMetricsParams());
        }
        p093.C1997.C1998.C1999 c1999 = new p093.C1997.C1998.C1999(new android.text.TextPaint(textView.getPaint()));
        c1999.m7228(textView.getBreakStrategy());
        c1999.m7229(textView.getHyphenationFrequency());
        c1999.m7231(m8049(textView));
        return c1999.m7230();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.graphics.drawable.Drawable[] m8041(android.widget.TextView textView) {
        return textView.getCompoundDrawablesRelative();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m8042(android.widget.TextView textView, android.content.res.ColorStateList colorStateList) {
        p132.C2588.m9306(textView);
        textView.setCompoundDrawableTintList(colorStateList);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static void m8043(android.widget.TextView textView, int i) {
        p132.C2588.m9305(i);
        android.graphics.Paint.FontMetricsInt fontMetricsInt = textView.getPaint().getFontMetricsInt();
        int i2 = textView.getIncludeFontPadding() ? fontMetricsInt.bottom : fontMetricsInt.descent;
        if (i > java.lang.Math.abs(i2)) {
            textView.setPadding(textView.getPaddingLeft(), textView.getPaddingTop(), textView.getPaddingRight(), i - i2);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m8044(android.text.TextDirectionHeuristic textDirectionHeuristic) {
        android.text.TextDirectionHeuristic textDirectionHeuristic2;
        android.text.TextDirectionHeuristic textDirectionHeuristic3 = android.text.TextDirectionHeuristics.FIRSTSTRONG_RTL;
        if (textDirectionHeuristic == textDirectionHeuristic3 || textDirectionHeuristic == (textDirectionHeuristic2 = android.text.TextDirectionHeuristics.FIRSTSTRONG_LTR)) {
            return 1;
        }
        if (textDirectionHeuristic == android.text.TextDirectionHeuristics.ANYRTL_LTR) {
            return 2;
        }
        if (textDirectionHeuristic == android.text.TextDirectionHeuristics.LTR) {
            return 3;
        }
        if (textDirectionHeuristic == android.text.TextDirectionHeuristics.RTL) {
            return 4;
        }
        if (textDirectionHeuristic == android.text.TextDirectionHeuristics.LOCALE) {
            return 5;
        }
        if (textDirectionHeuristic == textDirectionHeuristic2) {
            return 6;
        }
        return textDirectionHeuristic == textDirectionHeuristic3 ? 7 : 1;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static void m8045(android.widget.TextView textView, int i) {
        p132.C2588.m9305(i);
        int fontMetricsInt = textView.getPaint().getFontMetricsInt(null);
        if (i != fontMetricsInt) {
            textView.setLineSpacing(i - fontMetricsInt, 1.0f);
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static android.view.ActionMode.Callback m8046(android.widget.TextView textView, android.view.ActionMode.Callback callback) {
        int i = android.os.Build.VERSION.SDK_INT;
        return (i < 26 || i > 27 || (callback instanceof p110.C2243.ActionModeCallbackC2244) || callback == null) ? callback : new p110.C2243.ActionModeCallbackC2244(callback, textView);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static void m8047(android.widget.TextView textView, int i) {
        p132.C2588.m9305(i);
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            textView.setFirstBaselineToTopHeight(i);
            return;
        }
        android.graphics.Paint.FontMetricsInt fontMetricsInt = textView.getPaint().getFontMetricsInt();
        int i2 = textView.getIncludeFontPadding() ? fontMetricsInt.top : fontMetricsInt.ascent;
        if (i > java.lang.Math.abs(i2)) {
            textView.setPadding(textView.getPaddingLeft(), i + i2, textView.getPaddingRight(), textView.getPaddingBottom());
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static void m8048(android.widget.TextView textView, p093.C1997 c1997) {
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            textView.setText(c1997.m7221());
        } else {
            if (!m8040(textView).m7225(c1997.m7222())) {
                throw new java.lang.IllegalArgumentException("Given text can not be applied to TextView.");
            }
            textView.setText(c1997);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.text.TextDirectionHeuristic m8049(android.widget.TextView textView) {
        if (textView.getTransformationMethod() instanceof android.text.method.PasswordTransformationMethod) {
            return android.text.TextDirectionHeuristics.LTR;
        }
        if (android.os.Build.VERSION.SDK_INT >= 28 && (textView.getInputType() & 15) == 3) {
            byte directionality = java.lang.Character.getDirectionality(android.icu.text.DecimalFormatSymbols.getInstance(textView.getTextLocale()).getDigitStrings()[0].codePointAt(0));
            return (directionality == 1 || directionality == 2) ? android.text.TextDirectionHeuristics.RTL : android.text.TextDirectionHeuristics.LTR;
        }
        boolean z = textView.getLayoutDirection() == 1;
        switch (textView.getTextDirection()) {
            case 2:
                return android.text.TextDirectionHeuristics.ANYRTL_LTR;
            case 3:
                return android.text.TextDirectionHeuristics.LTR;
            case 4:
                return android.text.TextDirectionHeuristics.RTL;
            case 5:
                return android.text.TextDirectionHeuristics.LOCALE;
            case 6:
                return android.text.TextDirectionHeuristics.FIRSTSTRONG_LTR;
            case 7:
                return android.text.TextDirectionHeuristics.FIRSTSTRONG_RTL;
            default:
                return z ? android.text.TextDirectionHeuristics.FIRSTSTRONG_RTL : android.text.TextDirectionHeuristics.FIRSTSTRONG_LTR;
        }
    }
}
