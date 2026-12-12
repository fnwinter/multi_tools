.class public Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;
.super Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;
.source "BottomVerticalScrollBehavior.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<V:",
    "Landroid/view/View;",
    ">",
    "Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior<",
    "TV;>;"
  }
.end annotation

.field private final static INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private mBottomNavHeight:I

.field private mViewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 25
    new-instance v0, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v0 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    sput-object v0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->INTERPOLATOR:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;-><init>()V
    return-void
.end method

.method static synthetic access$002(Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;I)I
  .registers 2
  .line 24
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->mBottomNavHeight:I
    return p1
.end method

.method private getSnackBarInstance(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;)",
      "Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;"
    }
  .end annotation
  .registers 6
  .line 84
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependencies(Landroid/view/View;)Ljava/util/List;
    move-result-object p1
  .line 85
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    const/4 v0, 0
  :L0
    if-ge v0, p2, :L2
  .line 86
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 87
    instance-of v2, v1, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    if-eqz v2, :L1
  .line 88
    check-cast v1, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    return-object v1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method private handleDirection(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;I)V"
    }
  .end annotation
  .registers 6
  .line 122
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->mViewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    if-eqz v0, :L1
  .line 123
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->isAutoHideEnabled()Z
    move-result v1
    if-eqz v1, :L1
    const/4 v1, -1
    if-ne p3, v1, :L0
  .line 124
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->isHidden()Z
    move-result v1
    if-eqz v1, :L0
  .line 125
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->getSnackBarInstance(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    move-result-object p3
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->mBottomNavHeight:I
    neg-int v1, v1
    int-to-float v1, v1
    invoke-direct { p0, p1, p2, p3, v1 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;F)V
  .line 126
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->show()V
    goto :L1
  :L0
    const/4 v1, 1
    if-ne p3, v1, :L1
  .line 127
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->isHidden()Z
    move-result p3
    if-nez p3, :L1
  .line 128
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->getSnackBarInstance(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    move-result-object p3
    const/4 v1, 0
    invoke-direct { p0, p1, p2, p3, v1 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;F)V
  .line 129
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->hide()V
  :L1
    return-void
.end method

.method private isDependent(Landroid/view/View;)Z
  .registers 2
  .line 60
    instance-of p1, p1, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    return p1
.end method

.method private updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      ")V"
    }
  .end annotation
  .registers 6
  .line 74
    invoke-static { p2 }, Landroidx/core/view/ViewCompat;->getTranslationY(Landroid/view/View;)F
    move-result v0
    invoke-virtual { p2 }, Landroid/view/View;->getHeight()I
    move-result v1
    int-to-float v1, v1
    sub-float/2addr v0, v1
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;F)V
    return-void
.end method

.method private updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;F)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "F)V"
    }
  .end annotation
  .registers 5
    if-eqz p3, :L0
  .line 78
    instance-of p1, p3, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    if-eqz p1, :L0
  .line 79
    invoke-static { p3 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    sget-object p2, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->INTERPOLATOR:Landroid/view/animation/Interpolator;
    invoke-virtual { p1, p2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setInterpolator(Landroid/view/animation/Interpolator;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    const-wide/16 p2, 80
    invoke-virtual { p1, p2, p3 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    const-wide/16 p2, 0
    invoke-virtual { p1, p2, p3 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setStartDelay(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    invoke-virtual { p1, p4 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->translationY(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
  :L0
    return-void
.end method

.method public layoutDependsOn(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      ")Z"
    }
  .end annotation
  .registers 5
  .line 56
    invoke-direct { p0, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->isDependent(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L1
    invoke-super { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->layoutDependsOn(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      ")Z"
    }
  .end annotation
  .registers 5
  .line 65
    invoke-direct { p0, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->isDependent(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 66
    invoke-direct { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)V
    const/4 p1, 0
    return p1
  :L0
  .line 70
    invoke-super { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
    move-result p1
    return p1
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;I)Z"
    }
  .end annotation
  .registers 6
  .line 35
    invoke-virtual { p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onLayoutChild(Landroid/view/View;I)V
  .line 36
    instance-of v0, p2, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    if-eqz v0, :L0
  .line 37
    new-instance v0, Ljava/lang/ref/WeakReference;
    move-object v1, p2
    check-cast v1, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    invoke-direct { v0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->mViewRef:Ljava/lang/ref/WeakReference;
  :L0
  .line 40
    new-instance v0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior$1;
    invoke-direct { v0, p0, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior$1;-><init>(Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;Landroid/view/View;)V
    invoke-virtual { p2, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  .line 46
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->getSnackBarInstance(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    move-result-object v0
    invoke-direct { p0, p1, p2, v0 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->updateSnackBarPosition(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)V
  .line 48
    invoke-super { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    move-result p1
    return p1
.end method

.method protected onNestedDirectionFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FFZI)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "FFZI)Z"
    }
  .end annotation
  .registers 8
    return p6
.end method

.method public onNestedVerticalPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "II[II)V"
    }
  .end annotation
  .registers 8
    return-void
.end method

.method public onNestedVerticalScrollConsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;III)V"
    }
  .end annotation
  .registers 6
  .line 118
    invoke-direct { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;->handleDirection(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
    return-void
.end method

.method public onNestedVerticalScrollUnconsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;III)V"
    }
  .end annotation
  .registers 6
    return-void
.end method
