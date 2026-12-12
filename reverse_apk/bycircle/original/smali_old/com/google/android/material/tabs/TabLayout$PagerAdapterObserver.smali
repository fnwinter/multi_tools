.class Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;
.super Landroid/database/DataSetObserver;
.source "TabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PagerAdapterObserver"
.end annotation

.field final synthetic this$0:Lcom/google/android/material/tabs/TabLayout;

.method constructor <init>(Lcom/google/android/material/tabs/TabLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 3583
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-direct { p0 }, Landroid/database/DataSetObserver;-><init>()V
    return-void
.end method

.method public onChanged()V
  .registers 2
  .line 3587
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->populateFromPagerAdapter()V
    return-void
.end method

.method public onInvalidated()V
  .registers 2
  .line 3592
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->populateFromPagerAdapter()V
    return-void
.end method
