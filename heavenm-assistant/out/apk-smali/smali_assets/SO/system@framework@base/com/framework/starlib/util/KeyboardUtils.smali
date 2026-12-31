.class public Lcom/framework/starlib/util/KeyboardUtils;
.super Ljava/lang/Object;
.source "KeyboardUtils.java"


# static fields
.field private static mDefaultKeyboard:Ljava/lang/String; = ""

.field private static mInputKeyboard:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/framework/starlib/input/InputKeyboard;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultKeyboard()Ljava/lang/String;
    .locals 1

    .line 23
    sget-object v0, Lcom/framework/starlib/util/KeyboardUtils;->mDefaultKeyboard:Ljava/lang/String;

    return-object v0
.end method

.method public static resetInputKeyboard()V
    .locals 1

    const/4 v0, 0x0

    .line 35
    sput-object v0, Lcom/framework/starlib/util/KeyboardUtils;->mInputKeyboard:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static sendText(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/framework/starlib/input/InputKeyboard;->CLASS_NAME:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 40
    invoke-static {p0}, Lcom/framework/starlib/util/KeyboardUtils;->switchKeyboard(Ljava/lang/String;)V

    .line 41
    sget-object p0, Lcom/framework/starlib/util/KeyboardUtils;->mInputKeyboard:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    .line 42
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/framework/starlib/input/InputKeyboard;

    if-eqz p0, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/framework/starlib/input/InputKeyboard;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 46
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 51
    :cond_0
    invoke-static {}, Lcom/framework/starlib/util/KeyboardUtils;->getDefaultKeyboard()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/framework/starlib/util/KeyboardUtils;->switchKeyboard(Ljava/lang/String;)V

    return-void
.end method

.method public static setDefaultKeyboard(Ljava/lang/String;)V
    .locals 0

    .line 19
    sput-object p0, Lcom/framework/starlib/util/KeyboardUtils;->mDefaultKeyboard:Ljava/lang/String;

    return-void
.end method

.method public static setInputKeyboard(Lcom/framework/starlib/input/InputKeyboard;)V
    .locals 1

    .line 31
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/framework/starlib/util/KeyboardUtils;->mInputKeyboard:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static switchKeyboard(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ime set "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " true"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p0

    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    return-void
.end method
