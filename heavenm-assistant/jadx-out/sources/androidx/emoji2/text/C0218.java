package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0218 extends android.text.SpannableStringBuilder {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.Class<?> f959;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.List<androidx.emoji2.text.C0218.C0219> f960;

    /* JADX INFO: renamed from: androidx.emoji2.text.䆛$Ⲩ, reason: contains not printable characters */
    public static class C0219 implements android.text.TextWatcher, android.text.SpanWatcher {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.Object f961;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.util.concurrent.atomic.AtomicInteger f962 = new java.util.concurrent.atomic.AtomicInteger(0);

        public C0219(java.lang.Object obj) {
            this.f961 = obj;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(android.text.Editable editable) {
            ((android.text.TextWatcher) this.f961).afterTextChanged(editable);
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            ((android.text.TextWatcher) this.f961).beforeTextChanged(charSequence, i, i2, i3);
        }

        @Override // android.text.SpanWatcher
        public void onSpanAdded(android.text.Spannable spannable, java.lang.Object obj, int i, int i2) {
            if (this.f962.get() <= 0 || !m959(obj)) {
                ((android.text.SpanWatcher) this.f961).onSpanAdded(spannable, obj, i, i2);
            }
        }

        @Override // android.text.SpanWatcher
        public void onSpanChanged(android.text.Spannable spannable, java.lang.Object obj, int i, int i2, int i3, int i4) {
            if (this.f962.get() <= 0 || !m959(obj)) {
                ((android.text.SpanWatcher) this.f961).onSpanChanged(spannable, obj, i, i2, i3, i4);
            }
        }

        @Override // android.text.SpanWatcher
        public void onSpanRemoved(android.text.Spannable spannable, java.lang.Object obj, int i, int i2) {
            if (this.f962.get() <= 0 || !m959(obj)) {
                ((android.text.SpanWatcher) this.f961).onSpanRemoved(spannable, obj, i, i2);
            }
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            ((android.text.TextWatcher) this.f961).onTextChanged(charSequence, i, i2, i3);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final boolean m959(java.lang.Object obj) {
            return obj instanceof androidx.emoji2.text.AbstractC0182;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final void m960() {
            this.f962.decrementAndGet();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m961() {
            this.f962.incrementAndGet();
        }
    }

    public C0218(java.lang.Class<?> cls, java.lang.CharSequence charSequence) {
        super(charSequence);
        this.f960 = new java.util.ArrayList();
        p132.C2588.m9308(cls, "watcherClass cannot be null");
        this.f959 = cls;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static androidx.emoji2.text.C0218 m950(java.lang.Class<?> cls, java.lang.CharSequence charSequence) {
        return new androidx.emoji2.text.C0218(cls, charSequence);
    }

    @Override // android.text.SpannableStringBuilder, android.text.Spanned
    public int getSpanEnd(java.lang.Object obj) {
        androidx.emoji2.text.C0218.C0219 c0219M954;
        if (m951(obj) && (c0219M954 = m954(obj)) != null) {
            obj = c0219M954;
        }
        return super.getSpanEnd(obj);
    }

    @Override // android.text.SpannableStringBuilder, android.text.Spanned
    public int getSpanFlags(java.lang.Object obj) {
        androidx.emoji2.text.C0218.C0219 c0219M954;
        if (m951(obj) && (c0219M954 = m954(obj)) != null) {
            obj = c0219M954;
        }
        return super.getSpanFlags(obj);
    }

    @Override // android.text.SpannableStringBuilder, android.text.Spanned
    public int getSpanStart(java.lang.Object obj) {
        androidx.emoji2.text.C0218.C0219 c0219M954;
        if (m951(obj) && (c0219M954 = m954(obj)) != null) {
            obj = c0219M954;
        }
        return super.getSpanStart(obj);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.text.SpannableStringBuilder, android.text.Spanned
    @android.annotation.SuppressLint({"UnknownNullness"})
    public <T> T[] getSpans(int i, int i2, java.lang.Class<T> cls) {
        if (!m956(cls)) {
            return (T[]) super.getSpans(i, i2, cls);
        }
        androidx.emoji2.text.C0218.C0219[] c0219Arr = (androidx.emoji2.text.C0218.C0219[]) super.getSpans(i, i2, androidx.emoji2.text.C0218.C0219.class);
        T[] tArr = (T[]) ((java.lang.Object[]) java.lang.reflect.Array.newInstance((java.lang.Class<?>) cls, c0219Arr.length));
        for (int i3 = 0; i3 < c0219Arr.length; i3++) {
            tArr[i3] = c0219Arr[i3].f961;
        }
        return tArr;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Spanned
    public int nextSpanTransition(int i, int i2, java.lang.Class cls) {
        if (cls == null || m956(cls)) {
            cls = androidx.emoji2.text.C0218.C0219.class;
        }
        return super.nextSpanTransition(i, i2, cls);
    }

    @Override // android.text.SpannableStringBuilder, android.text.Spannable
    public void removeSpan(java.lang.Object obj) {
        androidx.emoji2.text.C0218.C0219 c0219M954;
        if (m951(obj)) {
            c0219M954 = m954(obj);
            if (c0219M954 != null) {
                obj = c0219M954;
            }
        } else {
            c0219M954 = null;
        }
        super.removeSpan(obj);
        if (c0219M954 != null) {
            this.f960.remove(c0219M954);
        }
    }

    @Override // android.text.SpannableStringBuilder, android.text.Spannable
    public void setSpan(java.lang.Object obj, int i, int i2, int i3) {
        if (m951(obj)) {
            androidx.emoji2.text.C0218.C0219 c0219 = new androidx.emoji2.text.C0218.C0219(obj);
            this.f960.add(c0219);
            obj = c0219;
        }
        super.setSpan(obj, i, i2, i3);
    }

    @Override // android.text.SpannableStringBuilder, java.lang.CharSequence
    @android.annotation.SuppressLint({"UnknownNullness"})
    public java.lang.CharSequence subSequence(int i, int i2) {
        return new androidx.emoji2.text.C0218(this.f959, this, i, i2);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean m951(java.lang.Object obj) {
        return obj != null && m956(obj.getClass());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m952() {
        for (int i = 0; i < this.f960.size(); i++) {
            this.f960.get(i).m960();
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m953() {
        for (int i = 0; i < this.f960.size(); i++) {
            this.f960.get(i).m961();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0218.C0219 m954(java.lang.Object obj) {
        for (int i = 0; i < this.f960.size(); i++) {
            androidx.emoji2.text.C0218.C0219 c0219 = this.f960.get(i);
            if (c0219.f961 == obj) {
                return c0219;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m955() {
        m953();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m956(java.lang.Class<?> cls) {
        return this.f959 == cls;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m957() {
        m952();
        m958();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m958() {
        for (int i = 0; i < this.f960.size(); i++) {
            this.f960.get(i).onTextChanged(this, 0, length(), length());
        }
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.text.SpannableStringBuilder delete(int i, int i2) {
        super.delete(i, i2);
        return this;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.text.SpannableStringBuilder insert(int i, java.lang.CharSequence charSequence) {
        super.insert(i, charSequence);
        return this;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.text.SpannableStringBuilder replace(int i, int i2, java.lang.CharSequence charSequence) {
        m953();
        super.replace(i, i2, charSequence);
        m952();
        return this;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.text.SpannableStringBuilder insert(int i, java.lang.CharSequence charSequence, int i2, int i3) {
        super.insert(i, charSequence, i2, i3);
        return this;
    }

    public C0218(java.lang.Class<?> cls, java.lang.CharSequence charSequence, int i, int i2) {
        super(charSequence, i, i2);
        this.f960 = new java.util.ArrayList();
        p132.C2588.m9308(cls, "watcherClass cannot be null");
        this.f959 = cls;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.text.SpannableStringBuilder replace(int i, int i2, java.lang.CharSequence charSequence, int i3, int i4) {
        m953();
        super.replace(i, i2, charSequence, i3, i4);
        m952();
        return this;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable, java.lang.Appendable
    public android.text.SpannableStringBuilder append(@android.annotation.SuppressLint({"UnknownNullness"}) java.lang.CharSequence charSequence) {
        super.append(charSequence);
        return this;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable, java.lang.Appendable
    public android.text.SpannableStringBuilder append(char c) {
        super.append(c);
        return this;
    }

    @Override // android.text.SpannableStringBuilder, android.text.Editable, java.lang.Appendable
    public android.text.SpannableStringBuilder append(@android.annotation.SuppressLint({"UnknownNullness"}) java.lang.CharSequence charSequence, int i, int i2) {
        super.append(charSequence, i, i2);
        return this;
    }

    @Override // android.text.SpannableStringBuilder
    @android.annotation.SuppressLint({"UnknownNullness"})
    public android.text.SpannableStringBuilder append(java.lang.CharSequence charSequence, java.lang.Object obj, int i) {
        super.append(charSequence, obj, i);
        return this;
    }
}
