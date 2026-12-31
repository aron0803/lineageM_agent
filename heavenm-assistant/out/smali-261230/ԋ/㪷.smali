.class public Lԋ/㪷;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ԋ:Z

.field public ٷ:Ljava/lang/String;

.field public ࠀ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u050b/\u15dd;",
            ">;"
        }
    .end annotation
.end field

.field public ࠂ:I

.field public ম:I

.field public ઔ:Landroid/widget/RemoteViews;

.field public ಏ:I

.field public ಯ:Ljava/lang/String;

.field public ഋ:Z

.field public ຟ:I

.field public ჴ:Z

.field public ᇦ:I

.field public ኑ:Ljava/lang/CharSequence;

.field public ᑪ:I

.field public ᓤ:Landroid/app/PendingIntent;

.field public ᔗ:Landroid/widget/RemoteViews;

.field public ᗝ:Landroid/widget/RemoteViews;

.field public ᘢ:Landroid/graphics/drawable/Icon;

.field public ᡨ:Ljava/lang/String;

.field public ᥤ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u050b/\u14e4;",
            ">;"
        }
    .end annotation
.end field

.field public ⅉ:Landroid/app/Notification;

.field public 〇:I

.field public 〼:Ljava/util/ArrayList;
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

.field public え:Landroid/content/Context;

.field public 㒄:Z

.field public 㔕:Z

.field public 㔜:Ljava/lang/CharSequence;

.field public 㛲:Z

.field public 㟽:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u050b/\u14e4;",
            ">;"
        }
    .end annotation
.end field

.field public 㥃:Landroid/graphics/Bitmap;

.field public 㥎:Landroid/os/Bundle;

.field public 㪷:Landroid/widget/RemoteViews;

.field public 㫶:Z

.field public 㬓:I

.field public 㭋:Z

.field public 㲕:Ljava/lang/String;

.field public 㴟:Landroid/app/Notification;

.field public 㵡:[Ljava/lang/CharSequence;

.field public 㶄:J

.field public 㾪:Ljava/lang/String;

.field public 䀿:Ljava/lang/CharSequence;

.field public 䄪:Ljava/lang/CharSequence;

.field public 䅈:Z

.field public 䅓:Ljava/lang/CharSequence;

.field public 䋆:I

.field public 䋟:Landroid/app/PendingIntent;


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
    iput-object v0, p0, Lԋ/㪷;->㟽:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lԋ/㪷;->ࠀ:Ljava/util/ArrayList;

    .line 17
    .line 18
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lԋ/㪷;->ᥤ:Ljava/util/ArrayList;

    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lԋ/㪷;->㛲:Z

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    iput-boolean v1, p0, Lԋ/㪷;->ჴ:Z

    .line 30
    .line 31
    iput v1, p0, Lԋ/㪷;->ম:I

    .line 32
    .line 33
    iput v1, p0, Lԋ/㪷;->ຟ:I

    .line 34
    .line 35
    iput v1, p0, Lԋ/㪷;->ᇦ:I

    .line 36
    .line 37
    iput v1, p0, Lԋ/㪷;->㬓:I

    .line 38
    .line 39
    iput v1, p0, Lԋ/㪷;->ᑪ:I

    .line 40
    .line 41
    new-instance v2, Landroid/app/Notification;

    .line 42
    .line 43
    invoke-direct {v2}, Landroid/app/Notification;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v2, p0, Lԋ/㪷;->㴟:Landroid/app/Notification;

    .line 47
    .line 48
    iput-object p1, p0, Lԋ/㪷;->え:Landroid/content/Context;

    .line 49
    .line 50
    iput-object p2, p0, Lԋ/㪷;->㲕:Ljava/lang/String;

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
    iget-object p1, p0, Lԋ/㪷;->㴟:Landroid/app/Notification;

    .line 59
    .line 60
    const/4 p2, -0x1

    .line 61
    iput p2, p1, Landroid/app/Notification;->audioStreamType:I

    .line 62
    .line 63
    iput v1, p0, Lԋ/㪷;->ಏ:I

    .line 64
    .line 65
    new-instance p1, Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p1, p0, Lԋ/㪷;->〼:Ljava/util/ArrayList;

    .line 71
    .line 72
    iput-boolean v0, p0, Lԋ/㪷;->䅈:Z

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

.method public static ࠀ(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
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
.method public ᥤ(Ljava/lang/CharSequence;)Lԋ/㪷;
    .registers 2

    .line 1
    invoke-static {p1}, Lԋ/㪷;->ࠀ(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, Lԋ/㪷;->㔜:Ljava/lang/CharSequence;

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

.method public え()Landroid/app/Notification;
    .registers 2

    .line 1
    new-instance v0, Lԋ/ಯ;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lԋ/ಯ;-><init>(Lԋ/㪷;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Lԋ/ಯ;->㟽()Landroid/app/Notification;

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

.method public 㔜(I)Lԋ/㪷;
    .registers 3

    .line 1
    iget-object v0, p0, Lԋ/㪷;->㴟:Landroid/app/Notification;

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

.method public 㟽()Landroid/os/Bundle;
    .registers 2

    .line 1
    iget-object v0, p0, Lԋ/㪷;->㥎:Landroid/os/Bundle;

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
    iput-object v0, p0, Lԋ/㪷;->㥎:Landroid/os/Bundle;

    .line 11
    .line 12
    :cond_b
    iget-object v0, p0, Lԋ/㪷;->㥎:Landroid/os/Bundle;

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

.method public 䅓(Ljava/lang/CharSequence;)Lԋ/㪷;
    .registers 2

    .line 1
    invoke-static {p1}, Lԋ/㪷;->ࠀ(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, Lԋ/㪷;->䅓:Ljava/lang/CharSequence;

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
