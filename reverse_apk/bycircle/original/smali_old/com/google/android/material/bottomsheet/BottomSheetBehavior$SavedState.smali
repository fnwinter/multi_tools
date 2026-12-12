.class public Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;
.super Landroidx/customview/view/AbsSavedState;
.source "BottomSheetBehavior.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 12
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field fitToContents:Z

.field hideable:Z

.field peekHeight:I

.field skipCollapsed:Z

.field final state:I

.method static constructor <clinit>()V
  .registers 1
  .line 2255
    new-instance v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState$1;
    invoke-direct { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState$1;-><init>()V
    sput-object v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
  .registers 3
    const/4 v0, 0
  .line 2209
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .registers 5
  .line 2213
    invoke-direct { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .line 2215
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    iput p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
  .line 2216
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    iput p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->peekHeight:I
  .line 2217
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    const/4 v0, 0
    const/4 v1, 1
    if-ne p2, v1, :L0
    move p2, v1
    goto :L1
  :L0
    move p2, v0
  :L1
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->fitToContents:Z
  .line 2218
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    if-ne p2, v1, :L2
    move p2, v1
    goto :L3
  :L2
    move p2, v0
  :L3
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->hideable:Z
  .line 2219
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    if-ne p1, v1, :L4
    move v0, v1
  :L4
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->skipCollapsed:Z
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 2241
    invoke-direct { p0, p1 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V
  .line 2242
    iput p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/Parcelable;",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 2223
    invoke-direct { p0, p1 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V
  .line 2224
    iget p1, p2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
  .line 2225
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1900(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->peekHeight:I
  .line 2226
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$1400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->fitToContents:Z
  .line 2227
    iget-boolean p1, p2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->hideable:Z
  .line 2228
    invoke-static { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->access$2000(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->skipCollapsed:Z
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 2247
    invoke-super { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 2248
    iget p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 2249
    iget p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->peekHeight:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 2250
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->fitToContents:Z
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 2251
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->hideable:Z
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 2252
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->skipCollapsed:Z
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
