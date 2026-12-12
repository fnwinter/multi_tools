.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$10;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->initTitleBar()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
  .registers 2
  .line 776
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 779
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object p1, p1, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->selectClickArea:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->performClick()Z
    return-void
.end method
