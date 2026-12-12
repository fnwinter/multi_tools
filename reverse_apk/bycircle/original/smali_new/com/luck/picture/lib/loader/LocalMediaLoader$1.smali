.class Lcom/luck/picture/lib/loader/LocalMediaLoader$1;
.super Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;
.source "LocalMediaLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/loader/LocalMediaLoader;->loadAllAlbum(Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask<",
    "Ljava/util/List<",
    "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
    ">;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;

.field final synthetic val$query:Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;

.method constructor <init>(Lcom/luck/picture/lib/loader/LocalMediaLoader;Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
  .registers 3
  .line 93
    iput-object p1, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    iput-object p2, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->val$query:Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;-><init>()V
    return-void
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 93
    invoke-virtual { p0 }, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->doInBackground()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public doInBackground()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L10 } :L12
  .catchall { :L0 .. :L10 } :L11
  .catchall { :L13 .. :L14 } :L11
  .registers 11
  .line 97
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 98
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    sget-object v3, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->QUERY_URI:Landroid/net/Uri;
    sget-object v4, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->PROJECTION:[Ljava/lang/String;
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
  .line 99
    invoke-virtual { v0 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getSelection()Ljava/lang/String;
    move-result-object v5
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getSelectionArgs()[Ljava/lang/String;
    move-result-object v6
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getSortOrder()Ljava/lang/String;
    move-result-object v7
  .line 98
    invoke-virtual/range { v2 .. v7 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v2
    if-eqz v2, :L17
  :L0
  .line 102
    new-instance v0, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;-><init>()V
  .line 103
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 104
    invoke-interface { v2 }, Landroid/database/Cursor;->getCount()I
    move-result v4
    if-lez v4, :L17
  .line 106
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToFirst()Z
  :L1
  .line 108
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    const/4 v5, 0
    invoke-virtual { v4, v2, v5 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->parseLocalMedia(Landroid/database/Cursor;Z)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v4
    if-nez v4, :L2
    goto :L3
  :L2
  .line 112
    iget-object v6, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v7
  .line 113
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v9
  .line 112
    invoke-static { v6, v7, v8, v9, v1 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->access$000(Lcom/luck/picture/lib/loader/LocalMediaLoader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lcom/luck/picture/lib/entity/LocalMediaFolder;
    move-result-object v6
  .line 114
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getBucketId()J
    move-result-wide v7
    invoke-virtual { v6, v7, v8 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 115
    invoke-virtual { v6 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object v7
    invoke-virtual { v7, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 116
    invoke-virtual { v6 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v7
    add-int/lit8 v7, v7, 1
    invoke-virtual { v6, v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  .line 117
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getBucketId()J
    move-result-wide v7
    invoke-virtual { v6, v7, v8 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 118
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 119
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v4
    add-int/lit8 v4, v4, 1
  .line 120
    invoke-virtual { v0, v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  :L3
  .line 122
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v4
    if-nez v4, :L1
  .line 124
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
  .line 125
    invoke-virtual { v4 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getContext()Landroid/content/Context;
    move-result-object v4
    iget-object v6, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v6 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v6
    iget-object v6, v6, Lcom/luck/picture/lib/config/SelectorConfig;->sandboxDir:Ljava/lang/String;
    invoke-static { v4, v6 }, Lcom/luck/picture/lib/loader/SandboxFileLoader;->loadInAppSandboxFolderFile(Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/LocalMediaFolder;
    move-result-object v4
    if-eqz v4, :L5
  .line 127
    invoke-interface { v1, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 128
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v6
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v7
    add-int/2addr v6, v7
    invoke-virtual { v0, v6 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  .line 129
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object v6
    invoke-virtual { v0, v6 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setData(Ljava/util/ArrayList;)V
  .line 130
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object v6
    invoke-virtual { v3, v5, v6 }, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z
  .line 131
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v4
    const/16 v6, 60
    if-le v6, v4, :L5
  .line 132
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-le v4, v6, :L4
  .line 133
    invoke-virtual { v3, v5, v6 }, Ljava/util/ArrayList;->subList(II)Ljava/util/List;
    move-result-object v4
    invoke-static { v4 }, Lcom/luck/picture/lib/utils/SortUtils;->sortLocalMediaAddedTime(Ljava/util/List;)V
    goto :L5
  :L4
  .line 135
    invoke-static { v3 }, Lcom/luck/picture/lib/utils/SortUtils;->sortLocalMediaAddedTime(Ljava/util/List;)V
  :L5
  .line 140
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-lez v4, :L17
  .line 141
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/SortUtils;->sortFolder(Ljava/util/List;)V
  .line 142
    invoke-interface { v1, v5, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 144
    invoke-virtual { v3, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  .line 145
    invoke-virtual { v3, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstMimeType(Ljava/lang/String;)V
  .line 147
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v4
    iget-object v4, v4, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L8
  .line 148
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v4
    iget v4, v4, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v5
    if-ne v4, v5, :L7
  .line 149
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getContext()Landroid/content/Context;
    move-result-object v4
    sget v5, Lcom/luck/picture/lib/R$string;->ps_all_audio:I
  :L6
    invoke-virtual { v4, v5 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v4
    goto :L9
  :L7
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getContext()Landroid/content/Context;
    move-result-object v4
    sget v5, Lcom/luck/picture/lib/R$string;->ps_camera_roll:I
    goto :L6
  :L8
  .line 151
    iget-object v4, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->this$0:Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;->getConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v4
    iget-object v4, v4, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
  :L9
  .line 153
    invoke-virtual { v0, v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderName(Ljava/lang/String;)V
    const-wide/16 v4, -1
  .line 154
    invoke-virtual { v0, v4, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 155
    invoke-virtual { v0, v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setData(Ljava/util/ArrayList;)V
  :L10
    goto :L17
  :L11
    move-exception v0
    goto :L15
  :L12
    move-exception v0
  :L13
  .line 160
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L14
    if-eqz v2, :L18
  .line 162
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L18
  .line 163
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
    goto :L18
  :L15
    if-eqz v2, :L16
  .line 162
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v1
    if-nez v1, :L16
  .line 163
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L16
  .line 165
    throw v0
  :L17
    if-eqz v2, :L18
  .line 162
    invoke-interface { v2 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    if-nez v0, :L18
  .line 163
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L18
    return-object v1
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
  .registers 2
  .line 93
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->onSuccess(Ljava/util/List;)V
    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 171
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 172
    iget-object v0, p0, Lcom/luck/picture/lib/loader/LocalMediaLoader$1;->val$query:Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;
    if-eqz v0, :L0
  .line 173
    invoke-interface { v0, p1 }, Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;->onComplete(Ljava/util/List;)V
  :L0
    return-void
.end method
