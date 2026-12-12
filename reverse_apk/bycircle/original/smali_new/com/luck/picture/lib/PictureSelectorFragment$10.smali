.class Lcom/luck/picture/lib/PictureSelectorFragment$10;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->loadAllAlbumData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener<",
    "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.field final synthetic val$isPreload:Z

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 620
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    iput-boolean p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$10;->val$isPreload:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onComplete(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 624
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    iget-boolean v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$10;->val$isPreload:Z
    invoke-static { v0, v1, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$3300(Lcom/luck/picture/lib/PictureSelectorFragment;ZLjava/util/List;)V
    return-void
.end method
