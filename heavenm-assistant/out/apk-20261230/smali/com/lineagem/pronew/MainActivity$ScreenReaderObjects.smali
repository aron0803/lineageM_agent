.class public Lcom/lineagem/pronew/MainActivity$ScreenReaderObjects;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScreenReaderObjects"
.end annotation


# instance fields
.field public ScreenReader:Landroid/media/ImageReader;

.field final synthetic this$0:Lcom/lineagem/pronew/MainActivity;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/MainActivity;Landroid/media/ImageReader;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$ScreenReaderObjects;->this$0:Lcom/lineagem/pronew/MainActivity;

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p2, p0, Lcom/lineagem/pronew/MainActivity$ScreenReaderObjects;->ScreenReader:Landroid/media/ImageReader;

    return-void
.end method
