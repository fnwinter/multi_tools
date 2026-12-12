.class public final Lcom/blankj/utilcode/util/UiMessageUtils;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "UiMessageUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/UiMessageUtils$LazyHolder;,
    Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;,
    Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "UiMessageUtils"

.field private final mDefensiveCopyList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;",
      ">;"
    }
  .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mListenersSpecific:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;",
      ">;>;"
    }
  .end annotation
.end field

.field private final mListenersUniversal:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;",
      ">;"
    }
  .end annotation
.end field

.field private final mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;

.method static constructor <clinit>()V
  .registers 1
  .line 25
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->isAppDebug()Z
    move-result v0
    sput-boolean v0, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1, p0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    iput-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mHandler:Landroid/os/Handler;
  .line 28
    new-instance v0, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
    const/4 v1, 0
    invoke-direct { v0, v1, v1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;-><init>(Landroid/os/Message;Lcom/blankj/utilcode/util/UiMessageUtils$1;)V
    iput-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
  .line 30
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
  .line 31
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
  .line 32
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    return-void
.end method

.method synthetic constructor <init>(Lcom/blankj/utilcode/util/UiMessageUtils$1;)V
  .registers 2
  .line 22
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/UiMessageUtils;-><init>()V
    return-void
.end method

.method public static getInstance()Lcom/blankj/utilcode/util/UiMessageUtils;
  .registers 1
  .line 35
    invoke-static { }, Lcom/blankj/utilcode/util/UiMessageUtils$LazyHolder;->access$100()Lcom/blankj/utilcode/util/UiMessageUtils;
    move-result-object v0
    return-object v0
.end method

.method private logMessageHandling(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;)V
  .catchall { :L8 .. :L14 } :L16
  .catchall { :L17 .. :L18 } :L16
  .registers 7
  .line 194
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-eqz v0, :L0
  .line 196
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-nez v1, :L1
  :L0
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-nez v1, :L1
  .line 197
    const-string v0, "UiMessageUtils"
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Delivering FAILED for message ID "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->getId()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ". No listeners. "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto/16 :L15
  :L1
  .line 199
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Delivering message ID "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 201
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->getId()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 202
    const-string v2, ", Specific listeners: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v2, 0
    if-eqz v0, :L6
  .line 203
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    if-nez v3, :L2
    goto :L6
  :L2
  .line 206
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 207
    const-string v3, " ["
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v3, v2
  :L3
  .line 208
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v4
    if-ge v3, v4, :L5
  .line 209
    invoke-interface { v0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;
    invoke-virtual { v4 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 210
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v4
    add-int/lit8 v4, v4, -1
    if-ge v3, v4, :L4
  .line 211
    const-string v4, ","
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v3, v3, 1
    goto :L3
  :L5
  .line 214
    const-string v0, "]"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L6
  .line 204
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L7
  .line 217
    const-string v0, ", Universal listeners: "
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 218
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    monitor-enter v0
  :L8
  .line 219
    iget-object v3, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    if-nez v3, :L9
  .line 220
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto :L13
  :L9
  .line 222
    iget-object v3, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 223
    const-string v3, " ["
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L10
  .line 224
    iget-object v3, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v2, v3, :L12
  .line 225
    iget-object v3, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v3, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;
    invoke-virtual { v3 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 226
    iget-object v3, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    add-int/lit8 v3, v3, -1
    if-ge v2, v3, :L11
  .line 227
    const-string v3, ","
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L11
    add-int/lit8 v2, v2, 1
    goto :L10
  :L12
  .line 230
    const-string v2, "], Message: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L13
  .line 232
    monitor-exit v0
  :L14
  .line 233
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 235
    const-string p1, "UiMessageUtils"
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L15
    return-void
  :L16
    move-exception p1
  :L17
  .line 232
    monitor-exit v0
  :L18
    throw p1
.end method

.method public addListener(ILcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 6
  .line 69
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    monitor-enter v0
  :L0
  .line 70
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-nez v1, :L1
  .line 72
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 73
    iget-object v2, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    invoke-virtual { v2, p1, v1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L1
  .line 75
    invoke-interface { v1, p2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  .line 76
    invoke-interface { v1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
  .line 78
    monitor-exit v0
    return-void
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
.end method

.method public addListener(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 6
    const-string v0, "Listener is already added. "
  .line 87
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    monitor-enter v1
  :L0
  .line 88
    iget-object v2, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
  .line 89
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L1
  .line 91
    sget-boolean v2, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    if-eqz v2, :L2
  .line 92
    const-string v2, "UiMessageUtils"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 95
    monitor-exit v1
    return-void
  :L3
    move-exception p1
    monitor-exit v1
  :L4
    throw p1
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .catchall { :L1 .. :L6 } :L15
  .catchall { :L7 .. :L11 } :L12
  .catchall { :L13 .. :L14 } :L12
  .catchall { :L16 .. :L17 } :L15
  .registers 5
  .line 156
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->access$200(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;Landroid/os/Message;)V
  .line 157
    sget-boolean v0, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    if-eqz v0, :L0
  .line 158
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/UiMessageUtils;->logMessageHandling(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;)V
  :L0
  .line 162
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    monitor-enter v0
  :L1
  .line 163
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    iget v2, p1, Landroid/os/Message;->what:I
    invoke-virtual { v1, v2 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-eqz v1, :L5
  .line 165
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    if-nez v2, :L2
  .line 166
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    iget p1, p1, Landroid/os/Message;->what:I
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->remove(I)V
    goto :L5
  :L2
  .line 168
    iget-object p1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    invoke-interface { p1, v1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 169
    iget-object p1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;
  .line 170
    iget-object v2, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
    invoke-interface { v1, v2 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;->handleMessage(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;)V
    goto :L3
  :L4
  .line 172
    iget-object p1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->clear()V
  :L5
  .line 175
    monitor-exit v0
  :L6
  .line 178
    iget-object p1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    monitor-enter p1
  :L7
  .line 179
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L10
  .line 180
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v0, v1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 181
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L8
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L9
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;
  .line 182
    iget-object v2, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
    invoke-interface { v1, v2 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;->handleMessage(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;)V
    goto :L8
  :L9
  .line 184
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mDefensiveCopyList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L10
  .line 186
    monitor-exit p1
  :L11
  .line 188
    iget-object p1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mMessage:Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;->access$200(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessage;Landroid/os/Message;)V
    const/4 p1, 1
    return p1
  :L12
    move-exception v0
  :L13
  .line 186
    monitor-exit p1
  :L14
    throw v0
  :L15
    move-exception p1
  :L16
  .line 175
    monitor-exit v0
  :L17
    throw p1
.end method

.method public removeListener(ILcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;)V
  .catchall { :L0 .. :L5 } :L4
  .registers 8
    const-string v0, "Trying to remove specific listener that is not registered. ID "
    const-string v1, "Trying to remove specific listener that is not registered. ID "
  .line 136
    iget-object v2, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    monitor-enter v2
  :L0
  .line 137
    iget-object v3, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    invoke-virtual { v3, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    if-eqz v3, :L2
  .line 138
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L2
  .line 139
    sget-boolean v1, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    if-eqz v1, :L1
  .line 140
    invoke-interface { v3, p2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 141
    const-string v1, "UiMessageUtils"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v1, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 142
    monitor-exit v2
    return-void
  :L1
  .line 145
    invoke-interface { v3, p2 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    goto :L3
  :L2
  .line 147
    sget-boolean v0, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    if-eqz v0, :L3
  .line 148
    const-string v0, "UiMessageUtils"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ", "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 151
    monitor-exit v2
    return-void
  :L4
    move-exception p1
    monitor-exit v2
  :L5
    throw p1
.end method

.method public removeListener(Lcom/blankj/utilcode/util/UiMessageUtils$UiMessageCallback;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 6
    const-string v0, "Trying to remove a listener that is not registered. "
  .line 104
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    monitor-enter v1
  :L0
  .line 105
    sget-boolean v2, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    if-eqz v2, :L1
    iget-object v2, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
  .line 106
    const-string v2, "UiMessageUtils"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 108
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersUniversal:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 109
    monitor-exit v1
    return-void
  :L2
    move-exception p1
    monitor-exit v1
  :L3
    throw p1
.end method

.method public removeListeners(I)V
  .catchall { :L2 .. :L4 } :L3
  .registers 5
  .line 118
    sget-boolean v0, Lcom/blankj/utilcode/util/UiMessageUtils;->DEBUG:Z
    if-eqz v0, :L1
  .line 119
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-eqz v0, :L0
  .line 120
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 121
    const-string v0, "UiMessageUtils"
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Trying to remove specific listeners that are not registered. ID "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 124
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    monitor-enter v0
  :L2
  .line 125
    iget-object v1, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mListenersSpecific:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->delete(I)V
  .line 126
    monitor-exit v0
    return-void
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
.end method

.method public final send(I)V
  .registers 3
  .line 47
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mHandler:Landroid/os/Handler;
    invoke-virtual { v0, p1 }, Landroid/os/Handler;->sendEmptyMessage(I)Z
    return-void
.end method

.method public final send(ILjava/lang/Object;)V
  .registers 4
  .line 57
    iget-object v0, p0, Lcom/blankj/utilcode/util/UiMessageUtils;->mHandler:Landroid/os/Handler;
    invoke-virtual { v0, p1, p2 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    return-void
.end method
