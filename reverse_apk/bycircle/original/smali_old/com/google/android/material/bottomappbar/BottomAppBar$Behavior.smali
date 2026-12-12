.class public Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;
.super Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;
.source "BottomAppBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomappbar/BottomAppBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Behavior"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior<",
    "Lcom/google/android/material/bottomappbar/BottomAppBar;",
    ">;"
  }
.end annotation

.field private final fabContentRect:Landroid/graphics/Rect;

.field private final fabLayoutListener:Landroid/view/View$OnLayoutChangeListener;

.field private originalBottomMargin:I

.field private viewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/google/android/material/bottomappbar/BottomAppBar;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 1400
    invoke-direct { p0 }, Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;-><init>()V
  .line 1326
    new-instance v0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior$1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior$1;-><init>(Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;)V
    iput-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->fabLayoutListener:Landroid/view/View$OnLayoutChangeListener;
  .line 1401
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->fabContentRect:Landroid/graphics/Rect;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 1405
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 1326
    new-instance p1, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior$1;-><init>(Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;)V
    iput-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->fabLayoutListener:Landroid/view/View$OnLayoutChangeListener;
  .line 1406
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->fabContentRect:Landroid/graphics/Rect;
    return-void
.end method

.method static synthetic access$2500(Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;)Ljava/lang/ref/WeakReference;
  .registers 1
  .line 1318
    iget-object p0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->viewRef:Ljava/lang/ref/WeakReference;
    return-object p0
.end method

.method static synthetic access$2600(Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;)Landroid/graphics/Rect;
  .registers 1
  .line 1318
    iget-object p0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->fabContentRect:Landroid/graphics/Rect;
    return-object p0
.end method

.method static synthetic access$2700(Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;)I
  .registers 1
  .line 1318
    iget p0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->originalBottomMargin:I
    return p0
.end method

.method public bridge synthetic onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 1318
    check-cast p2, Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/bottomappbar/BottomAppBar;I)Z
    move-result p1
    return p1
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/bottomappbar/BottomAppBar;I)Z
  .registers 7
  .line 1412
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->viewRef:Ljava/lang/ref/WeakReference;
  .line 1414
    invoke-static { p2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$3200(Lcom/google/android/material/bottomappbar/BottomAppBar;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L4
  .line 1415
    invoke-virtual { v0 }, Landroid/view/View;->isLaidOut()Z
    move-result v1
    if-nez v1, :L4
  .line 1418
    invoke-static { p2, v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$3300(Lcom/google/android/material/bottomappbar/BottomAppBar;Landroid/view/View;)V
  .line 1423
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 1424
    iget v1, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->bottomMargin:I
    iput v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->originalBottomMargin:I
  .line 1426
    instance-of v1, v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    if-eqz v1, :L3
  .line 1427
    move-object v1, v0
    check-cast v1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
  .line 1428
    invoke-static { p2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$400(Lcom/google/android/material/bottomappbar/BottomAppBar;)I
    move-result v2
    if-nez v2, :L0
    invoke-static { p2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$3400(Lcom/google/android/material/bottomappbar/BottomAppBar;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v2, 0
  .line 1429
    invoke-virtual { v1, v2 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setElevation(F)V
  .line 1430
    invoke-virtual { v1, v2 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setCompatElevation(F)V
  :L0
  .line 1436
    invoke-virtual { v1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getShowMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v2
    if-nez v2, :L1
  .line 1437
    sget v2, Lcom/google/android/material/R$animator;->mtrl_fab_show_motion_spec:I
    invoke-virtual { v1, v2 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setShowMotionSpecResource(I)V
  :L1
  .line 1439
    invoke-virtual { v1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getHideMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v2
    if-nez v2, :L2
  .line 1440
    sget v2, Lcom/google/android/material/R$animator;->mtrl_fab_hide_motion_spec:I
    invoke-virtual { v1, v2 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setHideMotionSpecResource(I)V
  :L2
  .line 1444
    invoke-static { p2, v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$3500(Lcom/google/android/material/bottomappbar/BottomAppBar;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
  :L3
  .line 1447
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->fabLayoutListener:Landroid/view/View$OnLayoutChangeListener;
    invoke-virtual { v0, v1 }, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 1450
    invoke-static { p2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1400(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
  :L4
  .line 1454
    invoke-virtual { p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onLayoutChild(Landroid/view/View;I)V
  .line 1455
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;II)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 7
  .line 1318
    check-cast p2, Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-virtual/range { p0 .. p6 }, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;->onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/bottomappbar/BottomAppBar;Landroid/view/View;Landroid/view/View;II)Z
    move-result p1
    return p1
.end method

.method public onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/bottomappbar/BottomAppBar;Landroid/view/View;Landroid/view/View;II)Z
  .registers 8
  .line 1467
    invoke-virtual { p2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->getHideOnScroll()Z
    move-result v0
    if-eqz v0, :L0
  .line 1468
    invoke-super/range { p0 .. p6 }, Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;->onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method
