package androidx.activity.result;

/* JADX INFO: renamed from: androidx.activity.result.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0044 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.Random f112 = new java.util.Random();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Map<java.lang.Integer, java.lang.String> f109 = new java.util.HashMap();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, java.lang.Integer> f110 = new java.util.HashMap();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, androidx.activity.result.AbstractC0044.C0046> f114 = new java.util.HashMap();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f115 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final transient java.util.Map<java.lang.String, androidx.activity.result.AbstractC0044.C0045<?>> f111 = new java.util.HashMap();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, java.lang.Object> f113 = new java.util.HashMap();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.os.Bundle f108 = new android.os.Bundle();

    /* JADX INFO: renamed from: androidx.activity.result.㷘$ᡋ, reason: contains not printable characters */
    public static class C0045<O> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p123.AbstractC2536<?, O> f116;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.activity.result.InterfaceC0040<O> f117;

        public C0045(androidx.activity.result.InterfaceC0040<O> interfaceC0040, p123.AbstractC2536<?, O> abstractC2536) {
            this.f117 = interfaceC0040;
            this.f116 = abstractC2536;
        }
    }

    /* JADX INFO: renamed from: androidx.activity.result.㷘$ⰼ, reason: contains not printable characters */
    public static class C0046 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.ArrayList<androidx.lifecycle.InterfaceC0343> f118;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.lifecycle.AbstractC0360 f119;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m149() {
            java.util.ArrayList<androidx.lifecycle.InterfaceC0343> arrayList = this.f118;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                androidx.lifecycle.InterfaceC0343 interfaceC0343 = arrayList.get(i);
                i++;
                this.f119.mo1553(interfaceC0343);
            }
            this.f118.clear();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [I] */
    /* JADX INFO: renamed from: androidx.activity.result.㷘$Ⲩ, reason: contains not printable characters */
    public class C0047<I> extends androidx.activity.result.AbstractC0041<I> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f120;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ p123.AbstractC2536 f121;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f122;

        public C0047(java.lang.String str, int i, p123.AbstractC2536 abstractC2536) {
            this.f122 = str;
            this.f120 = i;
            this.f121 = abstractC2536;
        }

        @Override // androidx.activity.result.AbstractC0041
        /* JADX INFO: renamed from: Ⲩ */
        public void mo134() {
            androidx.activity.result.AbstractC0044.this.m141(this.f122);
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int m140(java.lang.String str) {
        java.lang.Integer num = this.f110.get(str);
        if (num != null) {
            return num.intValue();
        }
        int iM147 = m147();
        m145(iM147, str);
        return iM147;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m141(java.lang.String str) {
        java.lang.Integer numRemove;
        if (!this.f115.contains(str) && (numRemove = this.f110.remove(str)) != null) {
            this.f109.remove(numRemove);
        }
        this.f111.remove(str);
        if (this.f113.containsKey(str)) {
            java.util.Objects.toString(this.f113.get(str));
            this.f113.remove(str);
        }
        if (this.f108.containsKey(str)) {
            java.util.Objects.toString(this.f108.getParcelable(str));
            this.f108.remove(str);
        }
        androidx.activity.result.AbstractC0044.C0046 c0046 = this.f114.get(str);
        if (c0046 != null) {
            c0046.m149();
            this.f114.remove(str);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean m142(int i, int i2, android.content.Intent intent) {
        java.lang.String str = this.f109.get(java.lang.Integer.valueOf(i));
        if (str == null) {
            return false;
        }
        this.f115.remove(str);
        m143(str, i2, intent, this.f111.get(str));
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final <O> void m143(java.lang.String str, int i, android.content.Intent intent, androidx.activity.result.AbstractC0044.C0045<O> c0045) {
        androidx.activity.result.InterfaceC0040<O> interfaceC0040;
        if (c0045 != null && (interfaceC0040 = c0045.f117) != null) {
            interfaceC0040.mo133(c0045.f116.mo1307(i, intent));
        } else {
            this.f113.remove(str);
            this.f108.putParcelable(str, new androidx.activity.result.C0042(i, intent));
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m144(android.os.Bundle bundle) {
        bundle.putIntegerArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_RCS", new java.util.ArrayList<>(this.f110.values()));
        bundle.putStringArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS", new java.util.ArrayList<>(this.f110.keySet()));
        bundle.putStringArrayList("KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS", new java.util.ArrayList<>(this.f115));
        bundle.putBundle("KEY_COMPONENT_ACTIVITY_PENDING_RESULT", (android.os.Bundle) this.f108.clone());
        bundle.putSerializable("KEY_COMPONENT_ACTIVITY_RANDOM_OBJECT", this.f112);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m145(int i, java.lang.String str) {
        this.f109.put(java.lang.Integer.valueOf(i), str);
        this.f110.put(str, java.lang.Integer.valueOf(i));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final <I, O> androidx.activity.result.AbstractC0041<I> m146(java.lang.String str, p123.AbstractC2536<I, O> abstractC2536, androidx.activity.result.InterfaceC0040<O> interfaceC0040) {
        int iM140 = m140(str);
        this.f111.put(str, new androidx.activity.result.AbstractC0044.C0045<>(interfaceC0040, abstractC2536));
        if (this.f113.containsKey(str)) {
            java.lang.Object obj = this.f113.get(str);
            this.f113.remove(str);
            interfaceC0040.mo133(obj);
        }
        androidx.activity.result.C0042 c0042 = (androidx.activity.result.C0042) this.f108.getParcelable(str);
        if (c0042 != null) {
            this.f108.remove(str);
            interfaceC0040.mo133(abstractC2536.mo1307(c0042.m136(), c0042.m137()));
        }
        return new androidx.activity.result.AbstractC0044.C0047(str, iM140, abstractC2536);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int m147() {
        int iNextInt = this.f112.nextInt(2147418112);
        while (true) {
            int i = iNextInt + 65536;
            if (!this.f109.containsKey(java.lang.Integer.valueOf(i))) {
                return i;
            }
            iNextInt = this.f112.nextInt(2147418112);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m148(android.os.Bundle bundle) {
        if (bundle == null) {
            return;
        }
        java.util.ArrayList<java.lang.Integer> integerArrayList = bundle.getIntegerArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_RCS");
        java.util.ArrayList<java.lang.String> stringArrayList = bundle.getStringArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS");
        if (stringArrayList == null || integerArrayList == null) {
            return;
        }
        this.f115 = bundle.getStringArrayList("KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS");
        this.f112 = (java.util.Random) bundle.getSerializable("KEY_COMPONENT_ACTIVITY_RANDOM_OBJECT");
        this.f108.putAll(bundle.getBundle("KEY_COMPONENT_ACTIVITY_PENDING_RESULT"));
        for (int i = 0; i < stringArrayList.size(); i++) {
            java.lang.String str = stringArrayList.get(i);
            if (this.f110.containsKey(str)) {
                java.lang.Integer numRemove = this.f110.remove(str);
                if (!this.f108.containsKey(str)) {
                    this.f109.remove(numRemove);
                }
            }
            m145(integerArrayList.get(i).intValue(), stringArrayList.get(i));
        }
    }
}
