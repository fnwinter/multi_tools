.class Lcom/luck/picture/lib/PictureSelectorFragment$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->onSelectedChange(ZLcom/luck/picture/lib/entity/LocalMedia;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 145
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$1;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 148
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$1;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyDataSetChanged()V
    return-void
.end method
