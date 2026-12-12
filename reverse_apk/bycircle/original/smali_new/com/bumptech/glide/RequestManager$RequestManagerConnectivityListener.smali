.class Lcom/bumptech/glide/RequestManager$RequestManagerConnectivityListener;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/manager/ConnectivityMonitor$ConnectivityListener;
.source "RequestManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/RequestManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "RequestManagerConnectivityListener"
.end annotation

.field private final requestTracker:Lcom/bumptech/glide/manager/RequestTracker;

.field final synthetic this$0:Lcom/bumptech/glide/RequestManager;

.method constructor <init>(Lcom/bumptech/glide/RequestManager;Lcom/bumptech/glide/manager/RequestTracker;)V
  .registers 3
  .line 712
    iput-object p1, p0, Lcom/bumptech/glide/RequestManager$RequestManagerConnectivityListener;->this$0:Lcom/bumptech/glide/RequestManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 713
    iput-object p2, p0, Lcom/bumptech/glide/RequestManager$RequestManagerConnectivityListener;->requestTracker:Lcom/bumptech/glide/manager/RequestTracker;
    return-void
.end method

.method public onConnectivityChanged(Z)V
  .catchall { :L0 .. :L2 } :L1
  .registers 3
    if-eqz p1, :L3
  .line 719
    iget-object p1, p0, Lcom/bumptech/glide/RequestManager$RequestManagerConnectivityListener;->this$0:Lcom/bumptech/glide/RequestManager;
    monitor-enter p1
  :L0
  .line 720
    iget-object v0, p0, Lcom/bumptech/glide/RequestManager$RequestManagerConnectivityListener;->requestTracker:Lcom/bumptech/glide/manager/RequestTracker;
    invoke-virtual { v0 }, Lcom/bumptech/glide/manager/RequestTracker;->restartRequests()V
  .line 721
    monitor-exit p1
    return-void
  :L1
    move-exception v0
    monitor-exit p1
  :L2
    throw v0
  :L3
    return-void
.end method
