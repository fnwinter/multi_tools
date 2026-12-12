.class Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Animation$AnimationListener;
.source "MaterialProgressDrawable.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->setupAnimators()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;

.field final synthetic val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;

.method constructor <init>(Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;)V
  .registers 3
  .line 419
    iput-object p1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iput-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
  .registers 2
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
  .registers 6
  .line 433
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->storeOriginals()V
  .line 434
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->goToNextColor()V
  .line 435
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    iget v1, v0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mEndTrim:F
    iput v1, v0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mStartTrim:F
  .line 436
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mFinishing:Z
    if-eqz v0, :L0
  .line 439
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mFinishing:Z
    const-wide/16 v2, 1332
  .line 440
    invoke-virtual { p1, v2, v3 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 441
    iget-object p1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    invoke-virtual { p1, v1 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->showArrow(Z)V
    goto :L1
  :L0
  .line 443
    iget-object p1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget v0, p1, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mRotationCount:F
    const/high16 v1, 16256
    add-float/2addr v0, v1
    const/high16 v1, 16544
    rem-float/2addr v0, v1
    iput v0, p1, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mRotationCount:F
  :L1
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
  .registers 3
  .line 423
    iget-object p1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$2;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    const/4 v0, 0
    iput v0, p1, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mRotationCount:F
    return-void
.end method
