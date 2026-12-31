.class public final synthetic LⲴ/ⱍ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:LⲴ/Խ;


# direct methods
.method public synthetic constructor <init>(LⲴ/Խ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LⲴ/ⱍ;->ᡋ:LⲴ/Խ;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 1
    iget-object v0, p0, LⲴ/ⱍ;->ᡋ:LⲴ/Խ;

    invoke-static {v0}, LⲴ/Խ;->ܓ(LⲴ/Խ;)V

    return-void
.end method
