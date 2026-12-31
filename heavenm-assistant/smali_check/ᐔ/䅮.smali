.class public final synthetic Lᐔ/䅮;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic Ⲩ:Lᐔ/㿊;


# direct methods
.method public synthetic constructor <init>(Lᐔ/㿊;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᐔ/䅮;->Ⲩ:Lᐔ/㿊;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object v0, p0, Lᐔ/䅮;->Ⲩ:Lᐔ/㿊;

    invoke-static {v0}, Lᐔ/㿊;->ཝ(Lᐔ/㿊;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
