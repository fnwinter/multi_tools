.class public Lcom/luck/picture/lib/utils/ValueOf;
.super Ljava/lang/Object;
.source "ValueOf.java"

.method public constructor <init>()V
  .registers 1
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static to(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Object;",
      "TT;)TT;"
    }
  .end annotation
  .registers 2
    if-nez p0, :L0
    return-object p1
  :L0
    return-object p0
.end method

.method public static toBoolean(Ljava/lang/Object;)Z
  .registers 2
    const/4 v0, 0
  .line 110
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toBoolean(Ljava/lang/Object;Z)Z
    move-result p0
    return p0
.end method

.method public static toBoolean(Ljava/lang/Object;Z)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 121
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
  .line 122
    const-string v0, "false"
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
  :L1
    xor-int/lit8 p0, p0, 1
    return p0
  :L2
    return p1
.end method

.method public static toDouble(Ljava/lang/Object;)D
  .registers 3
    const/4 v0, 0
  .line 22
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toDouble(Ljava/lang/Object;I)D
    move-result-wide v0
    return-wide v0
.end method

.method public static toDouble(Ljava/lang/Object;I)D
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
    if-nez p0, :L0
    int-to-double p0, p1
    return-wide p0
  :L0
  .line 32
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide p0
  :L1
    return-wide p0
  :L2
    int-to-double p0, p1
    return-wide p0
.end method

.method public static toFloat(Ljava/lang/Object;)F
  .registers 3
    const-wide/16 v0, 0
  .line 82
    invoke-static { p0, v0, v1 }, Lcom/luck/picture/lib/utils/ValueOf;->toFloat(Ljava/lang/Object;J)F
    move-result p0
    return p0
.end method

.method public static toFloat(Ljava/lang/Object;J)F
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
    if-nez p0, :L0
    long-to-float p0, p1
    return p0
  :L0
  .line 71
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
  .line 72
    invoke-static { p0 }, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result p0
  :L1
    return p0
  :L2
    long-to-float p0, p1
    return p0
.end method

.method public static toInt(Ljava/lang/Object;)I
  .registers 2
    const/4 v0, 0
  .line 106
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toInt(Ljava/lang/Object;I)I
    move-result p0
    return p0
.end method

.method public static toInt(Ljava/lang/Object;I)I
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 4
  .line 87
    const-string v0, "."
    if-nez p0, :L0
    goto :L3
  :L0
  .line 92
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
  .line 93
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
  .line 94
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    return p0
  :L1
  .line 96
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  :L2
    return p0
  :L3
    return p1
.end method

.method public static toLong(Ljava/lang/Object;)J
  .registers 3
    const-wide/16 v0, 0
  .line 61
    invoke-static { p0, v0, v1 }, Lcom/luck/picture/lib/utils/ValueOf;->toLong(Ljava/lang/Object;J)J
    move-result-wide v0
    return-wide v0
.end method

.method public static toLong(Ljava/lang/Object;J)J
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 5
  .line 41
    const-string v0, "."
    if-nez p0, :L0
    goto :L3
  :L0
  .line 46
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
  .line 47
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
  .line 48
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide p0
    return-wide p0
  :L1
  .line 50
    invoke-static { p0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide p0
  :L2
    return-wide p0
  :L3
    return-wide p1
.end method

.method public static toString(Ljava/lang/Object;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 1
  :L0
  .line 12
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
  .line 16
    const-string p0, ""
    return-object p0
.end method
