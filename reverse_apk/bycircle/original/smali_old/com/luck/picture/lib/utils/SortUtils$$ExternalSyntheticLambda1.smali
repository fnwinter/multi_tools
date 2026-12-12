.class public final synthetic Lcom/luck/picture/lib/utils/SortUtils$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "D8$$SyntheticClass"

.method public synthetic constructor <init>()V
  .registers 1
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 0
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    check-cast p2, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/utils/SortUtils;->lambda$sortFolder$0(Lcom/luck/picture/lib/entity/LocalMediaFolder;Lcom/luck/picture/lib/entity/LocalMediaFolder;)I
    move-result p1
    return p1
.end method
