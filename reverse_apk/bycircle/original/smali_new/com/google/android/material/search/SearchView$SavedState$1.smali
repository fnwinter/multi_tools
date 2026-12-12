.class Lcom/google/android/material/search/SearchView$SavedState$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$ClassLoaderCreator;
.source "SearchView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/search/SearchView$SavedState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$ClassLoaderCreator<",
    "Lcom/google/android/material/search/SearchView$SavedState;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1117
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/search/SearchView$SavedState;
  .registers 3
  .line 1126
    new-instance v0, Lcom/google/android/material/search/SearchView$SavedState;
    invoke-direct { v0, p1 }, Lcom/google/android/material/search/SearchView$SavedState;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/google/android/material/search/SearchView$SavedState;
  .registers 4
  .line 1121
    new-instance v0, Lcom/google/android/material/search/SearchView$SavedState;
    invoke-direct { v0, p1, p2 }, Lcom/google/android/material/search/SearchView$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1117
    invoke-virtual { p0, p1 }, Lcom/google/android/material/search/SearchView$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/google/android/material/search/SearchView$SavedState;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 1117
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/search/SearchView$SavedState$1;->createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/google/android/material/search/SearchView$SavedState;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/google/android/material/search/SearchView$SavedState;
  .registers 2
  .line 1131
    new-array p1, p1, [Lcom/google/android/material/search/SearchView$SavedState;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1117
    invoke-virtual { p0, p1 }, Lcom/google/android/material/search/SearchView$SavedState$1;->newArray(I)[Lcom/google/android/material/search/SearchView$SavedState;
    move-result-object p1
    return-object p1
.end method
