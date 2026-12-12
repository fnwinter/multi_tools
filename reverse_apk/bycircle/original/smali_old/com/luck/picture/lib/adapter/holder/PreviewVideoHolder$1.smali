.class Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/photoview/OnViewTapListener;
.source "PreviewVideoHolder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->onClickBackPressed()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
  .registers 2
  .line 79
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onViewTap(Landroid/view/View;FF)V
  .registers 4
  .line 82
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    if-eqz p1, :L0
  .line 83
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    invoke-interface { p1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;->onBackPressed()V
  :L0
    return-void
.end method
