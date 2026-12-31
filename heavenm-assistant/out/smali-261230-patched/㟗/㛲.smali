.class public L㟗/㛲;
.super L㟗/ᥤ;
.source "SourceFile"


# instance fields
.field private ᓤ:Z
    .annotation runtime Lප/ࠀ;
        value = "buffHP"
    .end annotation
.end field

.field private ᥤ:I
    .annotation runtime Lප/ࠀ;
        value = "deckID"
    .end annotation
.end field

.field private 㔜:I
    .annotation runtime Lප/ࠀ;
        value = "spotID"
    .end annotation
.end field

.field private 㪷:I
    .annotation runtime Lප/ࠀ;
        value = "teamID"
    .end annotation
.end field

.field private 䅓:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation runtime Lප/ࠀ;
        value = "buffCardIDs"
    .end annotation
.end field

.field private 䋟:Z
    .annotation runtime Lප/ࠀ;
        value = "buffRecover"
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>(IIIIZZ[I)V
    .registers 8

    .line 6
    invoke-direct {p0, p1}, L㟗/ᥤ;-><init>(I)V

    .line 7
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, L㟗/㛲;->䅓:Ljava/util/List;

    .line 8
    iput p2, p0, L㟗/㛲;->ᥤ:I

    .line 9
    iput p3, p0, L㟗/㛲;->㔜:I

    .line 10
    iput-boolean p5, p0, L㟗/㛲;->ᓤ:Z

    .line 11
    iput-boolean p6, p0, L㟗/㛲;->䋟:Z

    .line 12
    iput p4, p0, L㟗/㛲;->㪷:I

    .line 13
    invoke-virtual {p0, p7}, L㟗/㛲;->え([I)V

    return-void
.end method

.method public varargs constructor <init>(III[I)V
    .registers 5

    .line 1
    invoke-direct {p0, p1}, L㟗/ᥤ;-><init>(I)V

    .line 2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, L㟗/㛲;->䅓:Ljava/util/List;

    .line 3
    iput p2, p0, L㟗/㛲;->ᥤ:I

    .line 4
    iput p3, p0, L㟗/㛲;->㔜:I

    .line 5
    invoke-virtual {p0, p4}, L㟗/㛲;->え([I)V

    return-void
.end method


# virtual methods
.method public final え([I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㟗/㛲;->䅓:Ljava/util/List;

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
    iget-object v3, p0, L㟗/㛲;->䅓:Ljava/util/List;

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
