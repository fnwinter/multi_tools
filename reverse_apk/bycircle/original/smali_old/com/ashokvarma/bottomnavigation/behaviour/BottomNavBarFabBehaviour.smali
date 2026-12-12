.class public Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
.source "BottomNavBarFabBehaviour.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
    "Lcom/google/android/material/floatingactionbutton/FloatingActionButton;",
    ">;"
  }
.end annotation

.field final static FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field mFabTranslationYAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;

.method static constructor <clinit>()V
  .registers 1
  .line 29
    new-instance v0, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v0 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    sput-object v0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>()V
    return-void
.end method

.method private ensureOrCancelAnimator(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
  .registers 4
  .line 168
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->mFabTranslationYAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    if-nez v0, :L0
  .line 169
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->mFabTranslationYAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    const-wide/16 v0, 400
  .line 170
    invoke-virtual { p1, v0, v1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 171
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->mFabTranslationYAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    sget-object v0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;
    invoke-virtual { p1, v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setInterpolator(Landroid/view/animation/Interpolator;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    goto :L1
  :L0
  .line 173
    invoke-virtual { v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V
  :L1
    return-void
.end method

.method private getFabTranslationYForBottomNavigationBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)[F
  .registers 9
  .line 130
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependencies(Landroid/view/View;)Ljava/util/List;
    move-result-object p1
  .line 131
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    const/4 v0, 0
    const/4 v1, 0
    move v2, v0
    move v3, v1
  :L0
    if-ge v3, p2, :L2
  .line 132
    invoke-interface { p1, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/view/View;
  .line 133
    instance-of v5, v4, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    if-eqz v5, :L1
  .line 134
    invoke-virtual { v4 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
  .line 136
    invoke-static { v4 }, Landroidx/core/view/ViewCompat;->getTranslationY(Landroid/view/View;)F
    move-result v4
    sub-float/2addr v4, v2
  .line 135
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    const/4 p1, 2
  .line 139
    new-array p1, p1, [F
    aput v0, p1, v1
    const/4 p2, 1
    aput v2, p1, p2
    return-object p1
.end method

.method private getFabTranslationYForSnackBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)F
  .registers 9
  .line 147
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependencies(Landroid/view/View;)Ljava/util/List;
    move-result-object v0
  .line 148
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 0
    const/4 v3, 0
  :L0
    if-ge v3, v1, :L2
  .line 149
    invoke-interface { v0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/view/View;
  .line 150
    instance-of v5, v4, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
    if-eqz v5, :L1
    invoke-virtual { p1, p2, v4 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->doViewsOverlap(Landroid/view/View;Landroid/view/View;)Z
    move-result v5
    if-eqz v5, :L1
  .line 152
    invoke-static { v4 }, Landroidx/core/view/ViewCompat;->getTranslationY(Landroid/view/View;)F
    move-result v5
    invoke-virtual { v4 }, Landroid/view/View;->getHeight()I
    move-result v4
    int-to-float v4, v4
    sub-float/2addr v5, v4
  .line 151
    invoke-static { v2, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    return v2
.end method

.method private isDependent(Landroid/view/View;)Z
  .registers 3
  .line 76
    instance-of v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
    if-nez v0, :L1
    instance-of p1, p1, Lcom/google/android/material/snackbar/Snackbar$SnackbarLayout;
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

.method private updateFabTranslationForBottomNavigationBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)V
  .registers 6
  .line 85
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->getFabTranslationYForSnackBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)F
    move-result p3
  .line 86
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->getFabTranslationYForBottomNavigationBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)[F
    move-result-object p1
    const/4 v0, 0
  .line 87
    aget v0, p1, v0
    const/4 v1, 1
  .line 88
    aget p1, p1, v1
    cmpl-float p1, p3, v0
    if-ltz p1, :L0
    move p3, v0
  :L0
  .line 106
    invoke-static { p2 }, Landroidx/core/view/ViewCompat;->getTranslationY(Landroid/view/View;)F
    move-result p1
  .line 109
    invoke-direct { p0, p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->ensureOrCancelAnimator(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
  .line 112
    invoke-virtual { p2 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->isShown()Z
    move-result v0
    if-eqz v0, :L1
    sub-float/2addr p1, p3
  .line 113
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    invoke-virtual { p2 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getHeight()I
    move-result v0
    int-to-float v0, v0
    const v1, 1059766403
    mul-float/2addr v0, v1
    cmpl-float p1, p1, v0
    if-lez p1, :L1
  .line 115
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->mFabTranslationYAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    invoke-virtual { p1, p3 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->translationY(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
    goto :L2
  :L1
  .line 118
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->setTranslationY(Landroid/view/View;F)V
  :L2
    return-void
.end method

.method public bridge synthetic layoutDependsOn(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
  .registers 4
  .line 23
    check-cast p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->layoutDependsOn(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)Z
    move-result p1
    return p1
.end method

.method public layoutDependsOn(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)Z
  .registers 5
  .line 44
    invoke-direct { p0, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->isDependent(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L1
    invoke-super { p0, p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->layoutDependsOn(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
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

.method public bridge synthetic onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
  .registers 4
  .line 23
    check-cast p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)Z
    move-result p1
    return p1
.end method

.method public onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)Z
  .registers 5
  .line 59
    invoke-direct { p0, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->isDependent(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 60
    invoke-direct { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->updateFabTranslationForBottomNavigationBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)V
    const/4 p1, 0
    return p1
  :L0
  .line 64
    invoke-super { p0, p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic onDependentViewRemoved(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .line 23
    check-cast p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->onDependentViewRemoved(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)V
    return-void
.end method

.method public onDependentViewRemoved(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)V
  .registers 5
  .line 70
    invoke-direct { p0, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->isDependent(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 71
    invoke-direct { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->updateFabTranslationForBottomNavigationBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)V
  :L0
    return-void
.end method

.method public bridge synthetic onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .registers 4
  .line 23
    check-cast p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;I)Z
    move-result p1
    return p1
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;I)Z
  .registers 5
  .line 50
    invoke-virtual { p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onLayoutChild(Landroid/view/View;I)V
    const/4 v0, 0
  .line 52
    invoke-direct { p0, p1, p2, v0 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;->updateFabTranslationForBottomNavigationBar(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)V
  .line 54
    invoke-super { p0, p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    move-result p1
    return p1
.end method
