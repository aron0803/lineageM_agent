.class public Lൺ/ү;
.super Lൺ/䀂;
.source "SourceFile"


# instance fields
.field private ҝ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "spotID"
    .end annotation
.end field

.field private ढ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "buffRecover"
    .end annotation
.end field

.field private ᙝ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "buffHP"
    .end annotation
.end field

.field private Ȿ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "teamID"
    .end annotation
.end field

.field private 䀂:I
    .annotation runtime Lㄉ/ⵢ;
        value = "deckID"
    .end annotation
.end field

.field private 䊑:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation runtime Lㄉ/ⵢ;
        value = "buffCardIDs"
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>(IIIIZZ[I)V
    .registers 8

    .line 6
    invoke-direct {p0, p1}, Lൺ/䀂;-><init>(I)V

    .line 7
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lൺ/ү;->䊑:Ljava/util/List;

    .line 8
    iput p2, p0, Lൺ/ү;->䀂:I

    .line 9
    iput p3, p0, Lൺ/ү;->ҝ:I

    .line 10
    iput-boolean p5, p0, Lൺ/ү;->ᙝ:Z

    .line 11
    iput-boolean p6, p0, Lൺ/ү;->ढ:Z

    .line 12
    iput p4, p0, Lൺ/ү;->Ȿ:I

    .line 13
    invoke-virtual {p0, p7}, Lൺ/ү;->ᝠ([I)V

    return-void
.end method

.method public varargs constructor <init>(III[I)V
    .registers 5

    .line 1
    invoke-direct {p0, p1}, Lൺ/䀂;-><init>(I)V

    .line 2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lൺ/ү;->䊑:Ljava/util/List;

    .line 3
    iput p2, p0, Lൺ/ү;->䀂:I

    .line 4
    iput p3, p0, Lൺ/ү;->ҝ:I

    .line 5
    invoke-virtual {p0, p4}, Lൺ/ү;->ᝠ([I)V

    return-void
.end method


# virtual methods
.method public final ᝠ([I)V
    .registers 6

    .line 1
    iget-object v0, p0, Lൺ/ү;->䊑:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 4
    .line 5
    .line 6
    array-length v0, p1

    .line 7
    const/4 v1, 0x0

    .line 8
    :goto_7
    if-ge v1, v0, :cond_17

    .line 9
    .line 10
    aget v2, p1, v1

    .line 11
    .line 12
    iget-object v3, p0, Lൺ/ү;->䊑:Ljava/util/List;

    .line 13
    .line 14
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    add-int/lit8 v1, v1, 0x1

    .line 22
    .line 23
    goto :goto_7

    .line 24
    :cond_17
    return-void
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
