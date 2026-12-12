.class Lcom/luck/picture/lib/basic/PictureCommonFragment$9;
.super Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->dispatchHandleCamera(Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.field final synthetic val$intent:Landroid/content/Intent;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;Landroid/content/Intent;)V
  .registers 3
  .line 1147
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->val$intent:Landroid/content/Intent;
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;-><init>()V
    return-void
.end method

.method public doInBackground()Lcom/luck/picture/lib/entity/LocalMedia;
  .registers 3
  .line 1151
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->val$intent:Landroid/content/Intent;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->getOutputPath(Landroid/content/Intent;)Ljava/lang/String;
    move-result-object v0
  .line 1152
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
  .line 1153
    iget-object v1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v1, v1, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object v0, v1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
  :L0
  .line 1155
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
    return-object v0
  :L1
  .line 1158
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v1
    if-ne v0, v1, :L2
  .line 1159
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->access$000(Lcom/luck/picture/lib/basic/PictureCommonFragment;)V
  :L2
  .line 1161
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v1, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->buildLocalMedia(Ljava/lang/String;)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v0
    const/4 v1, 1
  .line 1162
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setCameraSource(Z)V
    return-object v0
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 1147
    invoke-virtual { p0 }, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->doInBackground()Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v0
    return-object v0
.end method

.method public onSuccess(Lcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 3
  .line 1168
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    if-eqz p1, :L0
  .line 1170
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->access$100(Lcom/luck/picture/lib/basic/PictureCommonFragment;Lcom/luck/picture/lib/entity/LocalMedia;)V
  .line 1171
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->dispatchCameraMediaResult(Lcom/luck/picture/lib/entity/LocalMedia;)V
  :L0
  .line 1173
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object p1, p1, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    const-string v0, ""
    iput-object v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
  .registers 2
  .line 1147
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment$9;->onSuccess(Lcom/luck/picture/lib/entity/LocalMedia;)V
    return-void
.end method
