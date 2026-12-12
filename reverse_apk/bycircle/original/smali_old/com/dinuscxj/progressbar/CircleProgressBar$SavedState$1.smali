.class final Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "CircleProgressBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 536
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
  .registers 4
  .line 538
    new-instance v0, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
    const/4 v1, 0
    invoke-direct { v0, p1, v1 }, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;-><init>(Landroid/os/Parcel;Lcom/dinuscxj/progressbar/CircleProgressBar$1;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 2
  .line 536
    invoke-virtual { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
  .registers 2
  .line 542
    new-array p1, p1, [Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
  .line 536
    invoke-virtual { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState$1;->newArray(I)[Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
    move-result-object p1
    return-object p1
.end method
