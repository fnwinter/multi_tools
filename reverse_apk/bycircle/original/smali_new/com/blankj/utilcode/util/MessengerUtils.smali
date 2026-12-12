.class public Lcom/blankj/utilcode/util/MessengerUtils;
.super Ljava/lang/Object;
.source "MessengerUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/MessengerUtils$MessageCallback;,
    Lcom/blankj/utilcode/util/MessengerUtils$ServerService;,
    Lcom/blankj/utilcode/util/MessengerUtils$Client;
  }
.end annotation

.field private final static KEY_STRING:Ljava/lang/String; = "MESSENGER_UTILS"

.field private final static WHAT_SEND:I = 2

.field private final static WHAT_SUBSCRIBE:I = 0

.field private final static WHAT_UNSUBSCRIBE:I = 1

.field private static sClientMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/blankj/utilcode/util/MessengerUtils$Client;",
      ">;"
    }
  .end annotation
.end field

.field private static sLocalClient:Lcom/blankj/utilcode/util/MessengerUtils$Client;

.field private static subscribers:Ljava/util/concurrent/ConcurrentHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ConcurrentHashMap<",
      "Ljava/lang/String;",
      "Lcom/blankj/utilcode/util/MessengerUtils$MessageCallback;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 42
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->subscribers:Ljava/util/concurrent/ConcurrentHashMap;
  .line 44
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/ConcurrentHashMap;
  .registers 1
  .line 40
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->subscribers:Ljava/util/concurrent/ConcurrentHashMap;
    return-object v0
.end method

.method public static post(Ljava/lang/String;Landroid/os/Bundle;)V
  .registers 4
  .line 121
    const-string v0, "MESSENGER_UTILS"
    invoke-virtual { p1, v0, p0 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  .line 122
    sget-object p0, Lcom/blankj/utilcode/util/MessengerUtils;->sLocalClient:Lcom/blankj/utilcode/util/MessengerUtils$Client;
    if-eqz p0, :L0
  .line 123
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;->sendMsg2Server(Landroid/os/Bundle;)V
    goto :L1
  :L0
  .line 125
    new-instance p0, Landroid/content/Intent;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-class v1, Lcom/blankj/utilcode/util/MessengerUtils$ServerService;
    invoke-direct { p0, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 126
    invoke-virtual { p0, p1 }, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;
  .line 127
    invoke-static { p0 }, Lcom/blankj/utilcode/util/MessengerUtils;->startServiceCompat(Landroid/content/Intent;)V
  :L1
  .line 129
    sget-object p0, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    invoke-interface { p0 }, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/MessengerUtils$Client;
  .line 130
    invoke-virtual { v0, p1 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;->sendMsg2Server(Landroid/os/Bundle;)V
    goto :L2
  :L3
    return-void
.end method

.method public static register()V
  .registers 3
  .line 53
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->isMainProcess()Z
    move-result v0
    const-string v1, "MessengerUtils"
    if-eqz v0, :L1
  .line 54
    const-class v0, Lcom/blankj/utilcode/util/MessengerUtils$ServerService;
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isServiceRunning(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 55
    const-string v0, "Server service is running."
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 58
    new-instance v0, Landroid/content/Intent;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    const-class v2, Lcom/blankj/utilcode/util/MessengerUtils$ServerService;
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-static { v0 }, Lcom/blankj/utilcode/util/MessengerUtils;->startServiceCompat(Landroid/content/Intent;)V
    return-void
  :L1
  .line 61
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sLocalClient:Lcom/blankj/utilcode/util/MessengerUtils$Client;
    if-nez v0, :L3
  .line 62
    new-instance v0, Lcom/blankj/utilcode/util/MessengerUtils$Client;
    const/4 v2, 0
    invoke-direct { v0, v2 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;-><init>(Ljava/lang/String;)V
  .line 63
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;->bind()Z
    move-result v2
    if-eqz v2, :L2
  .line 64
    sput-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sLocalClient:Lcom/blankj/utilcode/util/MessengerUtils$Client;
    return-void
  :L2
  .line 66
    const-string v0, "Bind service failed."
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L3
  .line 69
    const-string v0, "The client have been bind."
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static register(Ljava/lang/String;)V
  .registers 4
  .line 88
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "MessengerUtils"
    if-eqz v0, :L0
  .line 89
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "register: client registered: "
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 92
    new-instance v0, Lcom/blankj/utilcode/util/MessengerUtils$Client;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;-><init>(Ljava/lang/String;)V
  .line 93
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;->bind()Z
    move-result v2
    if-eqz v2, :L1
  .line 94
    sget-object v1, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    invoke-interface { v1, p0, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L1
  .line 96
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "register: client bind failed: "
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private static startServiceCompat(Landroid/content/Intent;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
    const/16 v0, 32
  :L0
  .line 136
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 138
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
  :L1
    return-void
  :L2
    move-exception p0
  .line 143
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    return-void
.end method

.method public static subscribe(Ljava/lang/String;Lcom/blankj/utilcode/util/MessengerUtils$MessageCallback;)V
  .registers 3
  .line 113
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->subscribers:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual { v0, p0, p1 }, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public static unregister()V
  .registers 3
  .line 74
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->isMainProcess()Z
    move-result v0
    if-eqz v0, :L1
  .line 75
    const-class v0, Lcom/blankj/utilcode/util/MessengerUtils$ServerService;
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isServiceRunning(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
  .line 76
    const-string v0, "MessengerUtils"
    const-string v1, "Server service isn't running."
    invoke-static { v0, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 79
    new-instance v0, Landroid/content/Intent;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    const-class v2, Lcom/blankj/utilcode/util/MessengerUtils$ServerService;
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 80
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/app/Application;->stopService(Landroid/content/Intent;)Z
  :L1
  .line 82
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sLocalClient:Lcom/blankj/utilcode/util/MessengerUtils$Client;
    if-eqz v0, :L2
  .line 83
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;->unbind()V
  :L2
    return-void
.end method

.method public static unregister(Ljava/lang/String;)V
  .registers 3
  .line 101
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 102
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "unregister: client didn't register: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v0, "MessengerUtils"
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 105
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/MessengerUtils$Client;
  .line 106
    sget-object v1, Lcom/blankj/utilcode/util/MessengerUtils;->sClientMap:Ljava/util/Map;
    invoke-interface { v1, p0 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    if-eqz v0, :L1
  .line 108
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/MessengerUtils$Client;->unbind()V
  :L1
    return-void
.end method

.method public static unsubscribe(Ljava/lang/String;)V
  .registers 2
  .line 117
    sget-object v0, Lcom/blankj/utilcode/util/MessengerUtils;->subscribers:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual { v0, p0 }, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
