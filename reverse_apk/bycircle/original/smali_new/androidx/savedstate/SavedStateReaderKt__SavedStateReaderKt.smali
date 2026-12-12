.class final synthetic Landroidx/savedstate/SavedStateReaderKt__SavedStateReaderKt;
.super Ljava/lang/Object;
.source "SavedStateReader.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000e\n\u0000\n\u0002\u0010\u0001\n\u0000\n\u0002\u0010\u000e\n\u0000\u001a\u0010\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001\u00a8\u0006\u0004"
  }
  d2 = {
    "keyOrValueNotFoundError",
    "",
    "key",
    "",
    "savedstate_release"
  }
  k = 5
  mv = {
    2,
    0,
    0
  }
  xi = 48
  xs = "androidx/savedstate/SavedStateReaderKt"
.end annotation

.method public final static keyOrValueNotFoundError(Ljava/lang/String;)Ljava/lang/Void;
  .registers 4
    const-string v0, "key"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 731
    new-instance v0, Ljava/lang/IllegalArgumentException;
  .line 732
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "No valid saved state was found for the key '"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, "'. It may be missing, null, or not of the expected type. This can occur if the value was saved with a different type or if the saved state was modified unexpectedly."
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  .line 731
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
