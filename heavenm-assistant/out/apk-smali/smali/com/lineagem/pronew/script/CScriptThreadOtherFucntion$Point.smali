.class public Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;
.super Ljava/lang/Object;
.source "CScriptThreadOtherFucntion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Point"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->this$0:Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 103
    iput p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->x:I

    .line 104
    iput p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->y:I

    return-void
.end method
