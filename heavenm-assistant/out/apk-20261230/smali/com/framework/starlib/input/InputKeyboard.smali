.class public Lcom/framework/starlib/input/InputKeyboard;
.super Landroid/inputmethodservice/InputMethodService;
.source "InputKeyboard.java"


# static fields
.field public static final CLASS_NAME:Ljava/lang/String;


# instance fields
.field private mKeyboardView:Landroid/inputmethodservice/KeyboardView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const-class v0, Lcom/framework/starlib/input/InputKeyboard;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/framework/starlib/input/InputKeyboard;->CLASS_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/inputmethodservice/InputMethodService;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 17
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onCreate()V

    .line 18
    invoke-static {p0}, Lcom/framework/starlib/util/KeyboardUtils;->setInputKeyboard(Lcom/framework/starlib/input/InputKeyboard;)V

    return-void
.end method

.method public onCreateInputView()Landroid/view/View;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/framework/starlib/input/InputKeyboard;->mKeyboardView:Landroid/inputmethodservice/KeyboardView;

    return-object v0
.end method

.method public onDestroy()V
    .locals 0

    .line 26
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onDestroy()V

    .line 27
    invoke-static {}, Lcom/framework/starlib/util/KeyboardUtils;->resetInputKeyboard()V

    return-void
.end method
