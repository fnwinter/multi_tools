.class Lcom/luck/picture/lib/PictureSelectorFragment$21;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->onRecyclerViewPreloadMore()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 1050
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$21;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 1053
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$21;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->loadMoreMediaData()V
    return-void
.end method
