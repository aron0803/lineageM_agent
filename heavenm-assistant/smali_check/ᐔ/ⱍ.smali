.class public final synthetic Lᐔ/ⱍ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lᐔ/㫗;


# direct methods
.method public synthetic constructor <init>(Lᐔ/㫗;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᐔ/ⱍ;->ᡋ:Lᐔ/㫗;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 1
    iget-object v0, p0, Lᐔ/ⱍ;->ᡋ:Lᐔ/㫗;

    invoke-static {v0}, Lᐔ/㫗;->ᜩ(Lᐔ/㫗;)V

    return-void
.end method
