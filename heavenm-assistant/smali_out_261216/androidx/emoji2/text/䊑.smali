.class public final synthetic Landroidx/emoji2/text/䊑;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Landroidx/emoji2/text/EmojiCompatInitializer$ܟ;

.field public final synthetic ⵢ:Landroidx/emoji2/text/䀂$ढ;

.field public final synthetic 䀂:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public synthetic constructor <init>(Landroidx/emoji2/text/EmojiCompatInitializer$ܟ;Landroidx/emoji2/text/䀂$ढ;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/emoji2/text/䊑;->ܟ:Landroidx/emoji2/text/EmojiCompatInitializer$ܟ;

    iput-object p2, p0, Landroidx/emoji2/text/䊑;->ⵢ:Landroidx/emoji2/text/䀂$ढ;

    iput-object p3, p0, Landroidx/emoji2/text/䊑;->䀂:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/emoji2/text/䊑;->ܟ:Landroidx/emoji2/text/EmojiCompatInitializer$ܟ;

    iget-object v1, p0, Landroidx/emoji2/text/䊑;->ⵢ:Landroidx/emoji2/text/䀂$ढ;

    iget-object v2, p0, Landroidx/emoji2/text/䊑;->䀂:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {v0, v1, v2}, Landroidx/emoji2/text/EmojiCompatInitializer$ܟ;->ܟ(Landroidx/emoji2/text/EmojiCompatInitializer$ܟ;Landroidx/emoji2/text/䀂$ढ;Ljava/util/concurrent/ThreadPoolExecutor;)V

    return-void
.end method
