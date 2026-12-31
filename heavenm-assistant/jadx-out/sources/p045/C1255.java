package p045;

/* JADX INFO: renamed from: ᚑ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"PrivateConstructorForUtilityClass"})
public final class C1255 {

    /* JADX INFO: renamed from: ᚑ.㷘$ᡋ, reason: contains not printable characters */
    public class C1256 extends android.view.inputmethod.InputConnectionWrapper {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p045.C1255.InterfaceC1259 f6071;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1256(android.view.inputmethod.InputConnection inputConnection, boolean z, p045.C1255.InterfaceC1259 interfaceC1259) {
            super(inputConnection, z);
            this.f6071 = interfaceC1259;
        }

        @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
        public boolean performPrivateCommand(java.lang.String str, android.os.Bundle bundle) {
            if (p045.C1255.m5841(str, bundle, this.f6071)) {
                return true;
            }
            return super.performPrivateCommand(str, bundle);
        }
    }

    /* JADX INFO: renamed from: ᚑ.㷘$ⰼ, reason: contains not printable characters */
    public class C1257 implements p045.C1255.InterfaceC1259 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f6072;

        public C1257(android.view.View view) {
            this.f6072 = view;
        }

        @Override // p045.C1255.InterfaceC1259
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean mo5842(p045.C1250 c1250, int i, android.os.Bundle bundle) {
            if (android.os.Build.VERSION.SDK_INT >= 25 && (i & 1) != 0) {
                try {
                    c1250.m5830();
                    android.view.inputmethod.InputContentInfo inputContentInfoM5843 = p045.C1260.m5843(c1250.m5831());
                    bundle = bundle == null ? new android.os.Bundle() : new android.os.Bundle(bundle);
                    bundle.putParcelable("androidx.core.view.extra.INPUT_CONTENT_INFO", inputContentInfoM5843);
                } catch (java.lang.Exception unused) {
                    return false;
                }
            }
            return p116.C2415.m8667(this.f6072, new p116.C2449.C2453(new android.content.ClipData(c1250.m5827(), new android.content.ClipData.Item(c1250.m5829())), 2).m8914(c1250.m5828()).m8911(bundle).m8913()) == null;
        }
    }

    /* JADX INFO: renamed from: ᚑ.㷘$Ⲩ, reason: contains not printable characters */
    public class C1258 extends android.view.inputmethod.InputConnectionWrapper {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p045.C1255.InterfaceC1259 f6073;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1258(android.view.inputmethod.InputConnection inputConnection, boolean z, p045.C1255.InterfaceC1259 interfaceC1259) {
            super(inputConnection, z);
            this.f6073 = interfaceC1259;
        }

        @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
        public boolean commitContent(android.view.inputmethod.InputContentInfo inputContentInfo, int i, android.os.Bundle bundle) {
            if (this.f6073.mo5842(p045.C1250.m5826(inputContentInfo), i, bundle)) {
                return true;
            }
            return super.commitContent(inputContentInfo, i, bundle);
        }
    }

    /* JADX INFO: renamed from: ᚑ.㷘$㷘, reason: contains not printable characters */
    public interface InterfaceC1259 {
        /* JADX INFO: renamed from: Ⲩ */
        boolean mo5842(p045.C1250 c1250, int i, android.os.Bundle bundle);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.view.inputmethod.InputConnection m5838(android.view.View view, android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
        return m5839(inputConnection, editorInfo, m5840(view));
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.view.inputmethod.InputConnection m5839(android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo, p045.C1255.InterfaceC1259 interfaceC1259) {
        p132.C2590.m9313(inputConnection, "inputConnection must be non-null");
        p132.C2590.m9313(editorInfo, "editorInfo must be non-null");
        p132.C2590.m9313(interfaceC1259, "onCommitContentListener must be non-null");
        if (android.os.Build.VERSION.SDK_INT >= 25) {
            return new p045.C1255.C1258(inputConnection, false, interfaceC1259);
        }
        return p045.C1248.m5821(editorInfo).length == 0 ? inputConnection : new p045.C1255.C1256(inputConnection, false, interfaceC1259);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p045.C1255.InterfaceC1259 m5840(android.view.View view) {
        p132.C2588.m9306(view);
        return new p045.C1255.C1257(view);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m5841(java.lang.String str, android.os.Bundle bundle, p045.C1255.InterfaceC1259 interfaceC1259) throws java.lang.Throwable {
        boolean z;
        android.os.ResultReceiver resultReceiver;
        ?? Mo5842 = 0;
        Mo5842 = 0;
        if (bundle == null) {
            return false;
        }
        if (android.text.TextUtils.equals("androidx.core.view.inputmethod.InputConnectionCompat.COMMIT_CONTENT", str)) {
            z = false;
        } else {
            if (!android.text.TextUtils.equals("android.support.v13.view.inputmethod.InputConnectionCompat.COMMIT_CONTENT", str)) {
                return false;
            }
            z = true;
        }
        try {
            android.os.ResultReceiver resultReceiver2 = (android.os.ResultReceiver) bundle.getParcelable(z ? "android.support.v13.view.inputmethod.InputConnectionCompat.CONTENT_RESULT_RECEIVER" : "androidx.core.view.inputmethod.InputConnectionCompat.CONTENT_RESULT_RECEIVER");
            try {
                android.net.Uri uri = (android.net.Uri) bundle.getParcelable(z ? "android.support.v13.view.inputmethod.InputConnectionCompat.CONTENT_URI" : "androidx.core.view.inputmethod.InputConnectionCompat.CONTENT_URI");
                android.content.ClipDescription clipDescription = (android.content.ClipDescription) bundle.getParcelable(z ? "android.support.v13.view.inputmethod.InputConnectionCompat.CONTENT_DESCRIPTION" : "androidx.core.view.inputmethod.InputConnectionCompat.CONTENT_DESCRIPTION");
                android.net.Uri uri2 = (android.net.Uri) bundle.getParcelable(z ? "android.support.v13.view.inputmethod.InputConnectionCompat.CONTENT_LINK_URI" : "androidx.core.view.inputmethod.InputConnectionCompat.CONTENT_LINK_URI");
                int i = bundle.getInt(z ? "android.support.v13.view.inputmethod.InputConnectionCompat.CONTENT_FLAGS" : "androidx.core.view.inputmethod.InputConnectionCompat.CONTENT_FLAGS");
                android.os.Bundle bundle2 = (android.os.Bundle) bundle.getParcelable(z ? "android.support.v13.view.inputmethod.InputConnectionCompat.CONTENT_OPTS" : "androidx.core.view.inputmethod.InputConnectionCompat.CONTENT_OPTS");
                if (uri != null && clipDescription != null) {
                    Mo5842 = interfaceC1259.mo5842(new p045.C1250(uri, clipDescription, uri2), i, bundle2);
                }
                if (resultReceiver2 != 0) {
                    resultReceiver2.send(Mo5842, null);
                }
                return Mo5842;
            } catch (java.lang.Throwable th) {
                th = th;
                resultReceiver = resultReceiver2;
                if (resultReceiver != null) {
                    resultReceiver.send(0, null);
                }
                throw th;
            }
        } catch (java.lang.Throwable th2) {
            th = th2;
            resultReceiver = null;
        }
    }
}
