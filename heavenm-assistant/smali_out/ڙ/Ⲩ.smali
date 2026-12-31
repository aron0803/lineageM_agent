.class public final synthetic Lڙ/Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lڙ/ᡋ;

.field public final synthetic ⰼ:I


# direct methods
.method public synthetic constructor <init>(Lڙ/ᡋ;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lڙ/Ⲩ;->ᡋ:Lڙ/ᡋ;

    iput p2, p0, Lڙ/Ⲩ;->ⰼ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lڙ/Ⲩ;->ᡋ:Lڙ/ᡋ;

    iget v1, p0, Lڙ/Ⲩ;->ⰼ:I

    invoke-static {v0, v1}, Lڙ/ᡋ;->ᡋ(Lڙ/ᡋ;I)V

    return-void
.end method
