.class public final synthetic Lᛕ/㥃;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic え:Lᛕ/䋆;


# direct methods
.method public synthetic constructor <init>(Lᛕ/䋆;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᛕ/㥃;->え:Lᛕ/䋆;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object v0, p0, Lᛕ/㥃;->え:Lᛕ/䋆;

    invoke-static {v0}, Lᛕ/䋆;->㥎(Lᛕ/䋆;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
