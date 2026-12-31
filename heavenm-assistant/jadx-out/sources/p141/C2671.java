package p141;

/* JADX INFO: renamed from: 䆛.ሧ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2671 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.text.TextPaint f11544;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.widget.TextView f11545;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final p141.C2671.C2673 f11551;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.content.Context f11553;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final android.graphics.RectF f11542 = new android.graphics.RectF();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    @android.annotation.SuppressLint({"BanConcurrentHashMap"})
    public static java.util.concurrent.ConcurrentHashMap<java.lang.String, java.lang.reflect.Method> f11543 = new java.util.concurrent.ConcurrentHashMap<>();

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    @android.annotation.SuppressLint({"BanConcurrentHashMap"})
    public static java.util.concurrent.ConcurrentHashMap<java.lang.String, java.lang.reflect.Field> f11541 = new java.util.concurrent.ConcurrentHashMap<>();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f11549 = 0;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f11546 = false;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float f11547 = -1.0f;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float f11552 = -1.0f;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public float f11554 = -1.0f;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int[] f11548 = new int[0];

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f11550 = false;

    /* JADX INFO: renamed from: 䆛.ሧ$ᡋ, reason: contains not printable characters */
    public static class C2672 extends p141.C2671.C2674 {
        @Override // p141.C2671.C2673
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean mo9532(android.widget.TextView textView) {
            return textView.isHorizontallyScrollable();
        }

        @Override // p141.C2671.C2674, p141.C2671.C2673
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo9533(android.text.StaticLayout.Builder builder, android.widget.TextView textView) {
            builder.setTextDirection(textView.getTextDirectionHeuristic());
        }
    }

    /* JADX INFO: renamed from: 䆛.ሧ$ⰼ, reason: contains not printable characters */
    public static class C2673 {
        /* JADX INFO: renamed from: ᡋ */
        public boolean mo9532(android.widget.TextView textView) {
            return ((java.lang.Boolean) p141.C2671.m9505(textView, "getHorizontallyScrolling", java.lang.Boolean.FALSE)).booleanValue();
        }

        /* JADX INFO: renamed from: Ⲩ */
        public void mo9533(android.text.StaticLayout.Builder builder, android.widget.TextView textView) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: 䆛.ሧ$Ⲩ, reason: contains not printable characters */
    public static class C2674 extends p141.C2671.C2673 {
        @Override // p141.C2671.C2673
        /* JADX INFO: renamed from: Ⲩ */
        public void mo9533(android.text.StaticLayout.Builder builder, android.widget.TextView textView) {
            builder.setTextDirection((android.text.TextDirectionHeuristic) p141.C2671.m9505(textView, "getTextDirectionHeuristic", android.text.TextDirectionHeuristics.FIRSTSTRONG_LTR));
        }
    }

    public C2671(android.widget.TextView textView) {
        this.f11545 = textView;
        this.f11553 = textView.getContext();
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            this.f11551 = new p141.C2671.C2672();
        } else {
            this.f11551 = new p141.C2671.C2674();
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static <T> T m9505(java.lang.Object obj, java.lang.String str, T t) {
        try {
            return (T) m9506(str).invoke(obj, null);
        } catch (java.lang.Exception unused) {
            return t;
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static java.lang.reflect.Method m9506(java.lang.String str) {
        try {
            java.lang.reflect.Method declaredMethod = f11543.get(str);
            if (declaredMethod == null && (declaredMethod = android.widget.TextView.class.getDeclaredMethod(str, null)) != null) {
                declaredMethod.setAccessible(true);
                f11543.put(str, declaredMethod);
            }
            return declaredMethod;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final boolean m9507() {
        return !(this.f11545 instanceof p141.C2682);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m9508() {
        return java.lang.Math.round(this.f11552);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final boolean m9509(int i, android.graphics.RectF rectF) {
        java.lang.CharSequence transformation;
        java.lang.CharSequence text = this.f11545.getText();
        android.text.method.TransformationMethod transformationMethod = this.f11545.getTransformationMethod();
        if (transformationMethod != null && (transformation = transformationMethod.getTransformation(text, this.f11545)) != null) {
            text = transformation;
        }
        int maxLines = this.f11545.getMaxLines();
        m9529(i);
        android.text.StaticLayout staticLayoutM9526 = m9526(text, (android.text.Layout.Alignment) m9505(this.f11545, "getLayoutAlignment", android.text.Layout.Alignment.ALIGN_NORMAL), java.lang.Math.round(rectF.right), maxLines);
        return (maxLines == -1 || (staticLayoutM9526.getLineCount() <= maxLines && staticLayoutM9526.getLineEnd(staticLayoutM9526.getLineCount() - 1) == text.length())) && ((float) staticLayoutM9526.getHeight()) <= rectF.bottom;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m9510(android.util.AttributeSet attributeSet, int i) {
        int resourceId;
        android.content.Context context = this.f11553;
        int[] iArr = p078.C1691.f8812;
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i, 0);
        android.widget.TextView textView = this.f11545;
        p116.C2415.m8664(textView, textView.getContext(), iArr, attributeSet, typedArrayObtainStyledAttributes, i, 0);
        int i2 = p078.C1691.f8674;
        if (typedArrayObtainStyledAttributes.hasValue(i2)) {
            this.f11549 = typedArrayObtainStyledAttributes.getInt(i2, 0);
        }
        int i3 = p078.C1691.f8777;
        float dimension = typedArrayObtainStyledAttributes.hasValue(i3) ? typedArrayObtainStyledAttributes.getDimension(i3, -1.0f) : -1.0f;
        int i4 = p078.C1691.f8750;
        float dimension2 = typedArrayObtainStyledAttributes.hasValue(i4) ? typedArrayObtainStyledAttributes.getDimension(i4, -1.0f) : -1.0f;
        int i5 = p078.C1691.f8639;
        float dimension3 = typedArrayObtainStyledAttributes.hasValue(i5) ? typedArrayObtainStyledAttributes.getDimension(i5, -1.0f) : -1.0f;
        int i6 = p078.C1691.f8599;
        if (typedArrayObtainStyledAttributes.hasValue(i6) && (resourceId = typedArrayObtainStyledAttributes.getResourceId(i6, 0)) > 0) {
            android.content.res.TypedArray typedArrayObtainTypedArray = typedArrayObtainStyledAttributes.getResources().obtainTypedArray(resourceId);
            m9519(typedArrayObtainTypedArray);
            typedArrayObtainTypedArray.recycle();
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!m9507()) {
            this.f11549 = 0;
            return;
        }
        if (this.f11549 == 1) {
            if (!this.f11550) {
                android.util.DisplayMetrics displayMetrics = this.f11553.getResources().getDisplayMetrics();
                if (dimension2 == -1.0f) {
                    dimension2 = android.util.TypedValue.applyDimension(2, 12.0f, displayMetrics);
                }
                if (dimension3 == -1.0f) {
                    dimension3 = android.util.TypedValue.applyDimension(2, 112.0f, displayMetrics);
                }
                if (dimension == -1.0f) {
                    dimension = 1.0f;
                }
                m9530(dimension2, dimension3, dimension);
            }
            m9516();
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m9511(int[] iArr, int i) {
        if (m9507()) {
            int length = iArr.length;
            if (length > 0) {
                int[] iArrCopyOf = new int[length];
                if (i == 0) {
                    iArrCopyOf = java.util.Arrays.copyOf(iArr, length);
                } else {
                    android.util.DisplayMetrics displayMetrics = this.f11553.getResources().getDisplayMetrics();
                    for (int i2 = 0; i2 < length; i2++) {
                        iArrCopyOf[i2] = java.lang.Math.round(android.util.TypedValue.applyDimension(i, iArr[i2], displayMetrics));
                    }
                }
                this.f11548 = m9515(iArrCopyOf);
                if (!m9512()) {
                    throw new java.lang.IllegalArgumentException("None of the preset sizes is valid: " + java.util.Arrays.toString(iArr));
                }
            } else {
                this.f11550 = false;
            }
            if (m9516()) {
                m9520();
            }
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final boolean m9512() {
        int[] iArr = this.f11548;
        int length = iArr.length;
        boolean z = length > 0;
        this.f11550 = z;
        if (z) {
            this.f11549 = 1;
            this.f11552 = iArr[0];
            this.f11554 = iArr[length - 1];
            this.f11547 = -1.0f;
        }
        return z;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m9513() {
        return m9507() && this.f11549 != 0;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m9514() {
        return java.lang.Math.round(this.f11547);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int[] m9515(int[] iArr) {
        int length = iArr.length;
        if (length != 0) {
            java.util.Arrays.sort(iArr);
            java.util.ArrayList arrayList = new java.util.ArrayList();
            for (int i : iArr) {
                if (i > 0 && java.util.Collections.binarySearch(arrayList, java.lang.Integer.valueOf(i)) < 0) {
                    arrayList.add(java.lang.Integer.valueOf(i));
                }
            }
            if (length != arrayList.size()) {
                int size = arrayList.size();
                int[] iArr2 = new int[size];
                for (int i2 = 0; i2 < size; i2++) {
                    iArr2[i2] = ((java.lang.Integer) arrayList.get(i2)).intValue();
                }
                return iArr2;
            }
        }
        return iArr;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final boolean m9516() {
        if (m9507() && this.f11549 == 1) {
            if (!this.f11550 || this.f11548.length == 0) {
                int iFloor = ((int) java.lang.Math.floor((this.f11554 - this.f11552) / this.f11547)) + 1;
                int[] iArr = new int[iFloor];
                for (int i = 0; i < iFloor; i++) {
                    iArr[i] = java.lang.Math.round(this.f11552 + (i * this.f11547));
                }
                this.f11548 = m9515(iArr);
            }
            this.f11546 = true;
        } else {
            this.f11546 = false;
        }
        return this.f11546;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9517() {
        this.f11549 = 0;
        this.f11552 = -1.0f;
        this.f11554 = -1.0f;
        this.f11547 = -1.0f;
        this.f11548 = new int[0];
        this.f11546 = false;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int m9518(android.graphics.RectF rectF) {
        int length = this.f11548.length;
        if (length == 0) {
            throw new java.lang.IllegalStateException("No available text sizes to choose from.");
        }
        int i = 1;
        int i2 = length - 1;
        int i3 = 0;
        while (i <= i2) {
            int i4 = (i + i2) / 2;
            if (m9509(this.f11548[i4], rectF)) {
                int i5 = i4 + 1;
                i3 = i;
                i = i5;
            } else {
                i3 = i4 - 1;
                i2 = i3;
            }
        }
        return this.f11548[i3];
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m9519(android.content.res.TypedArray typedArray) {
        int length = typedArray.length();
        int[] iArr = new int[length];
        if (length > 0) {
            for (int i = 0; i < length; i++) {
                iArr[i] = typedArray.getDimensionPixelSize(i, -1);
            }
            this.f11548 = m9515(iArr);
            m9512();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9520() {
        if (m9513()) {
            if (this.f11546) {
                if (this.f11545.getMeasuredHeight() <= 0 || this.f11545.getMeasuredWidth() <= 0) {
                    return;
                }
                int measuredWidth = this.f11551.mo9532(this.f11545) ? 1048576 : (this.f11545.getMeasuredWidth() - this.f11545.getTotalPaddingLeft()) - this.f11545.getTotalPaddingRight();
                int height = (this.f11545.getHeight() - this.f11545.getCompoundPaddingBottom()) - this.f11545.getCompoundPaddingTop();
                if (measuredWidth <= 0 || height <= 0) {
                    return;
                }
                android.graphics.RectF rectF = f11542;
                synchronized (rectF) {
                    try {
                        rectF.setEmpty();
                        rectF.right = measuredWidth;
                        rectF.bottom = height;
                        float fM9518 = m9518(rectF);
                        if (fM9518 != this.f11545.getTextSize()) {
                            m9524(0, fM9518);
                        }
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
            }
            this.f11546 = true;
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m9521(int i) {
        if (m9507()) {
            if (i == 0) {
                m9517();
                return;
            }
            if (i != 1) {
                throw new java.lang.IllegalArgumentException("Unknown auto-size text type: " + i);
            }
            android.util.DisplayMetrics displayMetrics = this.f11553.getResources().getDisplayMetrics();
            m9530(android.util.TypedValue.applyDimension(2, 12.0f, displayMetrics), android.util.TypedValue.applyDimension(2, 112.0f, displayMetrics), 1.0f);
            if (m9516()) {
                m9520();
            }
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m9522(float f) {
        if (f != this.f11545.getPaint().getTextSize()) {
            this.f11545.getPaint().setTextSize(f);
            boolean zIsInLayout = this.f11545.isInLayout();
            if (this.f11545.getLayout() != null) {
                this.f11546 = false;
                try {
                    java.lang.reflect.Method methodM9506 = m9506("nullLayouts");
                    if (methodM9506 != null) {
                        methodM9506.invoke(this.f11545, null);
                    }
                } catch (java.lang.Exception unused) {
                }
                if (zIsInLayout) {
                    this.f11545.forceLayout();
                } else {
                    this.f11545.requestLayout();
                }
                this.f11545.invalidate();
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m9523() {
        return java.lang.Math.round(this.f11554);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m9524(int i, float f) {
        android.content.Context context = this.f11553;
        m9522(android.util.TypedValue.applyDimension(i, f, (context == null ? android.content.res.Resources.getSystem() : context.getResources()).getDisplayMetrics()));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m9525() {
        return this.f11549;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.text.StaticLayout m9526(java.lang.CharSequence charSequence, android.text.Layout.Alignment alignment, int i, int i2) {
        return m9531(charSequence, alignment, i, i2);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m9527(int i, int i2, int i3, int i4) {
        if (m9507()) {
            android.util.DisplayMetrics displayMetrics = this.f11553.getResources().getDisplayMetrics();
            m9530(android.util.TypedValue.applyDimension(i4, i, displayMetrics), android.util.TypedValue.applyDimension(i4, i2, displayMetrics), android.util.TypedValue.applyDimension(i4, i3, displayMetrics));
            if (m9516()) {
                m9520();
            }
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int[] m9528() {
        return this.f11548;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m9529(int i) {
        android.text.TextPaint textPaint = this.f11544;
        if (textPaint == null) {
            this.f11544 = new android.text.TextPaint();
        } else {
            textPaint.reset();
        }
        this.f11544.set(this.f11545.getPaint());
        this.f11544.setTextSize(i);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final void m9530(float f, float f2, float f3) {
        if (f <= 0.0f) {
            throw new java.lang.IllegalArgumentException("Minimum auto-size text size (" + f + "px) is less or equal to (0px)");
        }
        if (f2 <= f) {
            throw new java.lang.IllegalArgumentException("Maximum auto-size text size (" + f2 + "px) is less or equal to minimum auto-size text size (" + f + "px)");
        }
        if (f3 <= 0.0f) {
            throw new java.lang.IllegalArgumentException("The auto-size step granularity (" + f3 + "px) is less or equal to (0px)");
        }
        this.f11549 = 1;
        this.f11552 = f;
        this.f11554 = f2;
        this.f11547 = f3;
        this.f11550 = false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.text.StaticLayout m9531(java.lang.CharSequence charSequence, android.text.Layout.Alignment alignment, int i, int i2) {
        android.text.StaticLayout.Builder builderObtain = android.text.StaticLayout.Builder.obtain(charSequence, 0, charSequence.length(), this.f11544, i);
        android.text.StaticLayout.Builder hyphenationFrequency = builderObtain.setAlignment(alignment).setLineSpacing(this.f11545.getLineSpacingExtra(), this.f11545.getLineSpacingMultiplier()).setIncludePad(this.f11545.getIncludeFontPadding()).setBreakStrategy(this.f11545.getBreakStrategy()).setHyphenationFrequency(this.f11545.getHyphenationFrequency());
        if (i2 == -1) {
            i2 = Integer.MAX_VALUE;
        }
        hyphenationFrequency.setMaxLines(i2);
        try {
            this.f11551.mo9533(builderObtain, this.f11545);
        } catch (java.lang.ClassCastException unused) {
        }
        return builderObtain.build();
    }
}
