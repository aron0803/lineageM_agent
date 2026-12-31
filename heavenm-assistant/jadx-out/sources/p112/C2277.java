package p112;

/* JADX INFO: renamed from: 㫗.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2277 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object[] f10623 = new java.lang.Object[2];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.Class<?>[] f10617 = {android.content.Context.class, android.util.AttributeSet.class};

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final int[] f10618 = {android.R.attr.onClick};

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final int[] f10621 = {android.R.attr.accessibilityHeading};

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int[] f10622 = {android.R.attr.accessibilityPaneTitle};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final int[] f10619 = {android.R.attr.screenReaderFocusable};

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.lang.String[] f10620 = {"android.widget.", "android.view.", "android.webkit."};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p137.C2615<java.lang.String, java.lang.reflect.Constructor<? extends android.view.View>> f10616 = new p137.C2615<>();

    /* JADX INFO: renamed from: 㫗.Խ$Ⲩ, reason: contains not printable characters */
    public static class ViewOnClickListenerC2278 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.view.View f10624;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.String f10625;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.reflect.Method f10626;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.content.Context f10627;

        public ViewOnClickListenerC2278(android.view.View view, java.lang.String str) {
            this.f10624 = view;
            this.f10625 = str;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            if (this.f10626 == null) {
                m8282(this.f10624.getContext());
            }
            try {
                this.f10626.invoke(this.f10627, view);
            } catch (java.lang.IllegalAccessException e) {
                throw new java.lang.IllegalStateException("Could not execute non-public method for android:onClick", e);
            } catch (java.lang.reflect.InvocationTargetException e2) {
                throw new java.lang.IllegalStateException("Could not execute method for android:onClick", e2);
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m8282(android.content.Context context) {
            java.lang.String str;
            java.lang.reflect.Method method;
            while (context != null) {
                try {
                    if (!context.isRestricted() && (method = context.getClass().getMethod(this.f10625, android.view.View.class)) != null) {
                        this.f10626 = method;
                        this.f10627 = context;
                        return;
                    }
                } catch (java.lang.NoSuchMethodException unused) {
                }
                context = context instanceof android.content.ContextWrapper ? ((android.content.ContextWrapper) context).getBaseContext() : null;
            }
            int id = this.f10624.getId();
            if (id == -1) {
                str = "";
            } else {
                str = " with id '" + this.f10624.getContext().getResources().getResourceEntryName(id) + "'";
            }
            throw new java.lang.IllegalStateException("Could not find method " + this.f10625 + "(View) in a parent or ancestor Context for android:onClick attribute defined on view " + this.f10624.getClass() + str);
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static android.content.Context m8265(android.content.Context context, android.util.AttributeSet attributeSet, boolean z, boolean z2) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p078.C1691.f8679, 0, 0);
        int resourceId = z ? typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8721, 0) : 0;
        if (z2 && resourceId == 0) {
            resourceId = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8745, 0);
        }
        typedArrayObtainStyledAttributes.recycle();
        return (resourceId == 0 || ((context instanceof p114.C2378) && ((p114.C2378) context).m8593() == resourceId)) ? context : new p114.C2378(context, resourceId);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p141.C2749 m8266(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2749(context, attributeSet);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p141.C2697 m8267(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2697(context, attributeSet);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final android.view.View m8268(android.view.View view, java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet, boolean z, boolean z2, boolean z3, boolean z4) {
        android.view.View viewM8278;
        android.content.Context context2 = (!z || view == null) ? context : view.getContext();
        if (z2 || z3) {
            context2 = m8265(context2, attributeSet, z2, z3);
        }
        if (z4) {
            context2 = p141.C2722.m9690(context2);
        }
        str.getClass();
        switch (str) {
            case "RatingBar":
                viewM8278 = m8278(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "CheckedTextView":
                viewM8278 = m8273(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "MultiAutoCompleteTextView":
                viewM8278 = m8280(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "TextView":
                viewM8278 = mo3549(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "ImageButton":
                viewM8278 = m8266(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "SeekBar":
                viewM8278 = m8281(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "Spinner":
                viewM8278 = m8270(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "RadioButton":
                viewM8278 = mo3551(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "ToggleButton":
                viewM8278 = m8267(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "ImageView":
                viewM8278 = m8269(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "AutoCompleteTextView":
                viewM8278 = mo3550(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "CheckBox":
                viewM8278 = mo3553(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "EditText":
                viewM8278 = m8277(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            case "Button":
                viewM8278 = mo3552(context2, attributeSet);
                m8272(viewM8278, str);
                break;
            default:
                viewM8278 = m8279(context2, str, attributeSet);
                break;
        }
        if (viewM8278 == null && context != context2) {
            viewM8278 = m8276(context2, str, attributeSet);
        }
        if (viewM8278 != null) {
            m8271(viewM8278, attributeSet);
            m8274(context2, viewM8278, attributeSet);
        }
        return viewM8278;
    }

    /* JADX INFO: renamed from: ᔫ */
    public p141.C2688 mo3549(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2688(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p141.C2680 m8269(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2680(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.appcompat.widget.AppCompatSpinner m8270(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.AppCompatSpinner(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m8271(android.view.View view, android.util.AttributeSet attributeSet) {
        android.content.Context context = view.getContext();
        if ((context instanceof android.content.ContextWrapper) && p116.C2415.m8678(view)) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f10618);
            java.lang.String string = typedArrayObtainStyledAttributes.getString(0);
            if (string != null) {
                view.setOnClickListener(new p112.C2277.ViewOnClickListenerC2278(view, string));
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m8272(android.view.View view, java.lang.String str) {
        if (view != null) {
            return;
        }
        throw new java.lang.IllegalStateException(getClass().getName() + " asked to inflate view for <" + str + ">, but returned null");
    }

    /* JADX INFO: renamed from: ⰼ */
    public p141.C2698 mo3550(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2698(context, attributeSet);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p141.C2753 m8273(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2753(context, attributeSet);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m8274(android.content.Context context, android.view.View view, android.util.AttributeSet attributeSet) {
        if (android.os.Build.VERSION.SDK_INT > 28) {
            return;
        }
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f10621);
        if (typedArrayObtainStyledAttributes.hasValue(0)) {
            p116.C2415.m8709(view, typedArrayObtainStyledAttributes.getBoolean(0, false));
        }
        typedArrayObtainStyledAttributes.recycle();
        android.content.res.TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, f10622);
        if (typedArrayObtainStyledAttributes2.hasValue(0)) {
            p116.C2415.m8724(view, typedArrayObtainStyledAttributes2.getString(0));
        }
        typedArrayObtainStyledAttributes2.recycle();
        android.content.res.TypedArray typedArrayObtainStyledAttributes3 = context.obtainStyledAttributes(attributeSet, f10619);
        if (typedArrayObtainStyledAttributes3.hasValue(0)) {
            p116.C2415.m8663(view, typedArrayObtainStyledAttributes3.getBoolean(0, false));
        }
        typedArrayObtainStyledAttributes3.recycle();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final android.view.View m8275(android.content.Context context, java.lang.String str, java.lang.String str2) {
        java.lang.String str3;
        p137.C2615<java.lang.String, java.lang.reflect.Constructor<? extends android.view.View>> c2615 = f10616;
        java.lang.reflect.Constructor<? extends android.view.View> constructor = c2615.get(str);
        if (constructor == null) {
            if (str2 != null) {
                try {
                    str3 = str2 + str;
                } catch (java.lang.Exception unused) {
                    return null;
                }
            } else {
                str3 = str;
            }
            constructor = java.lang.Class.forName(str3, false, context.getClassLoader()).asSubclass(android.view.View.class).getConstructor(f10617);
            c2615.put(str, constructor);
        }
        constructor.setAccessible(true);
        return constructor.newInstance(this.f10623);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final android.view.View m8276(android.content.Context context, java.lang.String str, android.util.AttributeSet attributeSet) {
        if (str.equals("view")) {
            str = attributeSet.getAttributeValue(null, "class");
        }
        try {
            java.lang.Object[] objArr = this.f10623;
            objArr[0] = context;
            objArr[1] = attributeSet;
            if (-1 != str.indexOf(46)) {
                return m8275(context, str, null);
            }
            int i = 0;
            while (true) {
                java.lang.String[] strArr = f10620;
                if (i >= strArr.length) {
                    return null;
                }
                android.view.View viewM8275 = m8275(context, str, strArr[i]);
                if (viewM8275 != null) {
                    return viewM8275;
                }
                i++;
            }
        } catch (java.lang.Exception unused) {
            return null;
        } finally {
            java.lang.Object[] objArr2 = this.f10623;
            objArr2[0] = null;
            objArr2[1] = null;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p141.C2682 m8277(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2682(context, attributeSet);
    }

    /* JADX INFO: renamed from: 㭈 */
    public p141.C2708 mo3551(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2708(context, attributeSet);
    }

    /* JADX INFO: renamed from: 㷘 */
    public androidx.appcompat.widget.AppCompatButton mo3552(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.AppCompatButton(context, attributeSet);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p141.C2723 m8278(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2723(context, attributeSet);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.View m8279(android.content.Context context, java.lang.String str, android.util.AttributeSet attributeSet) {
        return null;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p141.C2662 m8280(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2662(context, attributeSet);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p141.C2694 m8281(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new p141.C2694(context, attributeSet);
    }

    /* JADX INFO: renamed from: 䊌 */
    public androidx.appcompat.widget.AppCompatCheckBox mo3553(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.AppCompatCheckBox(context, attributeSet);
    }
}
