.class public final synthetic Landroidx/emoji2/text/䅓;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Landroidx/emoji2/text/ᥤ$䋟;

.field public final synthetic ᥤ:Ljava/util/concurrent/ThreadPoolExecutor;

.field public final synthetic 㟽:Landroidx/emoji2/text/EmojiCompatInitializer$㟽;


# direct methods
.method public synthetic constructor <init>(Landroidx/emoji2/text/EmojiCompatInitializer$㟽;Landroidx/emoji2/text/ᥤ$䋟;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/emoji2/text/䅓;->㟽:Landroidx/emoji2/text/EmojiCompatInitializer$㟽;

    iput-object p2, p0, Landroidx/emoji2/text/䅓;->ࠀ:Landroidx/emoji2/text/ᥤ$䋟;

    iput-object p3, p0, Landroidx/emoji2/text/䅓;->ᥤ:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/emoji2/text/䅓;->㟽:Landroidx/emoji2/text/EmojiCompatInitializer$㟽;

    iget-object v1, p0, Landroidx/emoji2/text/䅓;->ࠀ:Landroidx/emoji2/text/ᥤ$䋟;

    iget-object v2, p0, Landroidx/emoji2/text/䅓;->ᥤ:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {v0, v1, v2}, Landroidx/emoji2/text/EmojiCompatInitializer$㟽;->㟽(Landroidx/emoji2/text/EmojiCompatInitializer$㟽;Landroidx/emoji2/text/ᥤ$䋟;Ljava/util/concurrent/ThreadPoolExecutor;)V

    return-void
.end method
