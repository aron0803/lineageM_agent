.class public final synthetic Lᐔ/ⰼ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lᐔ/㷘;

.field public final synthetic ⰼ:Lᐔ/ᜩ;


# direct methods
.method public synthetic constructor <init>(Lᐔ/㷘;Lᐔ/ᜩ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᐔ/ⰼ;->ᡋ:Lᐔ/㷘;

    iput-object p2, p0, Lᐔ/ⰼ;->ⰼ:Lᐔ/ᜩ;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lᐔ/ⰼ;->ᡋ:Lᐔ/㷘;

    iget-object v1, p0, Lᐔ/ⰼ;->ⰼ:Lᐔ/ᜩ;

    invoke-static {v0, v1}, Lᐔ/㷘;->㷘(Lᐔ/㷘;Lᐔ/ᜩ;)V

    return-void
.end method
