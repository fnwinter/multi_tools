.class Lcom/google/android/material/slider/BaseSlider$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BaseSlider.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/slider/BaseSlider;->ensureLabelsRemoved()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/slider/BaseSlider;

.method constructor <init>(Lcom/google/android/material/slider/BaseSlider;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 3518
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider$1;->this$0:Lcom/google/android/material/slider/BaseSlider;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .line 3521
    invoke-super { p0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V
  .line 3522
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider$1;->this$0:Lcom/google/android/material/slider/BaseSlider;
    invoke-static { p1 }, Lcom/google/android/material/slider/BaseSlider;->access$000(Lcom/google/android/material/slider/BaseSlider;)Landroid/view/ViewOverlay;
    move-result-object p1
    if-nez p1, :L0
    return-void
  :L0
  .line 3527
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider$1;->this$0:Lcom/google/android/material/slider/BaseSlider;
    invoke-static { v0 }, Lcom/google/android/material/slider/BaseSlider;->access$100(Lcom/google/android/material/slider/BaseSlider;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 3528
    invoke-virtual { p1, v1 }, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L2
    return-void
.end method
