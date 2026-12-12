.class public Lcom/baidubce/util/CheckUtils;
.super Ljava/lang/Object;
.source "CheckUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static checkArgument(ZLjava/lang/Object;)V
  .registers 2
    if-eqz p0, :L0
    return-void
  :L0
  .line 22
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static varargs checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    if-eqz p0, :L0
    return-void
  :L0
  .line 29
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-static { p1, p2 }, Lcom/baidubce/util/CheckUtils;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static varargs format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
  .registers 8
  .line 35
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 37
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    array-length v2, p1
    mul-int/lit8 v2, v2, 16
    add-int/2addr v1, v2
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 40
    array-length v3, p1
    if-ge v1, v3, :L2
  .line 41
    const-string v3, "%s"
    invoke-virtual { p0, v3, v2 }, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I
    move-result v3
    const/4 v4, -1
    if-ne v3, v4, :L1
    goto :L2
  :L1
  .line 45
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v1, 1
  .line 46
    aget-object v1, p1, v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v3, 2
    move v5, v2
    move v2, v1
    move v1, v5
    goto :L0
  :L2
  .line 49
    invoke-virtual { p0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 50
    array-length p0, p1
    if-ge v1, p0, :L5
  .line 51
    const-string p0, " ["
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 p0, v1, 1
  .line 52
    aget-object v1, p1, v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  :L3
  .line 53
    array-length v1, p1
    if-ge p0, v1, :L4
  .line 54
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, p0, 1
  .line 55
    aget-object p0, p1, p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move p0, v1
    goto :L3
  :L4
    const/16 p0, 93
  .line 57
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L5
  .line 59
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static varargs isNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;",
      "Ljava/lang/String;",
      "[",
      "Ljava/lang/Object;",
      ")TT;"
    }
  .end annotation
  .registers 3
    if-eqz p0, :L0
    return-object p0
  :L0
  .line 14
    new-instance p0, Ljava/lang/NullPointerException;
    invoke-static { p1, p2 }, Lcom/baidubce/util/CheckUtils;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
    return-void
  :L0
  .line 8
    new-instance p0, Ljava/lang/NullPointerException;
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
