.class final Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function0;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function0<",
    "Landroid/animation/ValueAnimator;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
    "Landroid/animation/ValueAnimator;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method public static synthetic $r8$lambda$lB1WqiL6YtObd75aTH6htKxKu_0(Lcom/angcyo/tablayout/DslTabLayout;Landroid/animation/ValueAnimator;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2;->invoke$lambda$1$lambda$0(Lcom/angcyo/tablayout/DslTabLayout;Landroid/animation/ValueAnimator;)V
    return-void
.end method

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 0
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method private final static invoke$lambda$1$lambda$0(Lcom/angcyo/tablayout/DslTabLayout;Landroid/animation/ValueAnimator;)V
  .registers 3
    const-string/jumbo v0, "this$0"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1886
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    const-string v0, "null cannot be cast to non-null type kotlin.Float"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabLayout;->_onAnimateValue(F)V
    return-void
.end method

.method public final invoke()Landroid/animation/ValueAnimator;
  .registers 5
  .line 1882
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
  .line 1883
    new-instance v2, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    check-cast v2, Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1884
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicatorAnimationDuration()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1885
    new-instance v2, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$$ExternalSyntheticLambda0;
    invoke-direct { v2, v1 }, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$$ExternalSyntheticLambda0;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 1888
    new-instance v2, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;
    invoke-direct { v2, v1 }, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v2, Landroid/animation/Animator$AnimatorListener;
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 1881
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2;->invoke()Landroid/animation/ValueAnimator;
    move-result-object v0
    return-object v0
.end method
