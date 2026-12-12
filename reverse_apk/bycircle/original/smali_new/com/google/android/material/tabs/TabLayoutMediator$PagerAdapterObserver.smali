.class Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "TabLayoutMediator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayoutMediator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PagerAdapterObserver"
.end annotation

.field final synthetic this$0:Lcom/google/android/material/tabs/TabLayoutMediator;

.method constructor <init>(Lcom/google/android/material/tabs/TabLayoutMediator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 292
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V
    return-void
.end method

.method public onChanged()V
  .registers 2
  .line 296
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayoutMediator;->populateTabsFromPagerAdapter()V
    return-void
.end method

.method public onItemRangeChanged(II)V
  .registers 3
  .line 301
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayoutMediator;->populateTabsFromPagerAdapter()V
    return-void
.end method

.method public onItemRangeChanged(IILjava/lang/Object;)V
  .registers 4
  .line 306
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayoutMediator;->populateTabsFromPagerAdapter()V
    return-void
.end method

.method public onItemRangeInserted(II)V
  .registers 3
  .line 311
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayoutMediator;->populateTabsFromPagerAdapter()V
    return-void
.end method

.method public onItemRangeMoved(III)V
  .registers 4
  .line 321
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayoutMediator;->populateTabsFromPagerAdapter()V
    return-void
.end method

.method public onItemRangeRemoved(II)V
  .registers 3
  .line 316
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayoutMediator$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayoutMediator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayoutMediator;->populateTabsFromPagerAdapter()V
    return-void
.end method
