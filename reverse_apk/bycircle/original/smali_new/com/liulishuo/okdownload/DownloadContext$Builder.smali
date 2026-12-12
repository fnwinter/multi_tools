.class public Lcom/liulishuo/okdownload/DownloadContext$Builder;
.super Ljava/lang/Object;
.source "DownloadContext.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/DownloadContext;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Builder"
.end annotation

.field final boundTaskList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      ">;"
    }
  .end annotation
.end field

.field private listener:Lcom/liulishuo/okdownload/DownloadContextListener;

.field private final set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;

.method public constructor <init>()V
  .registers 2
  .line 175
    new-instance v0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;-><init>()V
    invoke-direct { p0, v0 }, Lcom/liulishuo/okdownload/DownloadContext$Builder;-><init>(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)V
    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)V
  .registers 3
  .line 179
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-direct { p0, p1, v0 }, Lcom/liulishuo/okdownload/DownloadContext$Builder;-><init>(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;Ljava/util/ArrayList;)V
    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadContext$QueueSet;",
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 182
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 183
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .line 184
    iput-object p2, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    return-void
.end method

.method public bind(Lcom/liulishuo/okdownload/DownloadTask$Builder;)Lcom/liulishuo/okdownload/DownloadTask;
  .registers 3
  .line 214
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$200(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/util/Map;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$200(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/util/Map;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setHeaderMapFields(Ljava/util/Map;)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L0
  .line 215
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$300(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$300(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setReadBufferSize(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L1
  .line 216
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$400(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$400(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setFlushBufferSize(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L2
  .line 217
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$500(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$500(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setSyncBufferSize(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L3
  .line 218
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$600(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$600(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setWifiRequired(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L4
  .line 219
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$700(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L5
  .line 220
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$700(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setSyncBufferIntervalMillis(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L5
  .line 222
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$800(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :L6
  .line 223
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$800(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setAutoCallbackToUIThread(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L6
  .line 225
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$900(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L7
  .line 226
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .line 227
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$900(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setMinIntervalMillisCallbackProcess(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L7
  .line 230
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$1000(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :L8
  .line 231
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$1000(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setPassIfAlreadyCompleted(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
  :L8
  .line 234
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->build()Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p1
  .line 235
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$1100(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$1100(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask;->setTag(Ljava/lang/Object;)V
  :L9
  .line 237
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-object p1
.end method

.method public bind(Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
  .registers 4
  .line 205
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$100(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L0
  .line 210
    new-instance v0, Lcom/liulishuo/okdownload/DownloadTask$Builder;
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-static { v1 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->access$100(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Landroid/net/Uri;
    move-result-object v1
    invoke-direct { v0, p1, v1 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    const/4 p1, 1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setFilenameFromResponse(Ljava/lang/Boolean;)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/DownloadContext$Builder;->bind(Lcom/liulishuo/okdownload/DownloadTask$Builder;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p1
    return-object p1
  :L0
  .line 206
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "If you want to bind only with url, you have to provide parentPath on QueueSet!"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public bindSetTask(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/DownloadContext$Builder;
  .registers 4
  .line 193
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I
    move-result v0
    if-ltz v0, :L0
  .line 196
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v1, v0, p1 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    return-object p0
  :L0
  .line 198
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public build()Lcom/liulishuo/okdownload/DownloadContext;
  .registers 5
  .line 253
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    new-array v0, v0, [Lcom/liulishuo/okdownload/DownloadTask;
  .line 254
    new-instance v1, Lcom/liulishuo/okdownload/DownloadContext;
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/liulishuo/okdownload/DownloadTask;
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->listener:Lcom/liulishuo/okdownload/DownloadContextListener;
    iget-object v3, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    invoke-direct { v1, v0, v2, v3 }, Lcom/liulishuo/okdownload/DownloadContext;-><init>([Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadContextListener;Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)V
    return-object v1
.end method

.method public setListener(Lcom/liulishuo/okdownload/DownloadContextListener;)Lcom/liulishuo/okdownload/DownloadContext$Builder;
  .registers 2
  .line 188
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->listener:Lcom/liulishuo/okdownload/DownloadContextListener;
    return-object p0
.end method

.method public unbind(I)V
  .registers 5
  .line 246
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
  .line 247
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/liulishuo/okdownload/DownloadTask;
  .line 248
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v2
    if-ne v2, p1, :L0
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-void
.end method

.method public unbind(Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 3
  .line 242
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$Builder;->boundTaskList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    return-void
.end method
