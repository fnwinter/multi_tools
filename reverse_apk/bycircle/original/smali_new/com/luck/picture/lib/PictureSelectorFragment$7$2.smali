.class Lcom/luck/picture/lib/PictureSelectorFragment$7$2;
.super Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment$7;->onItemClick(ILcom/luck/picture/lib/entity/LocalMediaFolder;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/luck/picture/lib/PictureSelectorFragment$7;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment$7;)V
  .registers 2
  .line 551
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$7$2;->this$1:Lcom/luck/picture/lib/PictureSelectorFragment$7;
    invoke-direct { p0 }, Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;-><init>()V
    return-void
.end method

.method public onComplete(Ljava/util/ArrayList;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
  .line 554
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$7$2;->this$1:Lcom/luck/picture/lib/PictureSelectorFragment$7;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$2400(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;Z)V
    return-void
.end method
