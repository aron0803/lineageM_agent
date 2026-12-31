package com.flyco.tablayout;

/* JADX INFO: loaded from: classes.dex */
public class SlidingTabLayout extends android.widget.HorizontalScrollView implements androidx.viewpager.widget.ViewPager.InterfaceC0527 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public float f2128;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f2129;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public float f2130;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f2131;

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public boolean f2132;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public int f2133;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f2134;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public boolean f2135;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public int f2136;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public float f2137;

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public int f2138;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.graphics.Path f2139;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public float f2140;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.graphics.Rect f2141;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.graphics.Paint f2142;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f2143;

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public android.graphics.Paint f2144;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public float f2145;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public float f2146;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean f2147;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.viewpager.widget.ViewPager f2148;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f2149;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public float f2150;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public float f2151;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public int f2152;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public int f2153;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public int f2154;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int f2155;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public float f2156;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float f2157;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public float f2158;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.drawable.GradientDrawable f2159;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public int f2160;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f2161;

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public android.util.SparseArray<java.lang.Boolean> f2162;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public int f2163;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.graphics.Paint f2164;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public float f2165;

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public float f2166;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public float f2167;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.graphics.Rect f2168;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.graphics.Paint f2169;

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public int f2170;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public float f2171;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.LinearLayout f2172;

    /* JADX INFO: renamed from: com.flyco.tablayout.SlidingTabLayout$Ⲩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0530 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0530() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            int iIndexOfChild = com.flyco.tablayout.SlidingTabLayout.this.f2172.indexOfChild(view);
            if (iIndexOfChild != -1) {
                if (com.flyco.tablayout.SlidingTabLayout.this.f2148.getCurrentItem() == iIndexOfChild) {
                    com.flyco.tablayout.SlidingTabLayout.m2536(com.flyco.tablayout.SlidingTabLayout.this);
                    return;
                }
                if (com.flyco.tablayout.SlidingTabLayout.this.f2132) {
                    com.flyco.tablayout.SlidingTabLayout.this.f2148.m2492(iIndexOfChild, false);
                } else {
                    com.flyco.tablayout.SlidingTabLayout.this.f2148.setCurrentItem(iIndexOfChild);
                }
                com.flyco.tablayout.SlidingTabLayout.m2536(com.flyco.tablayout.SlidingTabLayout.this);
            }
        }
    }

    public SlidingTabLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static /* synthetic */ p034.InterfaceC1162 m2536(com.flyco.tablayout.SlidingTabLayout slidingTabLayout) {
        slidingTabLayout.getClass();
        return null;
    }

    public int getCurrentTab() {
        return this.f2149;
    }

    public int getDividerColor() {
        return this.f2154;
    }

    public float getDividerPadding() {
        return this.f2156;
    }

    public float getDividerWidth() {
        return this.f2140;
    }

    public int getIndicatorColor() {
        return this.f2155;
    }

    public float getIndicatorCornerRadius() {
        return this.f2150;
    }

    public float getIndicatorHeight() {
        return this.f2158;
    }

    public float getIndicatorMarginBottom() {
        return this.f2171;
    }

    public float getIndicatorMarginLeft() {
        return this.f2137;
    }

    public float getIndicatorMarginRight() {
        return this.f2128;
    }

    public float getIndicatorMarginTop() {
        return this.f2130;
    }

    public int getIndicatorStyle() {
        return this.f2131;
    }

    public float getIndicatorWidth() {
        return this.f2146;
    }

    public int getTabCount() {
        return this.f2129;
    }

    public float getTabPadding() {
        return this.f2167;
    }

    public float getTabWidth() {
        return this.f2151;
    }

    public int getTextBold() {
        return this.f2153;
    }

    public int getTextSelectColor() {
        return this.f2136;
    }

    public int getTextUnselectColor() {
        return this.f2138;
    }

    public float getTextsize() {
        return this.f2145;
    }

    public int getUnderlineColor() {
        return this.f2152;
    }

    public float getUnderlineHeight() {
        return this.f2165;
    }

    @Override // android.view.View
    public void onDraw(android.graphics.Canvas canvas) {
        super.onDraw(canvas);
        if (isInEditMode() || this.f2129 <= 0) {
            return;
        }
        int height = getHeight();
        int paddingLeft = getPaddingLeft();
        float f = this.f2140;
        if (f > 0.0f) {
            this.f2169.setStrokeWidth(f);
            this.f2169.setColor(this.f2154);
            for (int i = 0; i < this.f2129 - 1; i++) {
                android.view.View childAt = this.f2172.getChildAt(i);
                canvas.drawLine(childAt.getRight() + paddingLeft, this.f2156, childAt.getRight() + paddingLeft, height - this.f2156, this.f2169);
            }
        }
        if (this.f2165 > 0.0f) {
            this.f2164.setColor(this.f2152);
            if (this.f2160 == 80) {
                float f2 = height;
                canvas.drawRect(paddingLeft, f2 - this.f2165, this.f2172.getWidth() + paddingLeft, f2, this.f2164);
            } else {
                canvas.drawRect(paddingLeft, 0.0f, this.f2172.getWidth() + paddingLeft, this.f2165, this.f2164);
            }
        }
        m2542();
        int i2 = this.f2131;
        if (i2 == 1) {
            if (this.f2158 > 0.0f) {
                this.f2142.setColor(this.f2155);
                this.f2139.reset();
                float f3 = height;
                this.f2139.moveTo(this.f2141.left + paddingLeft, f3);
                android.graphics.Path path = this.f2139;
                android.graphics.Rect rect = this.f2141;
                path.lineTo((rect.left / 2) + paddingLeft + (rect.right / 2), f3 - this.f2158);
                this.f2139.lineTo(paddingLeft + this.f2141.right, f3);
                this.f2139.close();
                canvas.drawPath(this.f2139, this.f2142);
                return;
            }
            return;
        }
        if (i2 == 2) {
            if (this.f2158 < 0.0f) {
                this.f2158 = (height - this.f2130) - this.f2171;
            }
            float f4 = this.f2158;
            if (f4 > 0.0f) {
                float f5 = this.f2150;
                if (f5 < 0.0f || f5 > f4 / 2.0f) {
                    this.f2150 = f4 / 2.0f;
                }
                this.f2159.setColor(this.f2155);
                android.graphics.drawable.GradientDrawable gradientDrawable = this.f2159;
                int i3 = ((int) this.f2137) + paddingLeft;
                android.graphics.Rect rect2 = this.f2141;
                int i4 = i3 + rect2.left;
                float f6 = this.f2130;
                gradientDrawable.setBounds(i4, (int) f6, (int) ((paddingLeft + rect2.right) - this.f2128), (int) (f6 + this.f2158));
                this.f2159.setCornerRadius(this.f2150);
                this.f2159.draw(canvas);
                return;
            }
            return;
        }
        if (this.f2158 > 0.0f) {
            this.f2159.setColor(this.f2155);
            if (this.f2163 == 80) {
                android.graphics.drawable.GradientDrawable gradientDrawable2 = this.f2159;
                int i5 = ((int) this.f2137) + paddingLeft;
                android.graphics.Rect rect3 = this.f2141;
                int i6 = i5 + rect3.left;
                int i7 = height - ((int) this.f2158);
                float f7 = this.f2171;
                gradientDrawable2.setBounds(i6, i7 - ((int) f7), (paddingLeft + rect3.right) - ((int) this.f2128), height - ((int) f7));
            } else {
                android.graphics.drawable.GradientDrawable gradientDrawable3 = this.f2159;
                int i8 = ((int) this.f2137) + paddingLeft;
                android.graphics.Rect rect4 = this.f2141;
                int i9 = i8 + rect4.left;
                float f8 = this.f2130;
                gradientDrawable3.setBounds(i9, (int) f8, (paddingLeft + rect4.right) - ((int) this.f2128), ((int) this.f2158) + ((int) f8));
            }
            this.f2159.setCornerRadius(this.f2150);
            this.f2159.draw(canvas);
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (parcelable instanceof android.os.Bundle) {
            android.os.Bundle bundle = (android.os.Bundle) parcelable;
            this.f2149 = bundle.getInt("mCurrentTab");
            parcelable = bundle.getParcelable("instanceState");
            if (this.f2149 != 0 && this.f2172.getChildCount() > 0) {
                m2541(this.f2149);
                m2547();
            }
        }
        super.onRestoreInstanceState(parcelable);
    }

    @Override // android.widget.HorizontalScrollView, android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        android.os.Bundle bundle = new android.os.Bundle();
        bundle.putParcelable("instanceState", super.onSaveInstanceState());
        bundle.putInt("mCurrentTab", this.f2149);
        return bundle;
    }

    public void setCurrentTab(int i) {
        this.f2149 = i;
        this.f2148.setCurrentItem(i);
    }

    public void setDividerColor(int i) {
        this.f2154 = i;
        invalidate();
    }

    public void setDividerPadding(float f) {
        this.f2156 = m2546(f);
        invalidate();
    }

    public void setDividerWidth(float f) {
        this.f2140 = m2546(f);
        invalidate();
    }

    public void setIndicatorColor(int i) {
        this.f2155 = i;
        invalidate();
    }

    public void setIndicatorCornerRadius(float f) {
        this.f2150 = m2546(f);
        invalidate();
    }

    public void setIndicatorGravity(int i) {
        this.f2163 = i;
        invalidate();
    }

    public void setIndicatorHeight(float f) {
        this.f2158 = m2546(f);
        invalidate();
    }

    public void setIndicatorStyle(int i) {
        this.f2131 = i;
        invalidate();
    }

    public void setIndicatorWidth(float f) {
        this.f2146 = m2546(f);
        invalidate();
    }

    public void setIndicatorWidthEqualTitle(boolean z) {
        this.f2135 = z;
        invalidate();
    }

    public void setSnapOnTabClick(boolean z) {
        this.f2132 = z;
    }

    public void setTabPadding(float f) {
        this.f2167 = m2546(f);
        m2540();
    }

    public void setTabSpaceEqual(boolean z) {
        this.f2134 = z;
        m2540();
    }

    public void setTabWidth(float f) {
        this.f2151 = m2546(f);
        m2540();
    }

    public void setTextAllCaps(boolean z) {
        this.f2147 = z;
        m2540();
    }

    public void setTextBold(int i) {
        this.f2153 = i;
        m2540();
    }

    public void setTextSelectColor(int i) {
        this.f2136 = i;
        m2540();
    }

    public void setTextUnselectColor(int i) {
        this.f2138 = i;
        m2540();
    }

    public void setTextsize(float f) {
        this.f2145 = m2543(f);
        m2540();
    }

    public void setUnderlineColor(int i) {
        this.f2152 = i;
        invalidate();
    }

    public void setUnderlineGravity(int i) {
        this.f2160 = i;
        invalidate();
    }

    public void setUnderlineHeight(float f) {
        this.f2165 = m2546(f);
        invalidate();
    }

    public void setViewPager(androidx.viewpager.widget.ViewPager viewPager) {
        if (viewPager == null || viewPager.getAdapter() == null) {
            throw new java.lang.IllegalStateException("ViewPager or ViewPager adapter can not be NULL !");
        }
        this.f2148 = viewPager;
        viewPager.m2510(this);
        this.f2148.m2499(this);
        m2544();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m2539(int i, java.lang.String str, android.view.View view) {
        android.widget.TextView textView = (android.widget.TextView) view.findViewById(p140.C2655.f11513);
        if (textView != null && str != null) {
            textView.setText(str);
        }
        view.setOnClickListener(new com.flyco.tablayout.SlidingTabLayout.ViewOnClickListenerC0530());
        android.widget.LinearLayout.LayoutParams layoutParams = this.f2134 ? new android.widget.LinearLayout.LayoutParams(0, -1, 1.0f) : new android.widget.LinearLayout.LayoutParams(-2, -1);
        if (this.f2151 > 0.0f) {
            layoutParams = new android.widget.LinearLayout.LayoutParams((int) this.f2151, -1);
        }
        this.f2172.addView(view, i, layoutParams);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m2540() {
        int i = 0;
        while (i < this.f2129) {
            android.widget.TextView textView = (android.widget.TextView) this.f2172.getChildAt(i).findViewById(p140.C2655.f11513);
            if (textView != null) {
                textView.setTextColor(i == this.f2149 ? this.f2136 : this.f2138);
                textView.setTextSize(0, this.f2145);
                float f = this.f2167;
                textView.setPadding((int) f, 0, (int) f, 0);
                if (this.f2147) {
                    textView.setText(textView.getText().toString().toUpperCase());
                }
                int i2 = this.f2153;
                if (i2 == 2) {
                    textView.getPaint().setFakeBoldText(true);
                } else if (i2 == 0) {
                    textView.getPaint().setFakeBoldText(false);
                }
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final void m2541(int i) {
        int i2 = 0;
        while (i2 < this.f2129) {
            android.view.View childAt = this.f2172.getChildAt(i2);
            boolean z = i2 == i;
            android.widget.TextView textView = (android.widget.TextView) childAt.findViewById(p140.C2655.f11513);
            if (textView != null) {
                textView.setTextColor(z ? this.f2136 : this.f2138);
                if (this.f2153 == 1) {
                    textView.getPaint().setFakeBoldText(z);
                }
            }
            i2++;
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m2542() {
        android.view.View childAt = this.f2172.getChildAt(this.f2149);
        float left = childAt.getLeft();
        float right = childAt.getRight();
        if (this.f2131 == 0 && this.f2135) {
            android.widget.TextView textView = (android.widget.TextView) childAt.findViewById(p140.C2655.f11513);
            this.f2144.setTextSize(this.f2145);
            this.f2166 = ((right - left) - this.f2144.measureText(textView.getText().toString())) / 2.0f;
        }
        int i = this.f2149;
        if (i < this.f2129 - 1) {
            android.view.View childAt2 = this.f2172.getChildAt(i + 1);
            float left2 = childAt2.getLeft();
            float right2 = childAt2.getRight();
            float f = this.f2157;
            left += (left2 - left) * f;
            right += f * (right2 - right);
            if (this.f2131 == 0 && this.f2135) {
                android.widget.TextView textView2 = (android.widget.TextView) childAt2.findViewById(p140.C2655.f11513);
                this.f2144.setTextSize(this.f2145);
                float fMeasureText = ((right2 - left2) - this.f2144.measureText(textView2.getText().toString())) / 2.0f;
                float f2 = this.f2166;
                this.f2166 = f2 + (this.f2157 * (fMeasureText - f2));
            }
        }
        android.graphics.Rect rect = this.f2141;
        int i2 = (int) left;
        rect.left = i2;
        int i3 = (int) right;
        rect.right = i3;
        if (this.f2131 == 0 && this.f2135) {
            float f3 = this.f2166;
            rect.left = (int) ((left + f3) - 1.0f);
            rect.right = (int) ((right - f3) - 1.0f);
        }
        android.graphics.Rect rect2 = this.f2168;
        rect2.left = i2;
        rect2.right = i3;
        if (this.f2146 < 0.0f) {
            return;
        }
        float left3 = childAt.getLeft() + ((childAt.getWidth() - this.f2146) / 2.0f);
        int i4 = this.f2149;
        if (i4 < this.f2129 - 1) {
            left3 += this.f2157 * ((childAt.getWidth() / 2) + (this.f2172.getChildAt(i4 + 1).getWidth() / 2));
        }
        android.graphics.Rect rect3 = this.f2141;
        int i5 = (int) left3;
        rect3.left = i5;
        rect3.right = (int) (i5 + this.f2146);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m2543(float f) {
        return (int) ((f * this.f2143.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
    }

    @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
    /* JADX INFO: renamed from: ᡋ */
    public void mo2532(int i) {
    }

    @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
    /* JADX INFO: renamed from: ⰼ */
    public void mo2533(int i) {
        m2541(i);
    }

    @Override // androidx.viewpager.widget.ViewPager.InterfaceC0527
    /* JADX INFO: renamed from: Ⲩ */
    public void mo2534(int i, float f, int i2) {
        this.f2149 = i;
        this.f2157 = f;
        m2547();
        invalidate();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m2544() {
        this.f2172.removeAllViews();
        java.util.ArrayList<java.lang.String> arrayList = this.f2161;
        this.f2129 = arrayList == null ? this.f2148.getAdapter().mo6503() : arrayList.size();
        for (int i = 0; i < this.f2129; i++) {
            android.view.View viewInflate = android.view.View.inflate(this.f2143, p140.C2653.f11383, null);
            java.util.ArrayList<java.lang.String> arrayList2 = this.f2161;
            m2539(i, (arrayList2 == null ? this.f2148.getAdapter().mo6499(i) : arrayList2.get(i)).toString(), viewInflate);
        }
        m2540();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m2545(android.content.Context context, android.util.AttributeSet attributeSet) {
        float f;
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p140.C2654.f11493);
        int i = typedArrayObtainStyledAttributes.getInt(p140.C2654.f11442, 0);
        this.f2131 = i;
        this.f2155 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11486, android.graphics.Color.parseColor(i == 2 ? "#4B6A87" : "#ffffff"));
        int i2 = p140.C2654.f11446;
        int i3 = this.f2131;
        if (i3 == 1) {
            f = 4.0f;
        } else {
            f = i3 == 2 ? -1 : 2;
        }
        this.f2158 = typedArrayObtainStyledAttributes.getDimension(i2, m2546(f));
        this.f2146 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11487, m2546(this.f2131 == 1 ? 10.0f : -1.0f));
        this.f2150 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11511, m2546(this.f2131 == 2 ? -1.0f : 0.0f));
        this.f2137 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11490, m2546(0.0f));
        this.f2130 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11484, m2546(this.f2131 == 2 ? 7.0f : 0.0f));
        this.f2128 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11408, m2546(0.0f));
        this.f2171 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11460, m2546(this.f2131 != 2 ? 0.0f : 7.0f));
        this.f2163 = typedArrayObtainStyledAttributes.getInt(p140.C2654.f11431, 80);
        this.f2135 = typedArrayObtainStyledAttributes.getBoolean(p140.C2654.f11405, false);
        this.f2152 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11427, android.graphics.Color.parseColor("#ffffff"));
        this.f2165 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11398, m2546(0.0f));
        this.f2160 = typedArrayObtainStyledAttributes.getInt(p140.C2654.f11440, 80);
        this.f2154 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11492, android.graphics.Color.parseColor("#ffffff"));
        this.f2140 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11472, m2546(0.0f));
        this.f2156 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11436, m2546(12.0f));
        this.f2145 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11456, m2543(14.0f));
        this.f2136 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11430, android.graphics.Color.parseColor("#ffffff"));
        this.f2138 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11404, android.graphics.Color.parseColor("#AAffffff"));
        this.f2153 = typedArrayObtainStyledAttributes.getInt(p140.C2654.f11445, 0);
        this.f2147 = typedArrayObtainStyledAttributes.getBoolean(p140.C2654.f11448, false);
        this.f2134 = typedArrayObtainStyledAttributes.getBoolean(p140.C2654.f11477, false);
        float dimension = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11432, m2546(-1.0f));
        this.f2151 = dimension;
        this.f2167 = typedArrayObtainStyledAttributes.getDimension(p140.C2654.f11476, (this.f2134 || dimension > 0.0f) ? m2546(0.0f) : m2546(20.0f));
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m2546(float f) {
        return (int) ((f * this.f2143.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m2547() {
        if (this.f2129 <= 0) {
            return;
        }
        int width = (int) (this.f2157 * this.f2172.getChildAt(this.f2149).getWidth());
        int left = this.f2172.getChildAt(this.f2149).getLeft() + width;
        if (this.f2149 > 0 || width > 0) {
            int width2 = left - ((getWidth() / 2) - getPaddingLeft());
            m2542();
            android.graphics.Rect rect = this.f2168;
            left = width2 + ((rect.right - rect.left) / 2);
        }
        if (left != this.f2133) {
            this.f2133 = left;
            scrollTo(left, 0);
        }
    }

    public SlidingTabLayout(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f2141 = new android.graphics.Rect();
        this.f2168 = new android.graphics.Rect();
        this.f2159 = new android.graphics.drawable.GradientDrawable();
        this.f2164 = new android.graphics.Paint(1);
        this.f2169 = new android.graphics.Paint(1);
        this.f2142 = new android.graphics.Paint(1);
        this.f2139 = new android.graphics.Path();
        this.f2131 = 0;
        this.f2144 = new android.graphics.Paint(1);
        this.f2162 = new android.util.SparseArray<>();
        setFillViewport(true);
        setWillNotDraw(false);
        setClipChildren(false);
        setClipToPadding(false);
        this.f2143 = context;
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(context);
        this.f2172 = linearLayout;
        addView(linearLayout);
        m2545(context, attributeSet);
        java.lang.String attributeValue = attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "layout_height");
        if (attributeValue.equals("-1") || attributeValue.equals("-2")) {
            return;
        }
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, new int[]{android.R.attr.layout_height});
        this.f2170 = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -2);
        typedArrayObtainStyledAttributes.recycle();
    }

    public void setOnTabSelectListener(p034.InterfaceC1162 interfaceC1162) {
    }
}
