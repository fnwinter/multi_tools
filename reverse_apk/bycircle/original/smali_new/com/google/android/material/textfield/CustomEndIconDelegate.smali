.class Lcom/google/android/material/textfield/CustomEndIconDelegate;
.super Lcom/google/android/material/textfield/EndIconDelegate;
.source "CustomEndIconDelegate.java"

.method constructor <init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
  .registers 2
  .line 31
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/EndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    return-void
.end method

.method setUp()V
  .registers 3
  .line 36
    iget-object v0, p0, Lcom/google/android/material/textfield/CustomEndIconDelegate;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method
