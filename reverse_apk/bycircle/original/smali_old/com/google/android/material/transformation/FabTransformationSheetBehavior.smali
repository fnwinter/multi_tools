.class public Lcom/google/android/material/transformation/FabTransformationSheetBehavior;
.super Lcom/google/android/material/transformation/FabTransformationBehavior;
.source "FabTransformationSheetBehavior.java"

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field private importantForAccessibilityMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/view/View;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 51
    invoke-direct { p0 }, Lcom/google/android/material/transformation/FabTransformationBehavior;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 54
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/transformation/FabTransformationBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private updateImportantForAccessibility(Landroid/view/View;Z)V
  .registers 10
  .line 82
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 83
    instance-of v1, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-nez v1, :L0
    return-void
  :L0
  .line 87
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
  .line 88
    invoke-virtual { v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildCount()I
    move-result v1
    if-eqz p2, :L1
  .line 90
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2, v1 }, Ljava/util/HashMap;-><init>(I)V
    iput-object v2, p0, Lcom/google/android/material/transformation/FabTransformationSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
  :L1
    const/4 v2, 0
    move v3, v2
  :L2
    if-ge v3, v1, :L8
  .line 94
    invoke-virtual { v0, v3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 98
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    instance-of v5, v5, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v5, :L3
  .line 99
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    check-cast v5, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    invoke-virtual { v5 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object v5
    instance-of v5, v5, Lcom/google/android/material/transformation/FabTransformationScrimBehavior;
    if-eqz v5, :L3
    const/4 v5, 1
    goto :L4
  :L3
    move v5, v2
  :L4
    if-eq v4, p1, :L7
    if-eqz v5, :L5
    goto :L7
  :L5
    if-nez p2, :L6
  .line 106
    iget-object v5, p0, Lcom/google/android/material/transformation/FabTransformationSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    if-eqz v5, :L7
  .line 107
    invoke-interface { v5, v4 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L7
  .line 109
    iget-object v5, p0, Lcom/google/android/material/transformation/FabTransformationSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    invoke-interface { v5, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/view/View;->setImportantForAccessibility(I)V
    goto :L7
  :L6
  .line 113
    iget-object v5, p0, Lcom/google/android/material/transformation/FabTransformationSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    invoke-virtual { v4 }, Landroid/view/View;->getImportantForAccessibility()I
    move-result v6
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-interface { v5, v4, v6 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v5, 4
  .line 115
    invoke-virtual { v4, v5 }, Landroid/view/View;->setImportantForAccessibility(I)V
  :L7
    add-int/lit8 v3, v3, 1
    goto :L2
  :L8
    if-nez p2, :L9
    const/4 p1, 0
  .line 120
    iput-object p1, p0, Lcom/google/android/material/transformation/FabTransformationSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
  :L9
    return-void
.end method

.method protected onCreateMotionSpec(Landroid/content/Context;Z)Lcom/google/android/material/transformation/FabTransformationBehavior$FabTransformationSpec;
  .registers 5
    if-eqz p2, :L0
  .line 62
    sget p2, Lcom/google/android/material/R$animator;->mtrl_fab_transformation_sheet_expand_spec:I
    goto :L1
  :L0
  .line 64
    sget p2, Lcom/google/android/material/R$animator;->mtrl_fab_transformation_sheet_collapse_spec:I
  :L1
  .line 67
    new-instance v0, Lcom/google/android/material/transformation/FabTransformationBehavior$FabTransformationSpec;
    invoke-direct { v0 }, Lcom/google/android/material/transformation/FabTransformationBehavior$FabTransformationSpec;-><init>()V
  .line 68
    invoke-static { p1, p2 }, Lcom/google/android/material/animation/MotionSpec;->createFromResource(Landroid/content/Context;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object p1
    iput-object p1, v0, Lcom/google/android/material/transformation/FabTransformationBehavior$FabTransformationSpec;->timings:Lcom/google/android/material/animation/MotionSpec;
  .line 69
    new-instance p1, Lcom/google/android/material/animation/Positioning;
    const/16 p2, 17
    const/4 v1, 0
    invoke-direct { p1, p2, v1, v1 }, Lcom/google/android/material/animation/Positioning;-><init>(IFF)V
    iput-object p1, v0, Lcom/google/android/material/transformation/FabTransformationBehavior$FabTransformationSpec;->positioning:Lcom/google/android/material/animation/Positioning;
    return-object v0
.end method

.method protected onExpandedStateChange(Landroid/view/View;Landroid/view/View;ZZ)Z
  .registers 5
  .line 77
    invoke-direct { p0, p2, p3 }, Lcom/google/android/material/transformation/FabTransformationSheetBehavior;->updateImportantForAccessibility(Landroid/view/View;Z)V
  .line 78
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/google/android/material/transformation/FabTransformationBehavior;->onExpandedStateChange(Landroid/view/View;Landroid/view/View;ZZ)Z
    move-result p1
    return p1
.end method
