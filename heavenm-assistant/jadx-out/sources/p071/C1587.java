package p071;

/* JADX INFO: renamed from: ₪.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1587 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p071.C1587.C1588 f8249;

    /* JADX INFO: renamed from: ₪.ⱍ$ᡋ, reason: contains not printable characters */
    public static class C1588 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo6749(boolean z) {
            throw null;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo6750(boolean z) {
            throw null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.text.InputFilter[] mo6751(android.text.InputFilter[] inputFilterArr) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: ₪.ⱍ$ⰼ, reason: contains not printable characters */
    public static class C1589 extends p071.C1587.C1588 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p071.C1587.C1590 f8250;

        public C1589(android.widget.TextView textView) {
            this.f8250 = new p071.C1587.C1590(textView);
        }

        @Override // p071.C1587.C1588
        /* JADX INFO: renamed from: ᡋ */
        public void mo6749(boolean z) {
            if (m6752()) {
                return;
            }
            this.f8250.mo6749(z);
        }

        @Override // p071.C1587.C1588
        /* JADX INFO: renamed from: ⰼ */
        public void mo6750(boolean z) {
            if (m6752()) {
                this.f8250.m6756(z);
            } else {
                this.f8250.mo6750(z);
            }
        }

        @Override // p071.C1587.C1588
        /* JADX INFO: renamed from: Ⲩ */
        public android.text.InputFilter[] mo6751(android.text.InputFilter[] inputFilterArr) {
            return m6752() ? inputFilterArr : this.f8250.mo6751(inputFilterArr);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean m6752() {
            return !androidx.emoji2.text.C0204.m909();
        }
    }

    /* JADX INFO: renamed from: ₪.ⱍ$Ⲩ, reason: contains not printable characters */
    public static class C1590 extends p071.C1587.C1588 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p071.C1596 f8251;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f8252 = true;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.widget.TextView f8253;

        public C1590(android.widget.TextView textView) {
            this.f8253 = textView;
            this.f8251 = new p071.C1596(textView);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final android.text.method.TransformationMethod m6753(android.text.method.TransformationMethod transformationMethod) {
            return transformationMethod instanceof p071.C1583 ? ((p071.C1583) transformationMethod).m6742() : transformationMethod;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final void m6754() {
            this.f8253.setFilters(mo6751(this.f8253.getFilters()));
        }

        @Override // p071.C1587.C1588
        /* JADX INFO: renamed from: ᡋ */
        public void mo6749(boolean z) {
            if (z) {
                m6760();
            }
        }

        @Override // p071.C1587.C1588
        /* JADX INFO: renamed from: ⰼ */
        public void mo6750(boolean z) {
            this.f8252 = z;
            m6760();
            m6754();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final android.text.InputFilter[] m6755(android.text.InputFilter[] inputFilterArr) {
            android.util.SparseArray<android.text.InputFilter> sparseArrayM6761 = m6761(inputFilterArr);
            if (sparseArrayM6761.size() == 0) {
                return inputFilterArr;
            }
            int length = inputFilterArr.length;
            android.text.InputFilter[] inputFilterArr2 = new android.text.InputFilter[inputFilterArr.length - sparseArrayM6761.size()];
            int i = 0;
            for (int i2 = 0; i2 < length; i2++) {
                if (sparseArrayM6761.indexOfKey(i2) < 0) {
                    inputFilterArr2[i] = inputFilterArr[i2];
                    i++;
                }
            }
            return inputFilterArr2;
        }

        @Override // p071.C1587.C1588
        /* JADX INFO: renamed from: Ⲩ */
        public android.text.InputFilter[] mo6751(android.text.InputFilter[] inputFilterArr) {
            return !this.f8252 ? m6755(inputFilterArr) : m6758(inputFilterArr);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m6756(boolean z) {
            this.f8252 = z;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final android.text.method.TransformationMethod m6757(android.text.method.TransformationMethod transformationMethod) {
            return ((transformationMethod instanceof p071.C1583) || (transformationMethod instanceof android.text.method.PasswordTransformationMethod)) ? transformationMethod : new p071.C1583(transformationMethod);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final android.text.InputFilter[] m6758(android.text.InputFilter[] inputFilterArr) {
            int length = inputFilterArr.length;
            for (android.text.InputFilter inputFilter : inputFilterArr) {
                if (inputFilter == this.f8251) {
                    return inputFilterArr;
                }
            }
            android.text.InputFilter[] inputFilterArr2 = new android.text.InputFilter[inputFilterArr.length + 1];
            java.lang.System.arraycopy(inputFilterArr, 0, inputFilterArr2, 0, length);
            inputFilterArr2[length] = this.f8251;
            return inputFilterArr2;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public android.text.method.TransformationMethod m6759(android.text.method.TransformationMethod transformationMethod) {
            return this.f8252 ? m6757(transformationMethod) : m6753(transformationMethod);
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void m6760() {
            this.f8253.setTransformationMethod(m6759(this.f8253.getTransformationMethod()));
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.util.SparseArray<android.text.InputFilter> m6761(android.text.InputFilter[] inputFilterArr) {
            android.util.SparseArray<android.text.InputFilter> sparseArray = new android.util.SparseArray<>(1);
            for (int i = 0; i < inputFilterArr.length; i++) {
                android.text.InputFilter inputFilter = inputFilterArr[i];
                if (inputFilter instanceof p071.C1596) {
                    sparseArray.put(i, inputFilter);
                }
            }
            return sparseArray;
        }
    }

    public C1587(android.widget.TextView textView, boolean z) {
        p132.C2588.m9308(textView, "textView cannot be null");
        if (z) {
            this.f8249 = new p071.C1587.C1590(textView);
        } else {
            this.f8249 = new p071.C1587.C1589(textView);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m6746(boolean z) {
        this.f8249.mo6749(z);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m6747(boolean z) {
        this.f8249.mo6750(z);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.text.InputFilter[] m6748(android.text.InputFilter[] inputFilterArr) {
        return this.f8249.mo6751(inputFilterArr);
    }
}
