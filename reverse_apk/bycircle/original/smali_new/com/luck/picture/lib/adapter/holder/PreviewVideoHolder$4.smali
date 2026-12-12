.class Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PreviewVideoHolder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
  .registers 2
  .line 116
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$4;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 119
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$4;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isPauseResumePlay:Z
    if-eqz p1, :L0
  .line 120
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$4;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-static { p1 }, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->access$000(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
    return-void
  :L0
  .line 122
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$4;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    if-eqz p1, :L1
  .line 123
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$4;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    invoke-interface { p1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;->onBackPressed()V
  :L1
    return-void
.end method
