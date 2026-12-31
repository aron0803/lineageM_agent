.class public final Landroidx/fragment/app/ܟ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "BanParcelableUsage"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroidx/fragment/app/\u071f;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final ҝ:I

.field public final ү:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final ڃ:Ljava/lang/CharSequence;

.field public final ܟ:[I

.field public final ढ:I

.field public final ॷ:I

.field public final ᙝ:Ljava/lang/String;

.field public final Ȿ:I

.field public final ⵁ:Ljava/lang/CharSequence;

.field public final ⵢ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final ㅌ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final 㣕:Z

.field public final 䀂:[I

.field public final 䊑:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroidx/fragment/app/ܟ$ᝠ;

    .line 2
    .line 3
    invoke-direct {v0}, Landroidx/fragment/app/ܟ$ᝠ;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroidx/fragment/app/ܟ;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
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
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ⵢ:Ljava/util/ArrayList;

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->䀂:[I

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->䊑:[I

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/fragment/app/ܟ;->ҝ:I

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ᙝ:Ljava/lang/String;

    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/fragment/app/ܟ;->ढ:I

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/fragment/app/ܟ;->Ȿ:I

    .line 37
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    iput-object v1, p0, Landroidx/fragment/app/ܟ;->ⵁ:Ljava/lang/CharSequence;

    .line 38
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Landroidx/fragment/app/ܟ;->ॷ:I

    .line 39
    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ڃ:Ljava/lang/CharSequence;

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ㅌ:Ljava/util/ArrayList;

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ү:Ljava/util/ArrayList;

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_5f

    const/4 p1, 0x1

    goto :goto_60

    :cond_5f
    const/4 p1, 0x0

    :goto_60
    iput-boolean p1, p0, Landroidx/fragment/app/ܟ;->㣕:Z

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/ᝠ;)V
    .registers 10

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iget-object v0, p1, Landroidx/fragment/app/ᵋ;->ⵢ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/lit8 v1, v0, 0x5

    .line 3
    new-array v1, v1, [I

    iput-object v1, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 4
    iget-boolean v1, p1, Landroidx/fragment/app/ᵋ;->Ȿ:Z

    if-eqz v1, :cond_9d

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Landroidx/fragment/app/ܟ;->ⵢ:Ljava/util/ArrayList;

    .line 6
    new-array v1, v0, [I

    iput-object v1, p0, Landroidx/fragment/app/ܟ;->䀂:[I

    .line 7
    new-array v1, v0, [I

    iput-object v1, p0, Landroidx/fragment/app/ܟ;->䊑:[I

    const/4 v1, 0x0

    move v2, v1

    :goto_24
    if-ge v1, v0, :cond_74

    .line 8
    iget-object v3, p1, Landroidx/fragment/app/ᵋ;->ⵢ:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/ᵋ$ᝠ;

    .line 9
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    add-int/lit8 v5, v2, 0x1

    iget v6, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ᝠ:I

    aput v6, v4, v2

    .line 10
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ⵢ:Ljava/util/ArrayList;

    iget-object v6, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ܟ:Landroidx/fragment/app/Fragment;

    if-eqz v6, :cond_3f

    iget-object v6, v6, Landroidx/fragment/app/Fragment;->ᙝ:Ljava/lang/String;

    goto :goto_40

    :cond_3f
    const/4 v6, 0x0

    :goto_40
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    add-int/lit8 v6, v2, 0x2

    iget v7, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ⵢ:I

    aput v7, v4, v5

    add-int/lit8 v5, v2, 0x3

    .line 12
    iget v7, v3, Landroidx/fragment/app/ᵋ$ᝠ;->䀂:I

    aput v7, v4, v6

    add-int/lit8 v6, v2, 0x4

    .line 13
    iget v7, v3, Landroidx/fragment/app/ᵋ$ᝠ;->䊑:I

    aput v7, v4, v5

    add-int/lit8 v2, v2, 0x5

    .line 14
    iget v5, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ҝ:I

    aput v5, v4, v6

    .line 15
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->䀂:[I

    iget-object v5, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ᙝ:Landroidx/lifecycle/ҝ$ⵢ;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v5, v4, v1

    .line 16
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->䊑:[I

    iget-object v3, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ढ:Landroidx/lifecycle/ҝ$ⵢ;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v3, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 17
    :cond_74
    iget v0, p1, Landroidx/fragment/app/ᵋ;->ढ:I

    iput v0, p0, Landroidx/fragment/app/ܟ;->ҝ:I

    .line 18
    iget-object v0, p1, Landroidx/fragment/app/ᵋ;->ॷ:Ljava/lang/String;

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ᙝ:Ljava/lang/String;

    .line 19
    iget v0, p1, Landroidx/fragment/app/ᝠ;->ᵋ:I

    iput v0, p0, Landroidx/fragment/app/ܟ;->ढ:I

    .line 20
    iget v0, p1, Landroidx/fragment/app/ᵋ;->ڃ:I

    iput v0, p0, Landroidx/fragment/app/ܟ;->Ȿ:I

    .line 21
    iget-object v0, p1, Landroidx/fragment/app/ᵋ;->ㅌ:Ljava/lang/CharSequence;

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ⵁ:Ljava/lang/CharSequence;

    .line 22
    iget v0, p1, Landroidx/fragment/app/ᵋ;->ү:I

    iput v0, p0, Landroidx/fragment/app/ܟ;->ॷ:I

    .line 23
    iget-object v0, p1, Landroidx/fragment/app/ᵋ;->㣕:Ljava/lang/CharSequence;

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ڃ:Ljava/lang/CharSequence;

    .line 24
    iget-object v0, p1, Landroidx/fragment/app/ᵋ;->㰚:Ljava/util/ArrayList;

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ㅌ:Ljava/util/ArrayList;

    .line 25
    iget-object v0, p1, Landroidx/fragment/app/ᵋ;->ᢟ:Ljava/util/ArrayList;

    iput-object v0, p0, Landroidx/fragment/app/ܟ;->ү:Ljava/util/ArrayList;

    .line 26
    iget-boolean p1, p1, Landroidx/fragment/app/ᵋ;->ᬈ:Z

    iput-boolean p1, p0, Landroidx/fragment/app/ܟ;->㣕:Z

    return-void

    .line 27
    :cond_9d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not on back stack"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 1
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 2
    .line 3
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 4
    .line 5
    .line 6
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ⵢ:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 9
    .line 10
    .line 11
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->䀂:[I

    .line 12
    .line 13
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 14
    .line 15
    .line 16
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->䊑:[I

    .line 17
    .line 18
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 19
    .line 20
    .line 21
    iget p2, p0, Landroidx/fragment/app/ܟ;->ҝ:I

    .line 22
    .line 23
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 24
    .line 25
    .line 26
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ᙝ:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    iget p2, p0, Landroidx/fragment/app/ܟ;->ढ:I

    .line 32
    .line 33
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 34
    .line 35
    .line 36
    iget p2, p0, Landroidx/fragment/app/ܟ;->Ȿ:I

    .line 37
    .line 38
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 39
    .line 40
    .line 41
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ⵁ:Ljava/lang/CharSequence;

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    invoke-static {p2, p1, v0}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 45
    .line 46
    .line 47
    iget p2, p0, Landroidx/fragment/app/ܟ;->ॷ:I

    .line 48
    .line 49
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    .line 51
    .line 52
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ڃ:Ljava/lang/CharSequence;

    .line 53
    .line 54
    invoke-static {p2, p1, v0}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 55
    .line 56
    .line 57
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ㅌ:Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 60
    .line 61
    .line 62
    iget-object p2, p0, Landroidx/fragment/app/ܟ;->ү:Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 65
    .line 66
    .line 67
    iget-boolean p2, p0, Landroidx/fragment/app/ܟ;->㣕:Z

    .line 68
    .line 69
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    .line 71
    .line 72
    return-void
    .line 73
    .line 74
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

.method public ᝠ(Landroidx/fragment/app/ү;)Landroidx/fragment/app/ᝠ;
    .registers 11

    .line 1
    new-instance v0, Landroidx/fragment/app/ᝠ;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Landroidx/fragment/app/ᝠ;-><init>(Landroidx/fragment/app/ү;)V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    :goto_7
    iget-object v3, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 9
    .line 10
    array-length v3, v3

    .line 11
    if-ge v1, v3, :cond_7b

    .line 12
    .line 13
    new-instance v3, Landroidx/fragment/app/ᵋ$ᝠ;

    .line 14
    .line 15
    invoke-direct {v3}, Landroidx/fragment/app/ᵋ$ᝠ;-><init>()V

    .line 16
    .line 17
    .line 18
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 19
    .line 20
    add-int/lit8 v5, v1, 0x1

    .line 21
    .line 22
    aget v4, v4, v1

    .line 23
    .line 24
    iput v4, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ᝠ:I

    .line 25
    .line 26
    const/4 v4, 0x2

    .line 27
    invoke-static {v4}, Landroidx/fragment/app/ү;->ଲ(I)Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-eqz v4, :cond_27

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 37
    .line 38
    aget v4, v4, v5

    .line 39
    .line 40
    :cond_27
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ⵢ:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    check-cast v4, Ljava/lang/String;

    .line 47
    .line 48
    if-eqz v4, :cond_38

    .line 49
    .line 50
    invoke-virtual {p1, v4}, Landroidx/fragment/app/ү;->㳔(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    iput-object v4, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ܟ:Landroidx/fragment/app/Fragment;

    .line 55
    .line 56
    goto :goto_3b

    .line 57
    :cond_38
    const/4 v4, 0x0

    .line 58
    iput-object v4, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ܟ:Landroidx/fragment/app/Fragment;

    .line 59
    .line 60
    :goto_3b
    invoke-static {}, Landroidx/lifecycle/ҝ$ⵢ;->values()[Landroidx/lifecycle/ҝ$ⵢ;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    iget-object v6, p0, Landroidx/fragment/app/ܟ;->䀂:[I

    .line 65
    .line 66
    aget v6, v6, v2

    .line 67
    .line 68
    aget-object v4, v4, v6

    .line 69
    .line 70
    iput-object v4, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ᙝ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 71
    .line 72
    invoke-static {}, Landroidx/lifecycle/ҝ$ⵢ;->values()[Landroidx/lifecycle/ҝ$ⵢ;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    iget-object v6, p0, Landroidx/fragment/app/ܟ;->䊑:[I

    .line 77
    .line 78
    aget v6, v6, v2

    .line 79
    .line 80
    aget-object v4, v4, v6

    .line 81
    .line 82
    iput-object v4, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ढ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 83
    .line 84
    iget-object v4, p0, Landroidx/fragment/app/ܟ;->ܟ:[I

    .line 85
    .line 86
    add-int/lit8 v6, v1, 0x2

    .line 87
    .line 88
    aget v5, v4, v5

    .line 89
    .line 90
    iput v5, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ⵢ:I

    .line 91
    .line 92
    add-int/lit8 v7, v1, 0x3

    .line 93
    .line 94
    aget v6, v4, v6

    .line 95
    .line 96
    iput v6, v3, Landroidx/fragment/app/ᵋ$ᝠ;->䀂:I

    .line 97
    .line 98
    add-int/lit8 v8, v1, 0x4

    .line 99
    .line 100
    aget v7, v4, v7

    .line 101
    .line 102
    iput v7, v3, Landroidx/fragment/app/ᵋ$ᝠ;->䊑:I

    .line 103
    .line 104
    add-int/lit8 v1, v1, 0x5

    .line 105
    .line 106
    aget v4, v4, v8

    .line 107
    .line 108
    iput v4, v3, Landroidx/fragment/app/ᵋ$ᝠ;->ҝ:I

    .line 109
    .line 110
    iput v5, v0, Landroidx/fragment/app/ᵋ;->䀂:I

    .line 111
    .line 112
    iput v6, v0, Landroidx/fragment/app/ᵋ;->䊑:I

    .line 113
    .line 114
    iput v7, v0, Landroidx/fragment/app/ᵋ;->ҝ:I

    .line 115
    .line 116
    iput v4, v0, Landroidx/fragment/app/ᵋ;->ᙝ:I

    .line 117
    .line 118
    invoke-virtual {v0, v3}, Landroidx/fragment/app/ᵋ;->䀂(Landroidx/fragment/app/ᵋ$ᝠ;)V

    .line 119
    .line 120
    .line 121
    add-int/lit8 v2, v2, 0x1

    .line 122
    .line 123
    goto :goto_7

    .line 124
    :cond_7b
    iget p1, p0, Landroidx/fragment/app/ܟ;->ҝ:I

    .line 125
    .line 126
    iput p1, v0, Landroidx/fragment/app/ᵋ;->ढ:I

    .line 127
    .line 128
    iget-object p1, p0, Landroidx/fragment/app/ܟ;->ᙝ:Ljava/lang/String;

    .line 129
    .line 130
    iput-object p1, v0, Landroidx/fragment/app/ᵋ;->ॷ:Ljava/lang/String;

    .line 131
    .line 132
    iget p1, p0, Landroidx/fragment/app/ܟ;->ढ:I

    .line 133
    .line 134
    iput p1, v0, Landroidx/fragment/app/ᝠ;->ᵋ:I

    .line 135
    .line 136
    const/4 p1, 0x1

    .line 137
    iput-boolean p1, v0, Landroidx/fragment/app/ᵋ;->Ȿ:Z

    .line 138
    .line 139
    iget v1, p0, Landroidx/fragment/app/ܟ;->Ȿ:I

    .line 140
    .line 141
    iput v1, v0, Landroidx/fragment/app/ᵋ;->ڃ:I

    .line 142
    .line 143
    iget-object v1, p0, Landroidx/fragment/app/ܟ;->ⵁ:Ljava/lang/CharSequence;

    .line 144
    .line 145
    iput-object v1, v0, Landroidx/fragment/app/ᵋ;->ㅌ:Ljava/lang/CharSequence;

    .line 146
    .line 147
    iget v1, p0, Landroidx/fragment/app/ܟ;->ॷ:I

    .line 148
    .line 149
    iput v1, v0, Landroidx/fragment/app/ᵋ;->ү:I

    .line 150
    .line 151
    iget-object v1, p0, Landroidx/fragment/app/ܟ;->ڃ:Ljava/lang/CharSequence;

    .line 152
    .line 153
    iput-object v1, v0, Landroidx/fragment/app/ᵋ;->㣕:Ljava/lang/CharSequence;

    .line 154
    .line 155
    iget-object v1, p0, Landroidx/fragment/app/ܟ;->ㅌ:Ljava/util/ArrayList;

    .line 156
    .line 157
    iput-object v1, v0, Landroidx/fragment/app/ᵋ;->㰚:Ljava/util/ArrayList;

    .line 158
    .line 159
    iget-object v1, p0, Landroidx/fragment/app/ܟ;->ү:Ljava/util/ArrayList;

    .line 160
    .line 161
    iput-object v1, v0, Landroidx/fragment/app/ᵋ;->ᢟ:Ljava/util/ArrayList;

    .line 162
    .line 163
    iget-boolean v1, p0, Landroidx/fragment/app/ܟ;->㣕:Z

    .line 164
    .line 165
    iput-boolean v1, v0, Landroidx/fragment/app/ᵋ;->ᬈ:Z

    .line 166
    .line 167
    invoke-virtual {v0, p1}, Landroidx/fragment/app/ᝠ;->㣕(I)V

    .line 168
    .line 169
    .line 170
    return-object v0
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
.end method
