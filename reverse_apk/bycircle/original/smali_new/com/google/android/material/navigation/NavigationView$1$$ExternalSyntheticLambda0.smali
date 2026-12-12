.class public final synthetic Lcom/google/android/material/navigation/NavigationView$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/motion/MaterialBackOrchestrator;

.method public synthetic constructor <init>(Lcom/google/android/material/motion/MaterialBackOrchestrator;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationView$1$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/motion/MaterialBackOrchestrator;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationView$1$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/motion/MaterialBackOrchestrator;
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->startListeningForBackCallbacksWithPriorityOverlay()V
    return-void
.end method
