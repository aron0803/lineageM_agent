.class public final synthetic LṊ/㟽;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Ljava/lang/String;

.field public final synthetic ᥤ:Ljava/lang/String;

.field public final synthetic 㟽:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LṊ/㟽;->㟽:Ljava/lang/String;

    iput-object p2, p0, LṊ/㟽;->ࠀ:Ljava/lang/String;

    iput-object p3, p0, LṊ/㟽;->ᥤ:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, LṊ/㟽;->㟽:Ljava/lang/String;

    iget-object v1, p0, LṊ/㟽;->ࠀ:Ljava/lang/String;

    iget-object v2, p0, LṊ/㟽;->ᥤ:Ljava/lang/String;

    invoke-static {v0, v1, v2}, LṊ/䋟;->ম(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
