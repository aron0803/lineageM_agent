.class public Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UIMapWorldDataClass"
.end annotation


# instance fields
.field public ID:I

.field public LandID:I

.field public Name:Ljava/lang/String;

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 345
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 348
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->Name:Ljava/lang/String;

    return-void
.end method
