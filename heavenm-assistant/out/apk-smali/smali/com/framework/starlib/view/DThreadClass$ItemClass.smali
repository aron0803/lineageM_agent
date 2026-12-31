.class public Lcom/framework/starlib/view/DThreadClass$ItemClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ItemClass"
.end annotation


# instance fields
.field public BLv:I

.field public Bag:I

.field public CTrade:I

.field public Count:I

.field public EType:I

.field public Grade:I

.field public ItemID:J

.field public NameHex:Ljava/lang/String;

.field public NameID:Ljava/lang/String;

.field public Pos:I

.field public Type:I

.field public Weight:D

.field public id:I

.field public isEquiped:I

.field public isLock:I

.field final synthetic this$0:Lcom/framework/starlib/view/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/framework/starlib/view/DThreadClass;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/framework/starlib/view/DThreadClass$ItemClass;->this$0:Lcom/framework/starlib/view/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
