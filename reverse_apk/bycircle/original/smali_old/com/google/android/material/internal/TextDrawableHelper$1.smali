.class Lcom/google/android/material/internal/TextDrawableHelper$1;
.super Lcom/google/android/material/resources/TextAppearanceFontCallback;
.source "TextDrawableHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/internal/TextDrawableHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/internal/TextDrawableHelper;

.method constructor <init>(Lcom/google/android/material/internal/TextDrawableHelper;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 44
    iput-object p1, p0, Lcom/google/android/material/internal/TextDrawableHelper$1;->this$0:Lcom/google/android/material/internal/TextDrawableHelper;
    invoke-direct { p0 }, Lcom/google/android/material/resources/TextAppearanceFontCallback;-><init>()V
    return-void
.end method

.method public onFontRetrievalFailed(I)V
  .registers 3
  .line 59
    iget-object p1, p0, Lcom/google/android/material/internal/TextDrawableHelper$1;->this$0:Lcom/google/android/material/internal/TextDrawableHelper;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/google/android/material/internal/TextDrawableHelper;->access$002(Lcom/google/android/material/internal/TextDrawableHelper;Z)Z
  .line 61
    iget-object p1, p0, Lcom/google/android/material/internal/TextDrawableHelper$1;->this$0:Lcom/google/android/material/internal/TextDrawableHelper;
    invoke-static { p1 }, Lcom/google/android/material/internal/TextDrawableHelper;->access$100(Lcom/google/android/material/internal/TextDrawableHelper;)Ljava/lang/ref/WeakReference;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/internal/TextDrawableHelper$TextDrawableDelegate;
    if-eqz p1, :L0
  .line 63
    invoke-interface { p1 }, Lcom/google/android/material/internal/TextDrawableHelper$TextDrawableDelegate;->onTextSizeChange()V
  :L0
    return-void
.end method

.method public onFontRetrieved(Landroid/graphics/Typeface;Z)V
  .registers 3
    if-eqz p2, :L0
    return-void
  :L0
  .line 50
    iget-object p1, p0, Lcom/google/android/material/internal/TextDrawableHelper$1;->this$0:Lcom/google/android/material/internal/TextDrawableHelper;
    const/4 p2, 1
    invoke-static { p1, p2 }, Lcom/google/android/material/internal/TextDrawableHelper;->access$002(Lcom/google/android/material/internal/TextDrawableHelper;Z)Z
  .line 51
    iget-object p1, p0, Lcom/google/android/material/internal/TextDrawableHelper$1;->this$0:Lcom/google/android/material/internal/TextDrawableHelper;
    invoke-static { p1 }, Lcom/google/android/material/internal/TextDrawableHelper;->access$100(Lcom/google/android/material/internal/TextDrawableHelper;)Ljava/lang/ref/WeakReference;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/internal/TextDrawableHelper$TextDrawableDelegate;
    if-eqz p1, :L1
  .line 53
    invoke-interface { p1 }, Lcom/google/android/material/internal/TextDrawableHelper$TextDrawableDelegate;->onTextSizeChange()V
  :L1
    return-void
.end method
