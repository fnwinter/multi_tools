.class Lcom/google/android/material/internal/CheckableImageButton$SavedState;
.super Landroidx/customview/view/AbsSavedState;
.source "CheckableImageButton.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/internal/CheckableImageButton;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/google/android/material/internal/CheckableImageButton$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field checked:Z

.method static constructor <clinit>()V
  .registers 1
  .line 180
    new-instance v0, Lcom/google/android/material/internal/CheckableImageButton$SavedState$1;
    invoke-direct { v0 }, Lcom/google/android/material/internal/CheckableImageButton$SavedState$1;-><init>()V
    sput-object v0, Lcom/google/android/material/internal/CheckableImageButton$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .registers 3
  .line 166
    invoke-direct { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
  .line 167
    invoke-direct { p0, p1 }, Lcom/google/android/material/internal/CheckableImageButton$SavedState;->readFromParcel(Landroid/os/Parcel;)V
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
  .registers 2
  .line 162
    invoke-direct { p0, p1 }, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V
    return-void
.end method

.method private readFromParcel(Landroid/os/Parcel;)V
  .registers 3
  .line 177
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    const/4 v0, 1
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    iput-boolean v0, p0, Lcom/google/android/material/internal/CheckableImageButton$SavedState;->checked:Z
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 172
    invoke-super { p0, p1, p2 }, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 173
    iget-boolean p2, p0, Lcom/google/android/material/internal/CheckableImageButton$SavedState;->checked:Z
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
