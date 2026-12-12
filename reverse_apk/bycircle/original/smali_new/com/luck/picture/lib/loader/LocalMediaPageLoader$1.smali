.class Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;
.super Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;
.source "LocalMediaPageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->loadPageMediaData(JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask<",
    "Lcom/luck/picture/lib/entity/MediaData;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;

.field final synthetic val$bucketId:J

.field final synthetic val$listener:Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;

.field final synthetic val$page:I

.field final synthetic val$pageSize:I

.method constructor <init>(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
  .registers 7
  .line 180
    iput-object p1, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    iput-wide p2, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$bucketId:J
    iput p4, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$pageSize:I
    iput p5, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$page:I
    iput-object p6, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$listener:Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;-><init>()V
    return-void
.end method

.method public doInBackground()Lcom/luck/picture/lib/entity/MediaData;
  .catch Ljava/lang/Exception; { :L0 .. :L13 } :L18
  .catchall { :L0 .. :L13 } :L17
  .catchall { :L19 .. :L20 } :L17
  .registers 12
    const/4 v1, 0
  :L0
  .line 186
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isR()Z
    move-result v0
    const/4 v2, 1
    if-eqz v0, :L1
  .line 187
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    iget-wide v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$bucketId:J
    invoke-static { v0, v3, v4 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->access$000(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;J)Ljava/lang/String;
    move-result-object v0
    iget-object v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    iget-wide v4, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$bucketId:J
    invoke-static { v3, v4, v5 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->access$100(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;J)[Ljava/lang/String;
    move-result-object v3
    iget v4, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$pageSize:I
    iget v5, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$page:I
    sub-int/2addr v5, v2
    mul-int/2addr v5, v4
    iget-object v6, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v6 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSortOrder()Ljava/lang/String;
    move-result-object v6
    invoke-static { v0, v3, v4, v5, v6 }, Lcom/luck/picture/lib/utils/MediaUtils;->createQueryArgsBundle(Ljava/lang/String;[Ljava/lang/String;IILjava/lang/String;)Landroid/os/Bundle;
    move-result-object v0
  .line 188
    iget-object v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    sget-object v4, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->QUERY_URI:Landroid/net/Uri;
    sget-object v5, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->PROJECTION:[Ljava/lang/String;
    invoke-virtual { v3, v4, v5, v0, v1 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v0
    goto :L5
  :L1
  .line 190
    iget v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$page:I
    const/4 v3, -1
    if-ne v0, v3, :L3
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSortOrder()Ljava/lang/String;
    move-result-object v0
  :L2
    move-object v8, v0
    goto :L4
  :L3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getSortOrder()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " limit "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$pageSize:I
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " offset "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$page:I
    sub-int/2addr v3, v2
    iget v4, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$pageSize:I
    mul-int/2addr v3, v4
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L4
  .line 191
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    sget-object v4, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->QUERY_URI:Landroid/net/Uri;
    sget-object v5, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->PROJECTION:[Ljava/lang/String;
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    iget-wide v6, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$bucketId:J
    invoke-static { v0, v6, v7 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->access$000(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;J)Ljava/lang/String;
    move-result-object v6
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    iget-wide v9, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$bucketId:J
    invoke-static { v0, v9, v10 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->access$100(Lcom/luck/picture/lib/loader/LocalMediaPageLoader;J)[Ljava/lang/String;
    move-result-object v7
    invoke-virtual/range { v3 .. v8 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0
  :L5
    move-object v1, v0
    if-eqz v1, :L15
  .line 194
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 195
    invoke-interface { v1 }, Landroid/database/Cursor;->getCount()I
    move-result v3
    const/4 v4, 0
    if-lez v3, :L9
  .line 196
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToFirst()Z
  :L6
  .line 198
    iget-object v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v3, v1, v4 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->parseLocalMedia(Landroid/database/Cursor;Z)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v3
    if-nez v3, :L7
    goto :L8
  :L7
  .line 202
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L8
  .line 204
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v3
    if-nez v3, :L6
  :L9
  .line 206
    iget-wide v5, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$bucketId:J
    const-wide/16 v7, -1
    cmp-long v3, v5, v7
    if-nez v3, :L10
    iget v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$page:I
    if-ne v3, v2, :L10
  .line 207
    iget-object v3, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getContext()Landroid/content/Context;
    move-result-object v3
    iget-object v5, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { v5 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v5
    iget-object v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->sandboxDir:Ljava/lang/String;
    invoke-static { v3, v5 }, Lcom/luck/picture/lib/loader/SandboxFileLoader;->loadInAppSandboxFile(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v3
    if-eqz v3, :L10
  .line 209
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 210
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/SortUtils;->sortLocalMediaAddedTime(Ljava/util/List;)V
  :L10
  .line 213
    new-instance v3, Lcom/luck/picture/lib/entity/MediaData;
    invoke-interface { v1 }, Landroid/database/Cursor;->getCount()I
    move-result v5
    if-lez v5, :L11
    goto :L12
  :L11
    move v2, v4
  :L12
    invoke-direct { v3, v2, v0 }, Lcom/luck/picture/lib/entity/MediaData;-><init>(ZLjava/util/ArrayList;)V
  :L13
    if-eqz v1, :L14
  .line 220
    invoke-interface { v1 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L14
  .line 221
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L14
    return-object v3
  :L15
    if-eqz v1, :L16
  .line 220
    invoke-interface { v1 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L16
  .line 221
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L16
  .line 224
    new-instance v0, Lcom/luck/picture/lib/entity/MediaData;
    invoke-direct { v0 }, Lcom/luck/picture/lib/entity/MediaData;-><init>()V
    return-object v0
  :L17
    move-exception v0
    goto :L22
  :L18
    move-exception v0
  :L19
  .line 216
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 217
    sget-object v2, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->TAG:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "loadMedia Page Data Error: "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 218
    new-instance v0, Lcom/luck/picture/lib/entity/MediaData;
    invoke-direct { v0 }, Lcom/luck/picture/lib/entity/MediaData;-><init>()V
  :L20
    if-eqz v1, :L21
  .line 220
    invoke-interface { v1 }, Landroid/database/Cursor;->isClosed()Z
    move-result v2
    if-nez v2, :L21
  .line 221
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L21
    return-object v0
  :L22
    if-eqz v1, :L23
  .line 220
    invoke-interface { v1 }, Landroid/database/Cursor;->isClosed()Z
    move-result v2
    if-nez v2, :L23
  .line 221
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L23
  .line 223
    throw v0
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 180
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->doInBackground()Lcom/luck/picture/lib/entity/MediaData;
    move-result-object v0
    return-object v0
.end method

.method public onSuccess(Lcom/luck/picture/lib/entity/MediaData;)V
  .registers 4
  .line 229
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 230
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->val$listener:Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;
    if-eqz v0, :L2
  .line 231
    iget-object v1, p1, Lcom/luck/picture/lib/entity/MediaData;->data:Ljava/util/ArrayList;
    if-eqz v1, :L0
    iget-object v1, p1, Lcom/luck/picture/lib/entity/MediaData;->data:Ljava/util/ArrayList;
    goto :L1
  :L0
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  :L1
    iget-boolean p1, p1, Lcom/luck/picture/lib/entity/MediaData;->isHasNextMore:Z
    invoke-virtual { v0, v1, p1 }, Lcom/luck/picture/lib/interfaces/OnQueryDataResultListener;->onComplete(Ljava/util/ArrayList;Z)V
  :L2
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
  .registers 2
  .line 180
    check-cast p1, Lcom/luck/picture/lib/entity/MediaData;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader$1;->onSuccess(Lcom/luck/picture/lib/entity/MediaData;)V
    return-void
.end method
