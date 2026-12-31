.class public Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GuildPlayerClass"
.end annotation


# instance fields
.field public ServerName:Ljava/lang/String;

.field public gildname:Ljava/lang/String;

.field public serverid:I

.field public szname:Ljava/lang/String;

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 214
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->ServerName:Ljava/lang/String;

    return-void
.end method
