.class public Landroidx/room/util/StringUtil;
.super Ljava/lang/Object;
.source "StringUtil.java"

.field public final static EMPTY_STRING_ARRAY:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 37
    new-array v0, v0, [Ljava/lang/String;
    sput-object v0, Landroidx/room/util/StringUtil;->EMPTY_STRING_ARRAY:[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 116
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static appendPlaceholders(Ljava/lang/StringBuilder;I)V
  .registers 4
    const/4 v0, 0
  :L0
    if-ge v0, p1, :L2
  .line 57
    const-string v1, "?"
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, p1, -1
    if-ge v0, v1, :L1
  .line 59
    const-string v1, ","
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method public static joinIntoString(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 5
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 102
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L1
  .line 104
    const-string p0, ""
    return-object p0
  :L1
  .line 106
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
  :L2
    if-ge v2, v0, :L4
  .line 108
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v0, -1
    if-ge v2, v3, :L3
  .line 110
    const-string v3, ","
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
  .line 113
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static newStringBuilder()Ljava/lang/StringBuilder;
  .registers 1
  .line 45
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    return-object v0
.end method

.method public static splitToIntList(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L2 .. :L3 } :L4
  .registers 5
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 76
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 77
    new-instance v1, Ljava/util/StringTokenizer;
    const-string v2, ","
    invoke-direct { v1, p0, v2 }, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 78
    invoke-virtual { v1 }, Ljava/util/StringTokenizer;->hasMoreElements()Z
    move-result p0
    if-eqz p0, :L5
  .line 79
    invoke-virtual { v1 }, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    move-result-object p0
  :L2
  .line 81
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    goto :L1
  :L4
    move-exception p0
  .line 83
    const-string v2, "ROOM"
    const-string v3, "Malformed integer list"
    invoke-static { v2, v3, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L1
  :L5
    return-object v0
.end method
