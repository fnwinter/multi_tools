.class public final Landroidx/room/util/TableInfo$Column;
.super Ljava/lang/Object;
.source "TableInfo.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/util/TableInfo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Column"
.end annotation

.field public final affinity:I

.field public final defaultValue:Ljava/lang/String;

.field private final mCreatedFrom:I

.field public final name:Ljava/lang/String;

.field public final notNull:Z

.field public final primaryKeyPosition:I

.field public final type:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZI)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 12
    const/4 v5, 0
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
  .line 400
    invoke-direct/range { v0 .. v6 }, Landroidx/room/util/TableInfo$Column;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
  .registers 7
  .line 405
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 406
    iput-object p1, p0, Landroidx/room/util/TableInfo$Column;->name:Ljava/lang/String;
  .line 407
    iput-object p2, p0, Landroidx/room/util/TableInfo$Column;->type:Ljava/lang/String;
  .line 408
    iput-boolean p3, p0, Landroidx/room/util/TableInfo$Column;->notNull:Z
  .line 409
    iput p4, p0, Landroidx/room/util/TableInfo$Column;->primaryKeyPosition:I
  .line 410
    invoke-static { p2 }, Landroidx/room/util/TableInfo$Column;->findAffinity(Ljava/lang/String;)I
    move-result p1
    iput p1, p0, Landroidx/room/util/TableInfo$Column;->affinity:I
  .line 411
    iput-object p5, p0, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
  .line 412
    iput p6, p0, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    return-void
.end method

.method private static containsSurroundingParenthesis(Ljava/lang/String;)Z
  .registers 7
  .line 515
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    move v0, v1
    move v2, v0
  :L1
  .line 519
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v3
    const/4 v4, 1
    if-ge v0, v3, :L5
  .line 520
    invoke-virtual { p0, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v5, 40
    if-nez v0, :L2
    if-eq v3, v5, :L2
    return v1
  :L2
    if-ne v3, v5, :L3
    add-int/lit8 v2, v2, 1
    goto :L4
  :L3
    const/16 v5, 41
    if-ne v3, v5, :L4
    add-int/lit8 v2, v2, -1
    if-nez v2, :L4
  .line 529
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v3
    sub-int/2addr v3, v4
    if-eq v0, v3, :L4
    return v1
  :L4
    add-int/lit8 v0, v0, 1
    goto :L1
  :L5
    if-nez v2, :L6
    return v4
  :L6
    return v1
.end method

.method public static defaultValueEquals(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 5
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 501
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L1
    return v2
  :L1
  .line 503
    invoke-static { p0 }, Landroidx/room/util/TableInfo$Column;->containsSurroundingParenthesis(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L2
  .line 504
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v2
    invoke-virtual { p0, v2, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
  :L2
    return v0
.end method

.method private static findAffinity(Ljava/lang/String;)I
  .registers 3
    const/4 v0, 5
    if-nez p0, :L0
    return v0
  :L0
  .line 426
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { p0, v1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
  .line 427
    const-string v1, "INT"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
    const/4 p0, 3
    return p0
  :L1
  .line 430
    const-string v1, "CHAR"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L6
    const-string v1, "CLOB"
  .line 431
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L6
    const-string v1, "TEXT"
  .line 432
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L2
    goto :L6
  :L2
  .line 435
    const-string v1, "BLOB"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L3
    return v0
  :L3
  .line 438
    const-string v0, "REAL"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L5
    const-string v0, "FLOA"
  .line 439
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L5
    const-string v0, "DOUB"
  .line 440
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L4
    goto :L5
  :L4
    const/4 p0, 1
    return p0
  :L5
    const/4 p0, 4
    return p0
  :L6
    const/4 p0, 2
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 7
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 451
    instance-of v1, p1, Landroidx/room/util/TableInfo$Column;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 453
    check-cast p1, Landroidx/room/util/TableInfo$Column;
  .line 455
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->primaryKeyPosition:I
    iget v3, p1, Landroidx/room/util/TableInfo$Column;->primaryKeyPosition:I
    if-eq v1, v3, :L2
    return v2
  :L2
  .line 460
    iget-object v1, p0, Landroidx/room/util/TableInfo$Column;->name:Ljava/lang/String;
    iget-object v3, p1, Landroidx/room/util/TableInfo$Column;->name:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L3
    return v2
  :L3
  .line 462
    iget-boolean v1, p0, Landroidx/room/util/TableInfo$Column;->notNull:Z
    iget-boolean v3, p1, Landroidx/room/util/TableInfo$Column;->notNull:Z
    if-eq v1, v3, :L4
    return v2
  :L4
  .line 466
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    const/4 v3, 2
    if-ne v1, v0, :L5
    iget v1, p1, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    if-ne v1, v3, :L5
    iget-object v1, p0, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
    if-eqz v1, :L5
    iget-object v4, p1, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
  .line 468
    invoke-static { v1, v4 }, Landroidx/room/util/TableInfo$Column;->defaultValueEquals(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L5
    return v2
  :L5
  .line 471
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    if-ne v1, v3, :L6
    iget v1, p1, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    if-ne v1, v0, :L6
    iget-object v1, p1, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
    if-eqz v1, :L6
    iget-object v3, p0, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
  .line 473
    invoke-static { v1, v3 }, Landroidx/room/util/TableInfo$Column;->defaultValueEquals(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L6
    return v2
  :L6
  .line 476
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    if-eqz v1, :L9
    iget v3, p1, Landroidx/room/util/TableInfo$Column;->mCreatedFrom:I
    if-ne v1, v3, :L9
    iget-object v1, p0, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
    if-eqz v1, :L7
    iget-object v3, p1, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
  .line 478
    invoke-static { v1, v3 }, Landroidx/room/util/TableInfo$Column;->defaultValueEquals(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L9
    goto :L8
  :L7
    iget-object v1, p1, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
    if-eqz v1, :L9
  :L8
    return v2
  :L9
  .line 484
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->affinity:I
    iget p1, p1, Landroidx/room/util/TableInfo$Column;->affinity:I
    if-ne v1, p1, :L10
    return v0
  :L10
    return v2
.end method

.method public hashCode()I
  .registers 3
  .line 548
    iget-object v0, p0, Landroidx/room/util/TableInfo$Column;->name:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    mul-int/lit8 v0, v0, 31
  .line 549
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->affinity:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 550
    iget-boolean v1, p0, Landroidx/room/util/TableInfo$Column;->notNull:Z
    if-eqz v1, :L0
    const/16 v1, 1231
    goto :L1
  :L0
    const/16 v1, 1237
  :L1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 551
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->primaryKeyPosition:I
    add-int/2addr v0, v1
    return v0
.end method

.method public isPrimaryKey()Z
  .registers 2
  .line 543
    iget v0, p0, Landroidx/room/util/TableInfo$Column;->primaryKeyPosition:I
    if-lez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 560
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Column{name='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/room/util/TableInfo$Column;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', type='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo$Column;->type:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', affinity='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->affinity:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', notNull="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Landroidx/room/util/TableInfo$Column;->notNull:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", primaryKeyPosition="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/room/util/TableInfo$Column;->primaryKeyPosition:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", defaultValue='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo$Column;->defaultValue:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "'}"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
