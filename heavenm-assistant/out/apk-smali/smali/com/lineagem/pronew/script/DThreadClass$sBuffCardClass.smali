.class public Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "sBuffCardClass"
.end annotation


# instance fields
.field public BuffCardDeckID:I

.field public GradeID:I

.field public ID:I

.field public Name:Ljava/lang/String;

.field public SpellClassID:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
