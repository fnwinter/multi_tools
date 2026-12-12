.class Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;
.super Landroidx/customview/view/AbsSavedState;
.source "BottomAppBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomappbar/BottomAppBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field fabAlignmentMode:I

.field fabAttached:Z

.method static constructor <clinit>()V
  .registers 1
  .line 1516
    new-instance v0, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState$1;
    invoke-direct { v0 }, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState$1;-><init>()V
    sput-object v0, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .registers 3
  .line 1504
    invoke-direct { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .line 1505
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    iput p2, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;->fabAlignmentMode:I
  .line 1506
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    iput-boolean p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;->fabAttached:Z
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
  .registers 2
  .line 1500
    invoke-direct { p0, p1 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 1511
    invoke-super { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 1512
    iget p2, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;->fabAlignmentMode:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 1513
    iget-boolean p2, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$SavedState;->fabAttached:Z
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
