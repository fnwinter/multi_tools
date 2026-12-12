.class Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "TabLayoutMediator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayoutMediator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "TabLayoutOnPageChangeCallback"
.end annotation

.field private previousScrollState:I

.field private scrollState:I

.field private final tabLayoutRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/google/android/material/tabs/TabLayout;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/google/android/material/tabs/TabLayout;)V
  .registers 3
  .line 208
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V
  .line 209
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->tabLayoutRef:Ljava/lang/ref/WeakReference;
  .line 210
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->reset()V
    return-void
.end method

.method public onPageScrollStateChanged(I)V
  .registers 3
  .line 215
    iget v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->scrollState:I
    iput v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->previousScrollState:I
  .line 216
    iput p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->scrollState:I
  .line 217
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->tabLayoutRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/tabs/TabLayout;
    if-eqz p1, :L0
  .line 219
    iget v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->scrollState:I
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->updateViewPagerScrollState(I)V
  :L0
    return-void
.end method

.method public onPageScrolled(IFI)V
  .registers 10
  .line 225
    iget-object p3, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->tabLayoutRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p3 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p3
    move-object v0, p3
    check-cast v0, Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L6
  .line 229
    iget p3, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->scrollState:I
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 1
    if-ne p3, v2, :L1
    iget v4, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->previousScrollState:I
    if-ne v4, v3, :L0
    goto :L1
  :L0
    move v4, v1
    goto :L2
  :L1
    move v4, v3
  :L2
    if-ne p3, v2, :L4
  .line 234
    iget p3, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->previousScrollState:I
    if-eqz p3, :L3
    goto :L4
  :L3
    move p3, v1
    goto :L5
  :L4
    move p3, v3
  :L5
    const/4 v5, 0
    move v1, p1
    move v2, p2
    move v3, v4
    move v4, p3
  .line 236
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/tabs/TabLayout;->setScrollPosition(IFZZZ)V
  :L6
    return-void
.end method

.method public onPageSelected(I)V
  .registers 5
  .line 243
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->tabLayoutRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L3
  .line 245
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    if-eq v1, p1, :L3
  .line 246
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I
    move-result v1
    if-ge p1, v1, :L3
  .line 249
    iget v1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->scrollState:I
    if-eqz v1, :L1
    const/4 v2, 2
    if-ne v1, v2, :L0
    iget v1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->previousScrollState:I
    if-nez v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
    goto :L2
  :L1
    const/4 v1, 1
  :L2
  .line 253
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object p1
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/tabs/TabLayout;->selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;Z)V
  :L3
    return-void
.end method

.method reset()V
  .registers 2
    const/4 v0, 0
  .line 258
    iput v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->scrollState:I
    iput v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$TabLayoutOnPageChangeCallback;->previousScrollState:I
    return-void
.end method
