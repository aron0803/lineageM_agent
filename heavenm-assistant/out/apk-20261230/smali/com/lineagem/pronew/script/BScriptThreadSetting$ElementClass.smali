.class public Lcom/lineagem/pronew/script/BScriptThreadSetting$ElementClass;
.super Ljava/lang/Object;
.source "BScriptThreadSetting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/BScriptThreadSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ElementClass"
.end annotation


# instance fields
.field public Name:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Name"
    .end annotation
.end field

.field public Type:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Type"
    .end annotation
.end field

.field public Value:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Value"
    .end annotation
.end field

.field final synthetic this$0:Lcom/lineagem/pronew/script/BScriptThreadSetting;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/BScriptThreadSetting;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/lineagem/pronew/script/BScriptThreadSetting$ElementClass;->this$0:Lcom/lineagem/pronew/script/BScriptThreadSetting;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 29
    iput-object p1, p0, Lcom/lineagem/pronew/script/BScriptThreadSetting$ElementClass;->Name:Ljava/lang/String;

    .line 31
    iput-object p1, p0, Lcom/lineagem/pronew/script/BScriptThreadSetting$ElementClass;->Type:Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/lineagem/pronew/script/BScriptThreadSetting$ElementClass;->Value:Ljava/lang/String;

    return-void
.end method
