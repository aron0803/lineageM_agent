package p051;

/* JADX INFO: renamed from: ᡋ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"BanParcelableUsage"})
public class C1311 implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<p051.C1311> CREATOR = new p051.C1311.C1314();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean f6264 = false;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.os.Handler f6265 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p051.InterfaceC1315 f6266;

    /* JADX INFO: renamed from: ᡋ.ᡋ$ᡋ, reason: contains not printable characters */
    public class BinderC1312 extends p051.InterfaceC1315.AbstractBinderC1316 {
        public BinderC1312() {
        }

        @Override // p051.InterfaceC1315
        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public void mo6043(int i, android.os.Bundle bundle) {
            p051.C1311 c1311 = p051.C1311.this;
            android.os.Handler handler = c1311.f6265;
            if (handler != null) {
                handler.post(c1311.new RunnableC1313(i, bundle));
            } else {
                c1311.mo0(i, bundle);
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ.ᡋ$ⰼ, reason: contains not printable characters */
    public class RunnableC1313 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f6268;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.os.Bundle f6269;

        public RunnableC1313(int i, android.os.Bundle bundle) {
            this.f6268 = i;
            this.f6269 = bundle;
        }

        @Override // java.lang.Runnable
        public void run() {
            p051.C1311.this.mo0(this.f6268, this.f6269);
        }
    }

    /* JADX INFO: renamed from: ᡋ.ᡋ$Ⲩ, reason: contains not printable characters */
    public class C1314 implements android.os.Parcelable.Creator<p051.C1311> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p051.C1311[] newArray(int i) {
            return new p051.C1311[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p051.C1311 createFromParcel(android.os.Parcel parcel) {
            return new p051.C1311(parcel);
        }
    }

    public C1311(android.os.Parcel parcel) {
        this.f6266 = p051.InterfaceC1315.AbstractBinderC1316.m6046(parcel.readStrongBinder());
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        synchronized (this) {
            try {
                if (this.f6266 == null) {
                    this.f6266 = new p051.C1311.BinderC1312();
                }
                parcel.writeStrongBinder(this.f6266.asBinder());
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ */
    public void mo0(int i, android.os.Bundle bundle) {
    }
}
