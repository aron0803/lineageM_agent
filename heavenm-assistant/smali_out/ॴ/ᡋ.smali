.class public final synthetic Lॴ/ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Ljava/lang/String;

.field public final synthetic ⰼ:Ljava/lang/String;

.field public final synthetic 㷘:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lॴ/ᡋ;->ᡋ:Ljava/lang/String;

    iput-object p2, p0, Lॴ/ᡋ;->ⰼ:Ljava/lang/String;

    iput-object p3, p0, Lॴ/ᡋ;->㷘:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lॴ/ᡋ;->ᡋ:Ljava/lang/String;

    iget-object v1, p0, Lॴ/ᡋ;->ⰼ:Ljava/lang/String;

    iget-object v2, p0, Lॴ/ᡋ;->㷘:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lॴ/Խ;->㔋(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
