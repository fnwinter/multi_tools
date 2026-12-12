.class Lcom/google/android/material/navigation/NavigationView$1;
.super Landroidx/drawerlayout/widget/DrawerLayout$SimpleDrawerListener;
.source "NavigationView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/navigation/NavigationView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/navigation/NavigationView;

.method constructor <init>(Lcom/google/android/material/navigation/NavigationView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 156
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationView$1;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-direct { p0 }, Landroidx/drawerlayout/widget/DrawerLayout$SimpleDrawerListener;-><init>()V
    return-void
.end method

.method public onDrawerClosed(Landroid/view/View;)V
  .registers 3
  .line 168
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationView$1;->this$0:Lcom/google/android/material/navigation/NavigationView;
    if-ne p1, v0, :L0
  .line 169
    invoke-static { v0 }, Lcom/google/android/material/navigation/NavigationView;->access$000(Lcom/google/android/material/navigation/NavigationView;)Lcom/google/android/material/motion/MaterialBackOrchestrator;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->stopListeningForBackCallbacks()V
  .line 170
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationView$1;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { p1 }, Lcom/google/android/material/navigation/NavigationView;->access$100(Lcom/google/android/material/navigation/NavigationView;)V
  :L0
    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
  .registers 4
  .line 160
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationView$1;->this$0:Lcom/google/android/material/navigation/NavigationView;
    if-ne p1, v0, :L0
  .line 162
    invoke-static { v0 }, Lcom/google/android/material/navigation/NavigationView;->access$000(Lcom/google/android/material/navigation/NavigationView;)Lcom/google/android/material/motion/MaterialBackOrchestrator;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    new-instance v1, Lcom/google/android/material/navigation/NavigationView$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0 }, Lcom/google/android/material/navigation/NavigationView$1$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/motion/MaterialBackOrchestrator;)V
    invoke-virtual { p1, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method
