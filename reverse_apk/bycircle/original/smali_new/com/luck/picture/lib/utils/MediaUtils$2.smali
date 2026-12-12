.class Lcom/luck/picture/lib/utils/MediaUtils$2;
.super Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;
.source "MediaUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/utils/MediaUtils;->getVideoSize(Landroid/content/Context;Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask<",
    "Lcom/luck/picture/lib/entity/MediaExtraInfo;",
    ">;"
  }
.end annotation

.field final synthetic val$call:Lcom/luck/picture/lib/interfaces/OnCallbackListener;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$url:Ljava/lang/String;

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .registers 4
  .line 249
    iput-object p1, p0, Lcom/luck/picture/lib/utils/MediaUtils$2;->val$context:Landroid/content/Context;
    iput-object p2, p0, Lcom/luck/picture/lib/utils/MediaUtils$2;->val$url:Ljava/lang/String;
    iput-object p3, p0, Lcom/luck/picture/lib/utils/MediaUtils$2;->val$call:Lcom/luck/picture/lib/interfaces/OnCallbackListener;
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;-><init>()V
    return-void
.end method

.method public doInBackground()Lcom/luck/picture/lib/entity/MediaExtraInfo;
  .registers 3
  .line 253
    iget-object v0, p0, Lcom/luck/picture/lib/utils/MediaUtils$2;->val$context:Landroid/content/Context;
    iget-object v1, p0, Lcom/luck/picture/lib/utils/MediaUtils$2;->val$url:Ljava/lang/String;
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/MediaUtils;->getVideoSize(Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 249
    invoke-virtual { p0 }, Lcom/luck/picture/lib/utils/MediaUtils$2;->doInBackground()Lcom/luck/picture/lib/entity/MediaExtraInfo;
    move-result-object v0
    return-object v0
.end method

.method public onSuccess(Lcom/luck/picture/lib/entity/MediaExtraInfo;)V
  .registers 3
  .line 258
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 259
    iget-object v0, p0, Lcom/luck/picture/lib/utils/MediaUtils$2;->val$call:Lcom/luck/picture/lib/interfaces/OnCallbackListener;
    if-eqz v0, :L0
  .line 260
    invoke-interface { v0, p1 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
  .registers 2
  .line 249
    check-cast p1, Lcom/luck/picture/lib/entity/MediaExtraInfo;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/utils/MediaUtils$2;->onSuccess(Lcom/luck/picture/lib/entity/MediaExtraInfo;)V
    return-void
.end method
