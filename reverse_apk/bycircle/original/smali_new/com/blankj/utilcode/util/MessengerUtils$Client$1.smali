.class Lcom/blankj/utilcode/util/MessengerUtils$Client$1;
.super Landroid/os/Handler;
.source "MessengerUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/MessengerUtils$Client;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/MessengerUtils$Client;

.method constructor <init>(Lcom/blankj/utilcode/util/MessengerUtils$Client;)V
  .registers 2
  .line 153
    iput-object p1, p0, Lcom/blankj/utilcode/util/MessengerUtils$Client$1;->this$0:Lcom/blankj/utilcode/util/MessengerUtils$Client;
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 4
  .line 156
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
  .line 157
    const-class v0, Lcom/blankj/utilcode/util/MessengerUtils;
    invoke-virtual { v0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V
  .line 158
    const-string v0, "MESSENGER_UTILS"
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 160
    invoke-static { }, Lcom/blankj/utilcode/util/MessengerUtils;->access$000()Ljava/util/concurrent/ConcurrentHashMap;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/MessengerUtils$MessageCallback;
    if-eqz v0, :L0
  .line 162
    invoke-interface { v0, p1 }, Lcom/blankj/utilcode/util/MessengerUtils$MessageCallback;->messageCall(Landroid/os/Bundle;)V
  :L0
    return-void
.end method
