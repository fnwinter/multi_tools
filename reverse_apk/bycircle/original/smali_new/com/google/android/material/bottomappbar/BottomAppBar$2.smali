.class Lcom/google/android/material/bottomappbar/BottomAppBar$2;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/animation/TransformationCallback;
.source "BottomAppBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomappbar/BottomAppBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/google/android/material/animation/TransformationCallback<",
    "Lcom/google/android/material/floatingactionbutton/FloatingActionButton;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;

.method constructor <init>(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 269
    iput-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic onScaleChanged(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 269
    check-cast p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->onScaleChanged(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
    return-void
.end method

.method public onScaleChanged(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
  .registers 5
  .line 272
    iget-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$500(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
  .line 273
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getVisibility()I
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$400(Lcom/google/android/material/bottomappbar/BottomAppBar;)I
    move-result v1
    const/4 v2, 1
    if-ne v1, v2, :L0
  .line 274
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getScaleY()F
    move-result p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 272
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setInterpolation(F)V
    return-void
.end method

.method public bridge synthetic onTranslationChanged(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 269
    check-cast p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->onTranslationChanged(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
    return-void
.end method

.method public onTranslationChanged(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
  .registers 5
  .line 280
    iget-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$400(Lcom/google/android/material/bottomappbar/BottomAppBar;)I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
  .line 283
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getTranslationX()F
    move-result v0
  .line 284
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$600(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->getHorizontalOffset()F
    move-result v1
    cmpl-float v1, v1, v0
    if-eqz v1, :L1
  .line 285
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$600(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;
    move-result-object v1
    invoke-virtual { v1, v0 }, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->setHorizontalOffset(F)V
  .line 286
    iget-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$500(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->invalidateSelf()V
  :L1
  .line 290
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getTranslationY()F
    move-result v0
    neg-float v0, v0
    const/4 v1, 0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 291
    iget-object v2, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$600(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->getCradleVerticalOffset()F
    move-result v2
    cmpl-float v2, v2, v0
    if-eqz v2, :L2
  .line 292
    iget-object v2, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$600(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;
    move-result-object v2
    invoke-virtual { v2, v0 }, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->setCradleVerticalOffset(F)V
  .line 293
    iget-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$500(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->invalidateSelf()V
  :L2
  .line 295
    iget-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$2;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$500(Lcom/google/android/material/bottomappbar/BottomAppBar;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
  .line 296
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getVisibility()I
    move-result v2
    if-nez v2, :L3
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getScaleY()F
    move-result v1
  :L3
  .line 295
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setInterpolation(F)V
    return-void
.end method
