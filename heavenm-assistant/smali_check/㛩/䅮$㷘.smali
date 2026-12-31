.class public L㛩/䅮$㷘;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㛩/䅮;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u3dd8"
.end annotation


# instance fields
.field public ᡋ:I

.field public ⰼ:I

.field public Ⲩ:I

.field public 㷘:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, L㛩/䅮$㷘;->Ⲩ:I

    .line 3
    iput p2, p0, L㛩/䅮$㷘;->ᡋ:I

    .line 4
    iput p3, p0, L㛩/䅮$㷘;->ⰼ:I

    .line 5
    iput p4, p0, L㛩/䅮$㷘;->㷘:I

    return-void
.end method

.method public constructor <init>(L㛩/䅮$㷘;)V
    .registers 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iget v0, p1, L㛩/䅮$㷘;->Ⲩ:I

    iput v0, p0, L㛩/䅮$㷘;->Ⲩ:I

    .line 8
    iget v0, p1, L㛩/䅮$㷘;->ᡋ:I

    iput v0, p0, L㛩/䅮$㷘;->ᡋ:I

    .line 9
    iget v0, p1, L㛩/䅮$㷘;->ⰼ:I

    iput v0, p0, L㛩/䅮$㷘;->ⰼ:I

    .line 10
    iget p1, p1, L㛩/䅮$㷘;->㷘:I

    iput p1, p0, L㛩/䅮$㷘;->㷘:I

    return-void
.end method
