.class Lcom/google/android/material/chip/Chip$2;
.super Landroid/view/ViewOutlineProvider;
.source "Chip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/chip/Chip;->initOutlineProvider()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/chip/Chip;

.method constructor <init>(Lcom/google/android/material/chip/Chip;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 414
    iput-object p1, p0, Lcom/google/android/material/chip/Chip$2;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 3
  .line 417
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$2;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { p1 }, Lcom/google/android/material/chip/Chip;->access$000(Lcom/google/android/material/chip/Chip;)Lcom/google/android/material/chip/ChipDrawable;
    move-result-object p1
    if-eqz p1, :L0
  .line 418
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$2;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { p1 }, Lcom/google/android/material/chip/Chip;->access$000(Lcom/google/android/material/chip/Chip;)Lcom/google/android/material/chip/ChipDrawable;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/google/android/material/chip/ChipDrawable;->getOutline(Landroid/graphics/Outline;)V
    goto :L1
  :L0
    const/4 p1, 0
  .line 420
    invoke-virtual { p2, p1 }, Landroid/graphics/Outline;->setAlpha(F)V
  :L1
    return-void
.end method
