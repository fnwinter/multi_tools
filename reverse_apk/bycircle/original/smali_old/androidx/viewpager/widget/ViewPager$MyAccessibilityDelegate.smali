.class Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;
.super Landroidx/core/view/AccessibilityDelegateCompat;
.source "ViewPager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager/widget/ViewPager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "MyAccessibilityDelegate"
.end annotation

.field final synthetic this$0:Landroidx/viewpager/widget/ViewPager;

.method constructor <init>(Landroidx/viewpager/widget/ViewPager;)V
  .registers 2
  .line 3037
    iput-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    invoke-direct { p0 }, Landroidx/core/view/AccessibilityDelegateCompat;-><init>()V
    return-void
.end method

.method private canScroll()Z
  .registers 3
  .line 3087
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget-object v0, v0, Landroidx/viewpager/widget/ViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget-object v0, v0, Landroidx/viewpager/widget/ViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { v0 }, Landroidx/viewpager/widget/PagerAdapter;->getCount()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 4
  .line 3041
    invoke-super { p0, p1, p2 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
  .line 3042
    const-class p1, Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
  .line 3043
    invoke-direct { p0 }, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->canScroll()Z
    move-result p1
    invoke-virtual { p2, p1 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V
  .line 3044
    invoke-virtual { p2 }, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I
    move-result p1
    const/16 v0, 4096
    if-ne p1, v0, :L0
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget-object p1, p1, Landroidx/viewpager/widget/ViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;
    if-eqz p1, :L0
  .line 3045
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget-object p1, p1, Landroidx/viewpager/widget/ViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { p1 }, Landroidx/viewpager/widget/PagerAdapter;->getCount()I
    move-result p1
    invoke-virtual { p2, p1 }, Landroid/view/accessibility/AccessibilityEvent;->setItemCount(I)V
  .line 3046
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget p1, p1, Landroidx/viewpager/widget/ViewPager;->mCurItem:I
    invoke-virtual { p2, p1 }, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V
  .line 3047
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget p1, p1, Landroidx/viewpager/widget/ViewPager;->mCurItem:I
    invoke-virtual { p2, p1 }, Landroid/view/accessibility/AccessibilityEvent;->setToIndex(I)V
  :L0
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 4
  .line 3053
    invoke-super { p0, p1, p2 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .line 3054
    const-class p1, Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClassName(Ljava/lang/CharSequence;)V
  .line 3055
    invoke-direct { p0 }, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->canScroll()Z
    move-result p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setScrollable(Z)V
  .line 3056
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z
    move-result p1
    if-eqz p1, :L0
    const/16 p1, 4096
  .line 3057
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(I)V
  :L0
  .line 3059
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    const/4 v0, -1
    invoke-virtual { p1, v0 }, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z
    move-result p1
    if-eqz p1, :L1
    const/16 p1, 8192
  .line 3060
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(I)V
  :L1
    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
  .registers 5
  .line 3066
    invoke-super { p0, p1, p2, p3 }, Landroidx/core/view/AccessibilityDelegateCompat;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    move-result p1
    const/4 p3, 1
    if-eqz p1, :L0
    return p3
  :L0
    const/16 p1, 4096
    const/4 v0, 0
    if-eq p2, p1, :L3
    const/16 p1, 8192
    if-eq p2, p1, :L1
    return v0
  :L1
  .line 3077
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    const/4 p2, -1
    invoke-virtual { p1, p2 }, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z
    move-result p1
    if-eqz p1, :L2
  .line 3078
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget p2, p1, Landroidx/viewpager/widget/ViewPager;->mCurItem:I
    sub-int/2addr p2, p3
    invoke-virtual { p1, p2 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    return p3
  :L2
    return v0
  :L3
  .line 3071
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p1, p3 }, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z
    move-result p1
    if-eqz p1, :L4
  .line 3072
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager$MyAccessibilityDelegate;->this$0:Landroidx/viewpager/widget/ViewPager;
    iget p2, p1, Landroidx/viewpager/widget/ViewPager;->mCurItem:I
    add-int/2addr p2, p3
    invoke-virtual { p1, p2 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    return p3
  :L4
    return v0
.end method
