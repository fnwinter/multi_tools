.class Lcom/google/android/material/button/MaterialButtonGroup$PressedStateTracker;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/button/MaterialButton$OnPressedChangeListener;
.source "MaterialButtonGroup.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/button/MaterialButtonGroup;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PressedStateTracker"
.end annotation

.field final synthetic this$0:Lcom/google/android/material/button/MaterialButtonGroup;

.method private constructor <init>(Lcom/google/android/material/button/MaterialButtonGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 796
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup$PressedStateTracker;->this$0:Lcom/google/android/material/button/MaterialButtonGroup;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/button/MaterialButtonGroup;Lcom/google/android/material/button/MaterialButtonGroup$1;)V
  .registers 3
  .line 796
    invoke-direct { p0, p1 }, Lcom/google/android/material/button/MaterialButtonGroup$PressedStateTracker;-><init>(Lcom/google/android/material/button/MaterialButtonGroup;)V
    return-void
.end method

.method public onPressedChanged(Lcom/google/android/material/button/MaterialButton;Z)V
  .registers 3
  .line 799
    iget-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup$PressedStateTracker;->this$0:Lcom/google/android/material/button/MaterialButtonGroup;
    invoke-virtual { p1 }, Lcom/google/android/material/button/MaterialButtonGroup;->invalidate()V
    return-void
.end method
