.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$11$1;
.super Landroidx/recyclerview/widget/LinearSmoothScroller;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment$11;->smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/luck/picture/lib/PictureSelectorPreviewFragment$11;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment$11;Landroid/content/Context;)V
  .registers 3
  .line 808
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$11$1;->this$1:Lcom/luck/picture/lib/PictureSelectorPreviewFragment$11;
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method protected calculateSpeedPerPixel(Landroid/util/DisplayMetrics;)F
  .registers 3
  .line 811
    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I
    int-to-float p1, p1
    const/high16 v0, 17302
    div-float/2addr v0, p1
    return v0
.end method
