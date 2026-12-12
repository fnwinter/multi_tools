.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$19;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->start([I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.field final synthetic val$size:[I

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 1216
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$19;->val$size:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 1219
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$19;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->magicalView:Lcom/luck/picture/lib/magical/MagicalView;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$19;->val$size:[I
    const/4 v2, 0
    aget v3, v1, v2
    const/4 v4, 1
    aget v1, v1, v4
    invoke-virtual { v0, v3, v1, v2 }, Lcom/luck/picture/lib/magical/MagicalView;->startNormal(IIZ)V
    return-void
.end method
