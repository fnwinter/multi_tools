.class Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$ClassLoaderCreator;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$ClassLoaderCreator<",
    "Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1715
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
  .registers 4
  .line 1723
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    const/4 v1, 0
    invoke-direct { v0, p1, v1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    return-object v0
.end method

.method public createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
  .registers 4
  .line 1718
    new-instance p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    const/4 v0, 0
    invoke-direct { p2, p1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    return-object p2
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 2
  .line 1715
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
  .registers 3
  .line 1715
    invoke-virtual { p0, p1, p2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState$1;->createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
  .registers 2
  .line 1728
    new-array p1, p1, [Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
  .line 1715
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState$1;->newArray(I)[Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    move-result-object p1
    return-object p1
.end method
