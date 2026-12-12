.class Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;
.super Landroidx/viewpager2/widget/ViewPager2$AccessibilityProvider;
.source "ViewPager2.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager2/widget/ViewPager2;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "PageAwareAccessibilityProvider"
.end annotation

.field private final mActionPageBackward:Landroidx/core/view/accessibility/AccessibilityViewCommand;

.field private final mActionPageForward:Landroidx/core/view/accessibility/AccessibilityViewCommand;

.field private mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

.field final synthetic this$0:Landroidx/viewpager2/widget/ViewPager2;

.method constructor <init>(Landroidx/viewpager2/widget/ViewPager2;)V
  .registers 3
  .line 1328
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Landroidx/viewpager2/widget/ViewPager2$AccessibilityProvider;-><init>(Landroidx/viewpager2/widget/ViewPager2;Landroidx/viewpager2/widget/ViewPager2$1;)V
  .line 1329
    new-instance p1, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider$1;
    invoke-direct { p1, p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider$1;-><init>(Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;)V
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mActionPageForward:Landroidx/core/view/accessibility/AccessibilityViewCommand;
  .line 1340
    new-instance p1, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider$2;
    invoke-direct { p1, p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider$2;-><init>(Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;)V
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mActionPageBackward:Landroidx/core/view/accessibility/AccessibilityViewCommand;
    return-void
.end method

.method private addCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 5
  .line 1539
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L1
  .line 1540
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getOrientation()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :L0
  .line 1541
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    move v2, v1
    goto :L2
  :L0
  .line 1543
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    move v2, v0
    move v0, v1
    goto :L2
  :L1
    move v0, v1
    move v2, v0
  :L2
  .line 1546
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 1548
    invoke-static { v0, v2, v1, v1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;->obtain(IIZI)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;
    move-result-object v0
  .line 1551
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionInfo(Ljava/lang/Object;)V
    return-void
.end method

.method private addScrollActions(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 5
  .line 1555
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 1559
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    if-eqz v0, :L4
  .line 1560
    iget-object v1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v1 }, Landroidx/viewpager2/widget/ViewPager2;->isUserInputEnabled()Z
    move-result v1
    if-nez v1, :L1
    goto :L4
  :L1
  .line 1563
    iget-object v1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget v1, v1, Landroidx/viewpager2/widget/ViewPager2;->mCurrentItem:I
    if-lez v1, :L2
    const/16 v1, 8192
  .line 1564
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L2
  .line 1566
    iget-object v1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget v1, v1, Landroidx/viewpager2/widget/ViewPager2;->mCurrentItem:I
    const/4 v2, 1
    sub-int/2addr v0, v2
    if-ge v1, v0, :L3
    const/16 v0, 4096
  .line 1567
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L3
  .line 1569
    invoke-virtual { p1, v2 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V
  :L4
    return-void
.end method

.method public handlesGetAccessibilityClassName()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public handlesPerformAccessibilityAction(ILandroid/os/Bundle;)Z
  .registers 3
    const/16 p2, 8192
    if-eq p1, p2, :L1
    const/16 p2, 4096
    if-ne p1, p2, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public onAttachAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 1393
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->updatePageAccessibilityActions()V
    if-eqz p1, :L0
  .line 1395
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  :L0
    return-void
.end method

.method public onDetachAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;)V"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 1402
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  :L0
    return-void
.end method

.method public onGetAccessibilityClassName()Ljava/lang/String;
  .registers 2
  .line 1380
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->handlesGetAccessibilityClassName()Z
    move-result v0
    if-eqz v0, :L0
  .line 1383
    const-string v0, "androidx.viewpager.widget.ViewPager"
    return-object v0
  :L0
  .line 1381
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
.end method

.method public onInitialize(Landroidx/viewpager2/widget/CompositeOnPageChangeCallback;Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
    const/4 p1, 2
  .line 1356
    invoke-static { p2, p1 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  .line 1359
    new-instance p1, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider$3;
    invoke-direct { p1, p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider$3;-><init>(Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;)V
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
  .line 1366
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I
    move-result p1
    if-nez p1, :L0
  .line 1368
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    const/4 p2, 1
    invoke-static { p1, p2 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  :L0
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 2
  .line 1431
    invoke-direct { p0, p1 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->addCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 1433
    invoke-direct { p0, p1 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->addScrollActions(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    return-void
.end method

.method public onPerformAccessibilityAction(ILandroid/os/Bundle;)Z
  .registers 4
  .line 1445
    invoke-virtual { p0, p1, p2 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->handlesPerformAccessibilityAction(ILandroid/os/Bundle;)Z
    move-result p2
    if-eqz p2, :L2
    const/16 p2, 8192
    const/4 v0, 1
    if-ne p1, p2, :L0
  .line 1449
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
  .line 1450
    invoke-virtual { p1 }, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I
    move-result p1
    sub-int/2addr p1, v0
    goto :L1
  :L0
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
  .line 1451
    invoke-virtual { p1 }, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I
    move-result p1
    add-int/2addr p1, v0
  :L1
  .line 1452
    invoke-virtual { p0, p1 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->setCurrentItemFromAccessibilityCommand(I)V
    return v0
  :L2
  .line 1446
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1 }, Ljava/lang/IllegalStateException;-><init>()V
    throw p1
.end method

.method public onRestorePendingState()V
  .registers 1
  .line 1388
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->updatePageAccessibilityActions()V
    return-void
.end method

.method public onRvInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .line 1458
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setSource(Landroid/view/View;)V
  .line 1459
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->onGetAccessibilityClassName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onSetLayoutDirection()V
  .registers 1
  .line 1426
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->updatePageAccessibilityActions()V
    return-void
.end method

.method public onSetNewCurrentItem()V
  .registers 1
  .line 1413
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->updatePageAccessibilityActions()V
    return-void
.end method

.method public onSetOrientation()V
  .registers 1
  .line 1408
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->updatePageAccessibilityActions()V
    return-void
.end method

.method public onSetUserInputEnabled()V
  .registers 1
  .line 1418
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->updatePageAccessibilityActions()V
    return-void
.end method

.method setCurrentItemFromAccessibilityCommand(I)V
  .registers 4
  .line 1468
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->isUserInputEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 1469
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    const/4 v1, 1
    invoke-virtual { v0, p1, v1 }, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItemInternal(IZ)V
  :L0
    return-void
.end method

.method updatePageAccessibilityActions()V
  .registers 9
  .line 1478
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    const v1, 16908360
  .line 1489
    invoke-static { v0, v1 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
    const v2, 16908361
  .line 1490
    invoke-static { v0, v2 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
    const v3, 16908358
  .line 1491
    invoke-static { v0, v3 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
    const v4, 16908359
  .line 1492
    invoke-static { v0, v4 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
  .line 1494
    iget-object v5, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v5 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v5
    if-nez v5, :L0
    return-void
  :L0
  .line 1498
    iget-object v5, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v5 }, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v5
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v5
    if-nez v5, :L1
    return-void
  :L1
  .line 1503
    iget-object v6, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v6 }, Landroidx/viewpager2/widget/ViewPager2;->isUserInputEnabled()Z
    move-result v6
    if-nez v6, :L2
    return-void
  :L2
  .line 1507
    iget-object v6, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v6 }, Landroidx/viewpager2/widget/ViewPager2;->getOrientation()I
    move-result v6
    const/4 v7, 0
    if-nez v6, :L7
  .line 1508
    iget-object v3, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v3 }, Landroidx/viewpager2/widget/ViewPager2;->isRtl()Z
    move-result v3
    if-eqz v3, :L3
    move v4, v1
    goto :L4
  :L3
    move v4, v2
  :L4
    if-eqz v3, :L5
    move v1, v2
  :L5
  .line 1512
    iget-object v2, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget v2, v2, Landroidx/viewpager2/widget/ViewPager2;->mCurrentItem:I
    add-int/lit8 v5, v5, -1
    if-ge v2, v5, :L6
  .line 1513
    new-instance v2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { v2, v4, v7 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;-><init>(ILjava/lang/CharSequence;)V
    iget-object v3, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mActionPageForward:Landroidx/core/view/accessibility/AccessibilityViewCommand;
    invoke-static { v0, v2, v7, v3 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
  :L6
  .line 1517
    iget-object v2, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget v2, v2, Landroidx/viewpager2/widget/ViewPager2;->mCurrentItem:I
    if-lez v2, :L9
  .line 1518
    new-instance v2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { v2, v1, v7 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;-><init>(ILjava/lang/CharSequence;)V
    iget-object v1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mActionPageBackward:Landroidx/core/view/accessibility/AccessibilityViewCommand;
    invoke-static { v0, v2, v7, v1 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
    goto :L9
  :L7
  .line 1523
    iget-object v1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget v1, v1, Landroidx/viewpager2/widget/ViewPager2;->mCurrentItem:I
    add-int/lit8 v5, v5, -1
    if-ge v1, v5, :L8
  .line 1524
    new-instance v1, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { v1, v4, v7 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;-><init>(ILjava/lang/CharSequence;)V
    iget-object v2, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mActionPageForward:Landroidx/core/view/accessibility/AccessibilityViewCommand;
    invoke-static { v0, v1, v7, v2 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
  :L8
  .line 1528
    iget-object v1, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    iget v1, v1, Landroidx/viewpager2/widget/ViewPager2;->mCurrentItem:I
    if-lez v1, :L9
  .line 1529
    new-instance v1, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { v1, v3, v7 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;-><init>(ILjava/lang/CharSequence;)V
    iget-object v2, p0, Landroidx/viewpager2/widget/ViewPager2$PageAwareAccessibilityProvider;->mActionPageBackward:Landroidx/core/view/accessibility/AccessibilityViewCommand;
    invoke-static { v0, v1, v7, v2 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
  :L9
    return-void
.end method
