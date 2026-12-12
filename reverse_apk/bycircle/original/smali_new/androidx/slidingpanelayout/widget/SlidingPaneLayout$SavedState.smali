.class Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
.super Landroidx/customview/view/AbsSavedState;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field isOpen:Z

.field mLockMode:I

.method static constructor <clinit>()V
  .registers 1
  .line 1715
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState$1;
    invoke-direct { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState$1;-><init>()V
    sput-object v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .registers 3
  .line 1703
    invoke-direct { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .line 1704
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    if-eqz p2, :L0
    const/4 p2, 1
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    iput-boolean p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->isOpen:Z
  .line 1705
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->mLockMode:I
    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
  .registers 2
  .line 1699
    invoke-direct { p0, p1 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 1710
    invoke-super { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 1711
    iget-boolean p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->isOpen:Z
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 1712
    iget p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->mLockMode:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
