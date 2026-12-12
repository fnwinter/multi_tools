.class Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "PreviewAudioHolder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;->onLongPressDownload(Lcom/luck/picture/lib/entity/LocalMedia;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;

.field final synthetic val$media:Lcom/luck/picture/lib/entity/LocalMedia;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;Lcom/luck/picture/lib/entity/LocalMedia;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 105
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$3;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
    iput-object p2, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$3;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 3
  .line 108
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$3;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    if-eqz p1, :L0
  .line 109
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$3;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$3;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-interface { p1, v0 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;->onLongPressDownload(Lcom/luck/picture/lib/entity/LocalMedia;)V
  :L0
    const/4 p1, 0
    return p1
.end method
