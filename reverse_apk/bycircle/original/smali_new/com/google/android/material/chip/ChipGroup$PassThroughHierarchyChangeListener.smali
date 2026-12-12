.class Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;
.super Ljava/lang/Object;
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;
.source "ChipGroup.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/chip/ChipGroup;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PassThroughHierarchyChangeListener"
.end annotation

.field private onHierarchyChangeListener:Landroid/view/ViewGroup$OnHierarchyChangeListener;

.field final synthetic this$0:Lcom/google/android/material/chip/ChipGroup;

.method private constructor <init>(Lcom/google/android/material/chip/ChipGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 517
    iput-object p1, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->this$0:Lcom/google/android/material/chip/ChipGroup;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/chip/ChipGroup;Lcom/google/android/material/chip/ChipGroup$1;)V
  .registers 3
  .line 517
    invoke-direct { p0, p1 }, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;-><init>(Lcom/google/android/material/chip/ChipGroup;)V
    return-void
.end method

.method static synthetic access$302(Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;Landroid/view/ViewGroup$OnHierarchyChangeListener;)Landroid/view/ViewGroup$OnHierarchyChangeListener;
  .registers 2
  .line 517
    iput-object p1, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->onHierarchyChangeListener:Landroid/view/ViewGroup$OnHierarchyChangeListener;
    return-object p1
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
  .registers 5
  .line 522
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->this$0:Lcom/google/android/material/chip/ChipGroup;
    if-ne p1, v0, :L1
    instance-of v0, p2, Lcom/google/android/material/chip/Chip;
    if-eqz v0, :L1
  .line 523
    invoke-virtual { p2 }, Landroid/view/View;->getId()I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 526
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v0
  .line 527
    invoke-virtual { p2, v0 }, Landroid/view/View;->setId(I)V
  :L0
  .line 529
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->this$0:Lcom/google/android/material/chip/ChipGroup;
    invoke-static { v0 }, Lcom/google/android/material/chip/ChipGroup;->access$200(Lcom/google/android/material/chip/ChipGroup;)Lcom/google/android/material/internal/CheckableGroup;
    move-result-object v0
    move-object v1, p2
    check-cast v1, Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/internal/CheckableGroup;->addCheckable(Lcom/google/android/material/internal/MaterialCheckable;)V
  :L1
  .line 532
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->onHierarchyChangeListener:Landroid/view/ViewGroup$OnHierarchyChangeListener;
    if-eqz v0, :L2
  .line 533
    invoke-interface { v0, p1, p2 }, Landroid/view/ViewGroup$OnHierarchyChangeListener;->onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
  :L2
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
  .registers 5
  .line 539
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->this$0:Lcom/google/android/material/chip/ChipGroup;
    if-ne p1, v0, :L0
    instance-of v1, p2, Lcom/google/android/material/chip/Chip;
    if-eqz v1, :L0
  .line 540
    invoke-static { v0 }, Lcom/google/android/material/chip/ChipGroup;->access$200(Lcom/google/android/material/chip/ChipGroup;)Lcom/google/android/material/internal/CheckableGroup;
    move-result-object v0
    move-object v1, p2
    check-cast v1, Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/internal/CheckableGroup;->removeCheckable(Lcom/google/android/material/internal/MaterialCheckable;)V
  :L0
  .line 543
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->onHierarchyChangeListener:Landroid/view/ViewGroup$OnHierarchyChangeListener;
    if-eqz v0, :L1
  .line 544
    invoke-interface { v0, p1, p2 }, Landroid/view/ViewGroup$OnHierarchyChangeListener;->onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
  :L1
    return-void
.end method
