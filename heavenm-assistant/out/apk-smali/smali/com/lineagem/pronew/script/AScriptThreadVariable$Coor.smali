.class public Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;
.super Ljava/lang/Object;
.source "AScriptThreadVariable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/AScriptThreadVariable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Coor"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/script/AScriptThreadVariable;

.field public x:I

.field public y:I


# direct methods
.method private constructor <init>(Lcom/lineagem/pronew/script/AScriptThreadVariable;II)V
    .locals 0

    .line 1933
    iput-object p1, p0, Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;->this$0:Lcom/lineagem/pronew/script/AScriptThreadVariable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1931
    iput p1, p0, Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;->x:I

    .line 1932
    iput p1, p0, Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;->y:I

    .line 1934
    iput p2, p0, Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;->x:I

    .line 1935
    iput p3, p0, Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;->y:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/lineagem/pronew/script/AScriptThreadVariable;IILcom/lineagem/pronew/script/AScriptThreadVariable$1;)V
    .locals 0

    .line 1930
    invoke-direct {p0, p1, p2, p3}, Lcom/lineagem/pronew/script/AScriptThreadVariable$Coor;-><init>(Lcom/lineagem/pronew/script/AScriptThreadVariable;II)V

    return-void
.end method
