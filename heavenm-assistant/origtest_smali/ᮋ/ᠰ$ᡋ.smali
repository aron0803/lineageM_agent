.class public final Lᮋ/ᠰ$ᡋ;
.super Ljava/io/Writer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᮋ/ᠰ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u184b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lᮋ/ᠰ$ᡋ$Ⲩ;
    }
.end annotation


# instance fields
.field public final ᡋ:Ljava/lang/Appendable;

.field public final ⰼ:Lᮋ/ᠰ$ᡋ$Ⲩ;


# direct methods
.method public constructor <init>(Ljava/lang/Appendable;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lᮋ/ᠰ$ᡋ$Ⲩ;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Lᮋ/ᠰ$ᡋ$Ⲩ;-><init>(Lᮋ/ᠰ$Ⲩ;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lᮋ/ᠰ$ᡋ;->ⰼ:Lᮋ/ᠰ$ᡋ$Ⲩ;

    .line 11
    .line 12
    iput-object p1, p0, Lᮋ/ᠰ$ᡋ;->ᡋ:Ljava/lang/Appendable;

    .line 13
    .line 14
    return-void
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


# virtual methods
.method public append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    .registers 3

    .line 3
    iget-object v0, p0, Lᮋ/ᠰ$ᡋ;->ᡋ:Ljava/lang/Appendable;

    invoke-interface {v0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
    .registers 5

    .line 4
    iget-object v0, p0, Lᮋ/ᠰ$ᡋ;->ᡋ:Ljava/lang/Appendable;

    invoke-interface {v0, p1, p2, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lᮋ/ᠰ$ᡋ;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .registers 4

    .line 2
    invoke-virtual {p0, p1, p2, p3}, Lᮋ/ᠰ$ᡋ;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .registers 1

    .line 1
    return-void
    .line 2
    .line 3
    .line 4
    .line 5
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
.end method

.method public flush()V
    .registers 1

    .line 1
    return-void
    .line 2
    .line 3
    .line 4
    .line 5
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
.end method

.method public write(I)V
    .registers 3

    .line 3
    iget-object v0, p0, Lᮋ/ᠰ$ᡋ;->ᡋ:Ljava/lang/Appendable;

    int-to-char p1, p1

    invoke-interface {v0, p1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 5

    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    iget-object v0, p0, Lᮋ/ᠰ$ᡋ;->ᡋ:Ljava/lang/Appendable;

    add-int/2addr p3, p2

    invoke-interface {v0, p1, p2, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    return-void
.end method

.method public write([CII)V
    .registers 5

    .line 1
    iget-object v0, p0, Lᮋ/ᠰ$ᡋ;->ⰼ:Lᮋ/ᠰ$ᡋ$Ⲩ;

    invoke-virtual {v0, p1}, Lᮋ/ᠰ$ᡋ$Ⲩ;->Ⲩ([C)V

    .line 2
    iget-object p1, p0, Lᮋ/ᠰ$ᡋ;->ᡋ:Ljava/lang/Appendable;

    iget-object v0, p0, Lᮋ/ᠰ$ᡋ;->ⰼ:Lᮋ/ᠰ$ᡋ$Ⲩ;

    add-int/2addr p3, p2

    invoke-interface {p1, v0, p2, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    return-void
.end method
