.class Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NetworkUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;->unregisterListener(Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;

.field final synthetic val$listener:Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;

.method constructor <init>(Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;)V
  .registers 3
  .line 901
    iput-object p1, p0, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;->this$0:Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;
    iput-object p2, p0, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;->val$listener:Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 904
    iget-object v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;->this$0:Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;->access$900(Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;)Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->size()I
    move-result v0
  .line 905
    iget-object v1, p0, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;->this$0:Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;->access$900(Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;)Ljava/util/Set;
    move-result-object v1
    iget-object v2, p0, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;->val$listener:Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;
    invoke-interface { v1, v2 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 906
    iget-object v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver$2;->this$0:Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;->access$900(Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;)Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->size()I
    move-result v0
    if-nez v0, :L0
  .line 907
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;->access$000()Lcom/blankj/utilcode/util/NetworkUtils$NetworkChangedReceiver;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L0
    return-void
.end method
