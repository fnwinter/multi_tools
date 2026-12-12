.class Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/photoview/OnViewTapListener;
.source "PreviewImageHolder.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;->onClickBackPressed()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;)V
  .registers 2
  .line 40
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onViewTap(Landroid/view/View;FF)V
  .registers 4
  .line 43
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    if-eqz p1, :L0
  .line 44
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder$1;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewImageHolder;->mPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    invoke-interface { p1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;->onBackPressed()V
  :L0
    return-void
.end method
