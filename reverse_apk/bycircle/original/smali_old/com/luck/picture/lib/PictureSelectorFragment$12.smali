.class Lcom/luck/picture/lib/PictureSelectorFragment$12;
.super Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->loadFirstPageMediaData(J)V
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

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 696
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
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
  .line 699
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$12;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$3400(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;Z)V
    return-void
.end method
