.class Lcom/google/android/material/internal/CheckableGroup$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener;
.source "CheckableGroup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/internal/CheckableGroup;->addCheckable(Lcom/google/android/material/internal/MaterialCheckable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener<",
    "TT;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/google/android/material/internal/CheckableGroup;

.method constructor <init>(Lcom/google/android/material/internal/CheckableGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 79
    iput-object p1, p0, Lcom/google/android/material/internal/CheckableGroup$1;->this$0:Lcom/google/android/material/internal/CheckableGroup;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCheckedChanged(Lcom/google/android/material/internal/MaterialCheckable;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;Z)V"
    }
  .end annotation
  .registers 4
    if-eqz p2, :L0
  .line 82
    iget-object p2, p0, Lcom/google/android/material/internal/CheckableGroup$1;->this$0:Lcom/google/android/material/internal/CheckableGroup;
    invoke-static { p2, p1 }, Lcom/google/android/material/internal/CheckableGroup;->access$000(Lcom/google/android/material/internal/CheckableGroup;Lcom/google/android/material/internal/MaterialCheckable;)Z
    move-result p1
    if-eqz p1, :L2
    goto :L1
  :L0
    iget-object p2, p0, Lcom/google/android/material/internal/CheckableGroup$1;->this$0:Lcom/google/android/material/internal/CheckableGroup;
    invoke-static { p2 }, Lcom/google/android/material/internal/CheckableGroup;->access$100(Lcom/google/android/material/internal/CheckableGroup;)Z
    move-result v0
    invoke-static { p2, p1, v0 }, Lcom/google/android/material/internal/CheckableGroup;->access$200(Lcom/google/android/material/internal/CheckableGroup;Lcom/google/android/material/internal/MaterialCheckable;Z)Z
    move-result p1
    if-eqz p1, :L2
  :L1
  .line 83
    iget-object p1, p0, Lcom/google/android/material/internal/CheckableGroup$1;->this$0:Lcom/google/android/material/internal/CheckableGroup;
    invoke-static { p1 }, Lcom/google/android/material/internal/CheckableGroup;->access$300(Lcom/google/android/material/internal/CheckableGroup;)V
  :L2
    return-void
.end method

.method public bridge synthetic onCheckedChanged(Ljava/lang/Object;Z)V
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
  .line 79
    check-cast p1, Lcom/google/android/material/internal/MaterialCheckable;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/internal/CheckableGroup$1;->onCheckedChanged(Lcom/google/android/material/internal/MaterialCheckable;Z)V
    return-void
.end method
