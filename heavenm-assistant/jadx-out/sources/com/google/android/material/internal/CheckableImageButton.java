package com.google.android.material.internal;

/* JADX INFO: loaded from: classes.dex */
public class CheckableImageButton extends p141.C2749 implements android.widget.Checkable {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final int[] f2949 = {android.R.attr.state_checked};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f2950;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f2951;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f2952;

    /* JADX INFO: renamed from: com.google.android.material.internal.CheckableImageButton$ᡋ, reason: contains not printable characters */
    public static class C0677 extends p025.AbstractC1050 {
        public static final android.os.Parcelable.Creator<com.google.android.material.internal.CheckableImageButton.C0677> CREATOR = new com.google.android.material.internal.CheckableImageButton.C0677.C0678();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f2953;

        /* JADX INFO: renamed from: com.google.android.material.internal.CheckableImageButton$ᡋ$Ⲩ, reason: contains not printable characters */
        public static class C0678 implements android.os.Parcelable.ClassLoaderCreator<com.google.android.material.internal.CheckableImageButton.C0677> {
            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.internal.CheckableImageButton.C0677 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                return new com.google.android.material.internal.CheckableImageButton.C0677(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.internal.CheckableImageButton.C0677[] newArray(int i) {
                return new com.google.android.material.internal.CheckableImageButton.C0677[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.internal.CheckableImageButton.C0677 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.material.internal.CheckableImageButton.C0677(parcel, null);
            }
        }

        public C0677(android.os.Parcelable parcelable) {
            super(parcelable);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        private void m3408(android.os.Parcel parcel) {
            this.f2953 = parcel.readInt() == 1;
        }

        @Override // p025.AbstractC1050, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.f2953 ? 1 : 0);
        }

        public C0677(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            super(parcel, classLoader);
            m3408(parcel);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.internal.CheckableImageButton$Ⲩ, reason: contains not printable characters */
    public class C0679 extends p116.C2459 {
        public C0679() {
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: ⱍ */
        public void mo828(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            super.mo828(view, accessibilityEvent);
            accessibilityEvent.setChecked(com.google.android.material.internal.CheckableImageButton.this.isChecked());
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            super.mo829(view, c2044);
            c2044.m7356(com.google.android.material.internal.CheckableImageButton.this.m3407());
            c2044.m7373(com.google.android.material.internal.CheckableImageButton.this.isChecked());
        }
    }

    public CheckableImageButton(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8515);
    }

    @Override // android.widget.Checkable
    public boolean isChecked() {
        return this.f2952;
    }

    @Override // android.widget.ImageView, android.view.View
    public int[] onCreateDrawableState(int i) {
        if (!this.f2952) {
            return super.onCreateDrawableState(i);
        }
        int[] iArr = f2949;
        return android.view.View.mergeDrawableStates(super.onCreateDrawableState(i + iArr.length), iArr);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (!(parcelable instanceof com.google.android.material.internal.CheckableImageButton.C0677)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        com.google.android.material.internal.CheckableImageButton.C0677 c0677 = (com.google.android.material.internal.CheckableImageButton.C0677) parcelable;
        super.onRestoreInstanceState(c0677.m5067());
        setChecked(c0677.f2953);
    }

    @Override // android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        com.google.android.material.internal.CheckableImageButton.C0677 c0677 = new com.google.android.material.internal.CheckableImageButton.C0677(super.onSaveInstanceState());
        c0677.f2953 = this.f2952;
        return c0677;
    }

    public void setCheckable(boolean z) {
        if (this.f2950 != z) {
            this.f2950 = z;
            sendAccessibilityEvent(0);
        }
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z) {
        if (!this.f2950 || this.f2952 == z) {
            return;
        }
        this.f2952 = z;
        refreshDrawableState();
        sendAccessibilityEvent(2048);
    }

    public void setPressable(boolean z) {
        this.f2951 = z;
    }

    @Override // android.view.View
    public void setPressed(boolean z) {
        if (this.f2951) {
            super.setPressed(z);
        }
    }

    @Override // android.widget.Checkable
    public void toggle() {
        setChecked(!this.f2952);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m3407() {
        return this.f2950;
    }

    public CheckableImageButton(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f2950 = true;
        this.f2951 = true;
        p116.C2415.m8650(this, new com.google.android.material.internal.CheckableImageButton.C0679());
    }
}
