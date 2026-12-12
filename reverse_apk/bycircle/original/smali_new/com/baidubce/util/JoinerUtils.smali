.class public Lcom/baidubce/util/JoinerUtils;
.super Ljava/lang/Object;
.source "JoinerUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static cut(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 31
    const-string v0, ""
    invoke-virtual { p1, p0, v0 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static on(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 5
  .line 11
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const-string v0, ""
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 12
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L1
  .line 15
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    const/4 p1, 0
    invoke-virtual { v0, p1, p0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static varargs on(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
  .registers 8
  .line 22
    array-length v0, p1
    const-string v1, ""
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L1
    aget-object v4, p1, v3
  .line 23
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 26
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    invoke-virtual { v1, v2, p0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
