.class final Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;
.super Ljava/lang/Object;
.implements Ljava/lang/reflect/WildcardType;
.implements Ljava/io/Serializable;
.source "$Gson$Types.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/$Gson$Types;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "WildcardTypeImpl"
.end annotation

.field private final static serialVersionUID:J

.field private final lowerBound:Ljava/lang/reflect/Type;

.field private final upperBound:Ljava/lang/reflect/Type;

.method public constructor <init>([Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)V
  .registers 6
  .line 634
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 635
    array-length v0, p2
    const/4 v1, 0
    const/4 v2, 1
    if-gt v0, v2, :L0
    move v0, v2
    goto :L1
  :L0
    move v0, v1
  :L1
    invoke-static { v0 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
  .line 636
    array-length v0, p1
    if-ne v0, v2, :L2
    move v0, v2
    goto :L3
  :L2
    move v0, v1
  :L3
    invoke-static { v0 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
  .line 638
    array-length v0, p2
    if-ne v0, v2, :L6
  .line 639
    aget-object v0, p2, v1
    invoke-static { v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 640
    aget-object v0, p2, v1
    invoke-static { v0 }, Lcom/google/gson/internal/$Gson$Types;->checkNotPrimitive(Ljava/lang/reflect/Type;)V
  .line 641
    aget-object p1, p1, v1
    const-class v0, Ljava/lang/Object;
    if-ne p1, v0, :L4
    goto :L5
  :L4
    move v2, v1
  :L5
    invoke-static { v2 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
  .line 642
    aget-object p1, p2, v1
    invoke-static { p1 }, Lcom/google/gson/internal/$Gson$Types;->canonicalize(Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->lowerBound:Ljava/lang/reflect/Type;
  .line 643
    const-class p1, Ljava/lang/Object;
    iput-object p1, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->upperBound:Ljava/lang/reflect/Type;
    goto :L7
  :L6
  .line 646
    aget-object p2, p1, v1
    invoke-static { p2 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 647
    aget-object p2, p1, v1
    invoke-static { p2 }, Lcom/google/gson/internal/$Gson$Types;->checkNotPrimitive(Ljava/lang/reflect/Type;)V
    const/4 p2, 0
  .line 648
    iput-object p2, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->lowerBound:Ljava/lang/reflect/Type;
  .line 649
    aget-object p1, p1, v1
    invoke-static { p1 }, Lcom/google/gson/internal/$Gson$Types;->canonicalize(Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->upperBound:Ljava/lang/reflect/Type;
  :L7
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
  .line 665
    instance-of v0, p1, Ljava/lang/reflect/WildcardType;
    if-eqz v0, :L0
    check-cast p1, Ljava/lang/reflect/WildcardType;
    invoke-static { p0, p1 }, Lcom/google/gson/internal/$Gson$Types;->equals(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public getLowerBounds()[Ljava/lang/reflect/Type;
  .registers 4
  .line 660
    iget-object v0, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->lowerBound:Ljava/lang/reflect/Type;
    if-eqz v0, :L0
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/reflect/Type;
    const/4 v2, 0
    aput-object v0, v1, v2
    goto :L1
  :L0
    sget-object v1, Lcom/google/gson/internal/$Gson$Types;->EMPTY_TYPE_ARRAY:[Ljava/lang/reflect/Type;
  :L1
    return-object v1
.end method

.method public getUpperBounds()[Ljava/lang/reflect/Type;
  .registers 4
    const/4 v0, 1
  .line 655
    new-array v0, v0, [Ljava/lang/reflect/Type;
    const/4 v1, 0
    iget-object v2, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->upperBound:Ljava/lang/reflect/Type;
    aput-object v2, v0, v1
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 671
    iget-object v0, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->lowerBound:Ljava/lang/reflect/Type;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    add-int/lit8 v0, v0, 31
    goto :L1
  :L0
    const/4 v0, 1
  :L1
    iget-object v1, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->upperBound:Ljava/lang/reflect/Type;
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    add-int/lit8 v1, v1, 31
    xor-int/2addr v0, v1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 676
    iget-object v0, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->lowerBound:Ljava/lang/reflect/Type;
    if-eqz v0, :L0
  .line 677
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "? super "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->lowerBound:Ljava/lang/reflect/Type;
    invoke-static { v1 }, Lcom/google/gson/internal/$Gson$Types;->typeToString(Ljava/lang/reflect/Type;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 678
    iget-object v0, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->upperBound:Ljava/lang/reflect/Type;
    const-class v1, Ljava/lang/Object;
    if-ne v0, v1, :L1
  .line 679
    const-string v0, "?"
    return-object v0
  :L1
  .line 681
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "? extends "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;->upperBound:Ljava/lang/reflect/Type;
    invoke-static { v1 }, Lcom/google/gson/internal/$Gson$Types;->typeToString(Ljava/lang/reflect/Type;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
