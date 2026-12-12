.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13;->onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13;)V
  .registers 2
  .line 935
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13$1;->this$1:Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .line 938
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13$1;->this$1:Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13;
    iget-object p1, p1, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$13;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    const/4 v0, 1
    iput-boolean v0, p1, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->needScaleSmall:Z
    return-void
.end method
