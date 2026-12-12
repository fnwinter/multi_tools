.class public Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
.super Landroidx/customview/view/AbsSavedState;
.source "AppBarLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 12
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field firstVisibleChildAtMinimumHeight:Z

.field firstVisibleChildIndex:I

.field firstVisibleChildPercentageShown:F

.field fullyExpanded:Z

.field fullyScrolled:Z

.method static constructor <clinit>()V
  .registers 1
  .line 2434
    new-instance v0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState$1;
    invoke-direct { v0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState$1;-><init>()V
    sput-object v0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .registers 5
  .line 2412
    invoke-direct { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .line 2413
    invoke-virtual { p1 }, Landroid/os/Parcel;->readByte()B
    move-result p2
    const/4 v0, 1
    const/4 v1, 0
    if-eqz p2, :L0
    move p2, v0
    goto :L1
  :L0
    move p2, v1
  :L1
    iput-boolean p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyScrolled:Z
  .line 2414
    invoke-virtual { p1 }, Landroid/os/Parcel;->readByte()B
    move-result p2
    if-eqz p2, :L2
    move p2, v0
    goto :L3
  :L2
    move p2, v1
  :L3
    iput-boolean p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyExpanded:Z
  .line 2415
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    iput p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildIndex:I
  .line 2416
    invoke-virtual { p1 }, Landroid/os/Parcel;->readFloat()F
    move-result p2
    iput p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildPercentageShown:F
  .line 2417
    invoke-virtual { p1 }, Landroid/os/Parcel;->readByte()B
    move-result p1
    if-eqz p1, :L4
    goto :L5
  :L4
    move v0, v1
  :L5
    iput-boolean v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildAtMinimumHeight:Z
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
  .registers 2
  .line 2421
    invoke-direct { p0, p1 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 2426
    invoke-super { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 2427
    iget-boolean p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyScrolled:Z
    int-to-byte p2, p2
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeByte(B)V
  .line 2428
    iget-boolean p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyExpanded:Z
    int-to-byte p2, p2
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeByte(B)V
  .line 2429
    iget p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildIndex:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 2430
    iget p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildPercentageShown:F
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeFloat(F)V
  .line 2431
    iget-boolean p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildAtMinimumHeight:Z
    int-to-byte p2, p2
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeByte(B)V
    return-void
.end method
