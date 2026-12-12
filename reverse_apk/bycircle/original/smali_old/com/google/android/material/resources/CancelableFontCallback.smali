.class public final Lcom/google/android/material/resources/CancelableFontCallback;
.super Lcom/google/android/material/resources/TextAppearanceFontCallback;
.source "CancelableFontCallback.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/resources/CancelableFontCallback$ApplyFont;
  }
.end annotation

.field private final applyFont:Lcom/google/android/material/resources/CancelableFontCallback$ApplyFont;

.field private cancelled:Z

.field private final fallbackFont:Landroid/graphics/Typeface;

.method public constructor <init>(Lcom/google/android/material/resources/CancelableFontCallback$ApplyFont;Landroid/graphics/Typeface;)V
  .registers 3
  .line 42
    invoke-direct { p0 }, Lcom/google/android/material/resources/TextAppearanceFontCallback;-><init>()V
  .line 43
    iput-object p2, p0, Lcom/google/android/material/resources/CancelableFontCallback;->fallbackFont:Landroid/graphics/Typeface;
  .line 44
    iput-object p1, p0, Lcom/google/android/material/resources/CancelableFontCallback;->applyFont:Lcom/google/android/material/resources/CancelableFontCallback$ApplyFont;
    return-void
.end method

.method private updateIfNotCancelled(Landroid/graphics/Typeface;)V
  .registers 3
  .line 68
    iget-boolean v0, p0, Lcom/google/android/material/resources/CancelableFontCallback;->cancelled:Z
    if-nez v0, :L0
  .line 69
    iget-object v0, p0, Lcom/google/android/material/resources/CancelableFontCallback;->applyFont:Lcom/google/android/material/resources/CancelableFontCallback$ApplyFont;
    invoke-interface { v0, p1 }, Lcom/google/android/material/resources/CancelableFontCallback$ApplyFont;->apply(Landroid/graphics/Typeface;)V
  :L0
    return-void
.end method

.method public cancel()V
  .registers 2
    const/4 v0, 1
  .line 64
    iput-boolean v0, p0, Lcom/google/android/material/resources/CancelableFontCallback;->cancelled:Z
    return-void
.end method

.method public onFontRetrievalFailed(I)V
  .registers 2
  .line 54
    iget-object p1, p0, Lcom/google/android/material/resources/CancelableFontCallback;->fallbackFont:Landroid/graphics/Typeface;
    invoke-direct { p0, p1 }, Lcom/google/android/material/resources/CancelableFontCallback;->updateIfNotCancelled(Landroid/graphics/Typeface;)V
    return-void
.end method

.method public onFontRetrieved(Landroid/graphics/Typeface;Z)V
  .registers 3
  .line 49
    invoke-direct { p0, p1 }, Lcom/google/android/material/resources/CancelableFontCallback;->updateIfNotCancelled(Landroid/graphics/Typeface;)V
    return-void
.end method
