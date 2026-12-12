.class public final enum Lcom/baidubce/Region;
.super Ljava/lang/Enum;
.source "Region.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/Region;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/Region;

.field public final static enum CN_N1:Lcom/baidubce/Region;

.field private regionIds:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 4
  .line 25
    new-instance v0, Lcom/baidubce/Region;
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/String;
    const-string v2, "bj"
    const/4 v3, 0
    aput-object v2, v1, v3
    const-string v2, "CN_N1"
    invoke-direct { v0, v2, v3, v1 }, Lcom/baidubce/Region;-><init>(Ljava/lang/String;I[Ljava/lang/String;)V
    sput-object v0, Lcom/baidubce/Region;->CN_N1:Lcom/baidubce/Region;
  .line 23
    filled-new-array { v0 }, [Lcom/baidubce/Region;
    move-result-object v0
    sput-object v0, Lcom/baidubce/Region;->$VALUES:[Lcom/baidubce/Region;
    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;I[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 39
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 40
    const-string p1, "regionIds should not be null."
    invoke-static { p3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    array-length p1, p3
    if-lez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    const-string p2, "regionIds should not be empty"
    invoke-static { p1, p2 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 42
    invoke-static { p3 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/Region;->regionIds:Ljava/util/List;
    return-void
.end method

.method public static fromValue(Ljava/lang/String;)Lcom/baidubce/Region;
  .registers 6
  .line 59
    const-string v0, "regionId should not be null."
    invoke-static { p0, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 60
    invoke-static { }, Lcom/baidubce/Region;->values()[Lcom/baidubce/Region;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
  .line 61
    iget-object v4, v3, Lcom/baidubce/Region;->regionIds:Ljava/util/List;
    if-eqz v4, :L1
  .line 62
    invoke-interface { v4, p0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
    return-object v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 66
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Cannot create region from "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/Region;
  .registers 2
  .line 23
    const-class v0, Lcom/baidubce/Region;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/Region;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/Region;
  .registers 1
  .line 23
    sget-object v0, Lcom/baidubce/Region;->$VALUES:[Lcom/baidubce/Region;
    invoke-virtual { v0 }, [Lcom/baidubce/Region;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/Region;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 47
    iget-object v0, p0, Lcom/baidubce/Region;->regionIds:Ljava/util/List;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    return-object v0
.end method
