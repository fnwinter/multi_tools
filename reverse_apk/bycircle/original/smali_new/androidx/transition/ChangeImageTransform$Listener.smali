.class Landroidx/transition/ChangeImageTransform$Listener;
.super Landroid/animation/AnimatorListenerAdapter;
.implements Landroidx/transition/Transition$TransitionListener;
.source "ChangeImageTransform.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/ChangeImageTransform;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Listener"
.end annotation

.field private final mEndMatrix:Landroid/graphics/Matrix;

.field private final mImageView:Landroid/widget/ImageView;

.field private mIsBeforeAnimator:Z

.field private final mStartMatrix:Landroid/graphics/Matrix;

.method constructor <init>(Landroid/widget/ImageView;Landroid/graphics/Matrix;Landroid/graphics/Matrix;)V
  .registers 5
  .line 267
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    const/4 v0, 1
  .line 265
    iput-boolean v0, p0, Landroidx/transition/ChangeImageTransform$Listener;->mIsBeforeAnimator:Z
  .line 268
    iput-object p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mImageView:Landroid/widget/ImageView;
  .line 269
    iput-object p2, p0, Landroidx/transition/ChangeImageTransform$Listener;->mStartMatrix:Landroid/graphics/Matrix;
  .line 270
    iput-object p3, p0, Landroidx/transition/ChangeImageTransform$Listener;->mEndMatrix:Landroid/graphics/Matrix;
    return-void
.end method

.method private restoreMatrix()V
  .registers 4
  .line 329
    iget-object v0, p0, Landroidx/transition/ChangeImageTransform$Listener;->mImageView:Landroid/widget/ImageView;
    sget v1, Landroidx/transition/R$id;->transition_image_transform:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Matrix;
    if-eqz v0, :L0
  .line 331
    iget-object v1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mImageView:Landroid/widget/ImageView;
    invoke-static { v1, v0 }, Landroidx/transition/ImageViewUtils;->animateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
  .line 332
    iget-object v0, p0, Landroidx/transition/ChangeImageTransform$Listener;->mImageView:Landroid/widget/ImageView;
    sget v1, Landroidx/transition/R$id;->transition_image_transform:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V
  :L0
    return-void
.end method

.method private saveMatrix(Landroid/graphics/Matrix;)V
  .registers 4
  .line 337
    iget-object v0, p0, Landroidx/transition/ChangeImageTransform$Listener;->mImageView:Landroid/widget/ImageView;
    sget v1, Landroidx/transition/R$id;->transition_image_transform:I
    invoke-virtual { v0, v1, p1 }, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V
  .line 338
    iget-object p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mImageView:Landroid/widget/ImageView;
    iget-object v0, p0, Landroidx/transition/ChangeImageTransform$Listener;->mEndMatrix:Landroid/graphics/Matrix;
    invoke-static { p1, v0 }, Landroidx/transition/ImageViewUtils;->animateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 2
    const/4 p1, 0
  .line 314
    iput-boolean p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mIsBeforeAnimator:Z
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;Z)V
  .registers 3
  .line 309
    iput-boolean p2, p0, Landroidx/transition/ChangeImageTransform$Listener;->mIsBeforeAnimator:Z
    return-void
.end method

.method public onAnimationPause(Landroid/animation/Animator;)V
  .registers 2
  .line 319
    check-cast p1, Landroid/animation/ObjectAnimator;
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/graphics/Matrix;
  .line 320
    invoke-direct { p0, p1 }, Landroidx/transition/ChangeImageTransform$Listener;->saveMatrix(Landroid/graphics/Matrix;)V
    return-void
.end method

.method public onAnimationResume(Landroid/animation/Animator;)V
  .registers 2
  .line 325
    invoke-direct { p0 }, Landroidx/transition/ChangeImageTransform$Listener;->restoreMatrix()V
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 2
    const/4 p1, 0
  .line 304
    iput-boolean p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mIsBeforeAnimator:Z
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;Z)V
  .registers 3
    const/4 p1, 0
  .line 299
    iput-boolean p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mIsBeforeAnimator:Z
    return-void
.end method

.method public onTransitionCancel(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionEnd(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionPause(Landroidx/transition/Transition;)V
  .registers 2
  .line 287
    iget-boolean p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mIsBeforeAnimator:Z
    if-eqz p1, :L0
  .line 288
    iget-object p1, p0, Landroidx/transition/ChangeImageTransform$Listener;->mStartMatrix:Landroid/graphics/Matrix;
    invoke-direct { p0, p1 }, Landroidx/transition/ChangeImageTransform$Listener;->saveMatrix(Landroid/graphics/Matrix;)V
  :L0
    return-void
.end method

.method public onTransitionResume(Landroidx/transition/Transition;)V
  .registers 2
  .line 294
    invoke-direct { p0 }, Landroidx/transition/ChangeImageTransform$Listener;->restoreMatrix()V
    return-void
.end method

.method public onTransitionStart(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method
