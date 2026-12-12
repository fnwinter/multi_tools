.class public Lcom/luck/picture/lib/utils/SortUtils;
.super Ljava/lang/Object;
.source "SortUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic lambda$sortFolder$0(Lcom/luck/picture/lib/entity/LocalMediaFolder;Lcom/luck/picture/lib/entity/LocalMediaFolder;)I
  .registers 3
  .line 22
    invoke-virtual { p0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 25
    invoke-virtual { p0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result p0
  .line 26
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result p1
  .line 27
    invoke-static { p1, p0 }, Ljava/lang/Integer;->compare(II)I
    move-result p0
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method static synthetic lambda$sortLocalMediaAddedTime$1(Lcom/luck/picture/lib/entity/LocalMedia;Lcom/luck/picture/lib/entity/LocalMedia;)I
  .registers 4
  .line 39
    invoke-virtual { p0 }, Lcom/luck/picture/lib/entity/LocalMedia;->getDateAddedTime()J
    move-result-wide v0
  .line 40
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getDateAddedTime()J
    move-result-wide p0
  .line 41
    invoke-static { p0, p1, v0, v1 }, Ljava/lang/Long;->compare(JJ)I
    move-result p0
    return p0
.end method

.method public static sortFolder(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 21
    new-instance v0, Lcom/luck/picture/lib/utils/SortUtils$$ExternalSyntheticLambda1;
    invoke-direct { v0 }, Lcom/luck/picture/lib/utils/SortUtils$$ExternalSyntheticLambda1;-><init>()V
    invoke-static { p0, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    return-void
.end method

.method public static sortLocalMediaAddedTime(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 38
    new-instance v0, Lcom/luck/picture/lib/utils/SortUtils$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lcom/luck/picture/lib/utils/SortUtils$$ExternalSyntheticLambda0;-><init>()V
    invoke-static { p0, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    return-void
.end method
