.class public L₼/Ȿ;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ҝ:Ljava/lang/CharSequence;

.field public ү:Z

.field public ي:I

.field public ڃ:I

.field public ڴ:Z

.field public ܟ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u20bc/\u165d;",
            ">;"
        }
    .end annotation
.end field

.field public ܥ:Z

.field public ݭ:I

.field public ढ:Landroid/app/PendingIntent;

.field public ॷ:Ljava/lang/CharSequence;

.field public ඩ:Ljava/lang/String;

.field public သ:Landroid/widget/RemoteViews;

.field public ძ:Z

.field public ᇥ:Z

.field public ቸ:Ljava/lang/String;

.field public ᙝ:Landroid/app/PendingIntent;

.field public ᝠ:Landroid/content/Context;

.field public ᢟ:Ljava/lang/CharSequence;

.field public ᤑ:Landroid/app/Notification;

.field public ᬈ:[Ljava/lang/CharSequence;

.field public ᮄ:Ljava/lang/String;

.field public ᱞ:I

.field public ᱭ:I

.field public ᵋ:Ljava/lang/String;

.field public Ṡ:Landroid/widget/RemoteViews;

.field public ₼:Z

.field public Ⱉ:I

.field public Ȿ:Landroid/widget/RemoteViews;

.field public ⵁ:Landroid/graphics/Bitmap;

.field public ⵢ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u20bc/\u1e60;",
            ">;"
        }
    .end annotation
.end field

.field public ㄾ:Landroid/widget/RemoteViews;

.field public ㅌ:I

.field public 㚎:Landroid/os/Bundle;

.field public 㜔:I

.field public 㣕:Z

.field public 㣛:Z

.field public 㤇:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public 㧀:J

.field public 㧔:Landroid/graphics/drawable/Icon;

.field public 㰚:Ljava/lang/CharSequence;

.field public 㱳:Landroid/app/Notification;

.field public 㳰:I

.field public 㺋:Ljava/lang/String;

.field public 䀂:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u20bc/\u165d;",
            ">;"
        }
    .end annotation
.end field

.field public 䈕:Z

.field public 䊑:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, L₼/Ȿ;->ܟ:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, L₼/Ȿ;->ⵢ:Ljava/util/ArrayList;

    .line 17
    .line 18
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, L₼/Ȿ;->䀂:Ljava/util/ArrayList;

    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, L₼/Ȿ;->ү:Z

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    iput-boolean v1, p0, L₼/Ȿ;->ძ:Z

    .line 30
    .line 31
    iput v1, p0, L₼/Ȿ;->ᱞ:I

    .line 32
    .line 33
    iput v1, p0, L₼/Ȿ;->ᱭ:I

    .line 34
    .line 35
    iput v1, p0, L₼/Ȿ;->ݭ:I

    .line 36
    .line 37
    iput v1, p0, L₼/Ȿ;->㜔:I

    .line 38
    .line 39
    iput v1, p0, L₼/Ȿ;->Ⱉ:I

    .line 40
    .line 41
    new-instance v2, Landroid/app/Notification;

    .line 42
    .line 43
    invoke-direct {v2}, Landroid/app/Notification;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v2, p0, L₼/Ȿ;->㱳:Landroid/app/Notification;

    .line 47
    .line 48
    iput-object p1, p0, L₼/Ȿ;->ᝠ:Landroid/content/Context;

    .line 49
    .line 50
    iput-object p2, p0, L₼/Ȿ;->㺋:Ljava/lang/String;

    .line 51
    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 53
    .line 54
    .line 55
    move-result-wide p1

    .line 56
    iput-wide p1, v2, Landroid/app/Notification;->when:J

    .line 57
    .line 58
    iget-object p1, p0, L₼/Ȿ;->㱳:Landroid/app/Notification;

    .line 59
    .line 60
    const/4 p2, -0x1

    .line 61
    iput p2, p1, Landroid/app/Notification;->audioStreamType:I

    .line 62
    .line 63
    iput v1, p0, L₼/Ȿ;->ㅌ:I

    .line 64
    .line 65
    new-instance p1, Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p1, p0, L₼/Ȿ;->㤇:Ljava/util/ArrayList;

    .line 71
    .line 72
    iput-boolean v0, p0, L₼/Ȿ;->ڴ:Z

    .line 73
    .line 74
    return-void
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public static ⵢ(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 3

    .line 1
    if-nez p0, :cond_3

    .line 2
    .line 3
    return-object p0

    .line 4
    :cond_3
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/16 v1, 0x1400

    .line 9
    .line 10
    if-le v0, v1, :cond_10

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    invoke-interface {p0, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    :cond_10
    return-object p0
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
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


# virtual methods
.method public ҝ(I)L₼/Ȿ;
    .registers 3

    .line 1
    iget-object v0, p0, L₼/Ȿ;->㱳:Landroid/app/Notification;

    .line 2
    .line 3
    iput p1, v0, Landroid/app/Notification;->icon:I

    .line 4
    .line 5
    return-object p0
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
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

.method public ܟ()Landroid/os/Bundle;
    .registers 2

    .line 1
    iget-object v0, p0, L₼/Ȿ;->㚎:Landroid/os/Bundle;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Landroid/os/Bundle;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, L₼/Ȿ;->㚎:Landroid/os/Bundle;

    .line 11
    .line 12
    :cond_b
    iget-object v0, p0, L₼/Ȿ;->㚎:Landroid/os/Bundle;

    .line 13
    .line 14
    return-object v0
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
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
.end method

.method public ᝠ()Landroid/app/Notification;
    .registers 2

    .line 1
    new-instance v0, L₼/ᮄ;

    .line 2
    .line 3
    invoke-direct {v0, p0}, L₼/ᮄ;-><init>(L₼/Ȿ;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, L₼/ᮄ;->ܟ()Landroid/app/Notification;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    return-object v0
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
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
.end method

.method public 䀂(Ljava/lang/CharSequence;)L₼/Ȿ;
    .registers 2

    .line 1
    invoke-static {p1}, L₼/Ȿ;->ⵢ(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, L₼/Ȿ;->ҝ:Ljava/lang/CharSequence;

    .line 6
    .line 7
    return-object p0
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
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

.method public 䊑(Ljava/lang/CharSequence;)L₼/Ȿ;
    .registers 2

    .line 1
    invoke-static {p1}, L₼/Ȿ;->ⵢ(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, L₼/Ȿ;->䊑:Ljava/lang/CharSequence;

    .line 6
    .line 7
    return-object p0
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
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
