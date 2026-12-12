.class public Lcom/luck/picture/lib/entity/MediaData;
.super Ljava/lang/Object;
.source "MediaData.java"

.field public data:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
.end field

.field public isHasNextMore:Z

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(ZLjava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    iput-boolean p1, p0, Lcom/luck/picture/lib/entity/MediaData;->isHasNextMore:Z
  .line 30
    iput-object p2, p0, Lcom/luck/picture/lib/entity/MediaData;->data:Ljava/util/ArrayList;
    return-void
.end method
