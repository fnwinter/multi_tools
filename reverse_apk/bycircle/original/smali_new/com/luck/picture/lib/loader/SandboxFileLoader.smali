.class public final Lcom/luck/picture/lib/loader/SandboxFileLoader;
.super Ljava/lang/Object;
.source "SandboxFileLoader.java"

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static loadInAppSandboxFile(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
  .catch Ljava/security/NoSuchAlgorithmException; { :L2 .. :L3 } :L4
  .registers 28
    move-object/from16 v1, p0
  .line 63
    invoke-static/range { p1 .. p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v2, 0
    if-eqz v0, :L0
    return-object v2
  :L0
  .line 66
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 67
    new-instance v4, Ljava/io/File;
    move-object/from16 v0, p1
    invoke-direct { v4, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 68
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L34
  .line 69
    new-instance v0, Lcom/luck/picture/lib/loader/SandboxFileLoader$1;
    invoke-direct { v0 }, Lcom/luck/picture/lib/loader/SandboxFileLoader$1;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;
    move-result-object v5
    if-nez v5, :L1
    goto/16 :L34
  :L1
  .line 78
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v6
  :L2
  .line 81
    const-string v0, "MD5"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
  :L3
    goto :L5
  :L4
    move-exception v0
  .line 83
    invoke-virtual { v0 }, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V
    move-object v0, v2
  :L5
  .line 85
    array-length v7, v5
    const/4 v8, 0
  :L6
    if-ge v8, v7, :L34
    aget-object v9, v5, v8
  .line 86
    invoke-virtual { v9 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v10
    invoke-static { v10 }, Lcom/luck/picture/lib/utils/MediaUtils;->getMimeTypeFromMediaUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
  .line 87
    iget v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v12
    if-ne v11, v12, :L9
  .line 88
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasImage(Ljava/lang/String;)Z
    move-result v11
    if-nez v11, :L8
  :L7
    move-object/from16 v16, v0
    move-object v1, v3
    move-object/from16 v20, v4
    move-object/from16 p1, v5
    move/from16 v21, v7
    move/from16 v23, v8
    goto/16 :L33
  :L8
  .line 91
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
    if-eqz v11, :L13
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
  .line 92
    invoke-interface { v11 }, Ljava/util/List;->size()I
    move-result v11
    if-lez v11, :L13
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyImageList:Ljava/util/List;
  .line 93
    invoke-interface { v11, v10 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :L13
    goto :L7
  :L9
  .line 96
    iget v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofVideo()I
    move-result v12
    if-ne v11, v12, :L11
  .line 97
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v11
    if-nez v11, :L10
    goto :L7
  :L10
  .line 100
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyVideoList:Ljava/util/List;
    if-eqz v11, :L13
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyVideoList:Ljava/util/List;
  .line 101
    invoke-interface { v11 }, Ljava/util/List;->size()I
    move-result v11
    if-lez v11, :L13
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyVideoList:Ljava/util/List;
  .line 102
    invoke-interface { v11, v10 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :L13
    goto :L7
  :L11
  .line 105
    iget v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v12
    if-ne v11, v12, :L13
  .line 106
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result v11
    if-nez v11, :L12
    goto :L7
  :L12
  .line 109
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyAudioList:Ljava/util/List;
    if-eqz v11, :L13
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyAudioList:Ljava/util/List;
  .line 110
    invoke-interface { v11 }, Ljava/util/List;->size()I
    move-result v11
    if-lez v11, :L13
    iget-object v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->queryOnlyAudioList:Ljava/util/List;
  .line 111
    invoke-interface { v11, v10 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :L13
    goto :L7
  :L13
  .line 116
    iget-boolean v11, v6, Lcom/luck/picture/lib/config/SelectorConfig;->isGif:Z
    if-nez v11, :L14
  .line 117
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasGif(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :L14
    goto :L7
  :L14
  .line 121
    invoke-virtual { v9 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v11
  .line 122
    invoke-virtual { v9 }, Ljava/io/File;->length()J
    move-result-wide v12
    const-wide/16 v14, 0
    cmp-long v16, v12, v14
    if-gtz v16, :L15
    goto/16 :L7
  :L15
    const-wide/16 v16, 1000
    if-eqz v0, :L16
  .line 128
    invoke-virtual { v11 }, Ljava/lang/String;->getBytes()[B
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/security/MessageDigest;->update([B)V
  .line 129
    new-instance v2, Ljava/math/BigInteger;
    move-wide/from16 v18, v14
    invoke-virtual { v0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object v14
    const/4 v15, 1
    invoke-direct { v2, v15, v14 }, Ljava/math/BigInteger;-><init>(I[B)V
    invoke-virtual { v2 }, Ljava/math/BigInteger;->longValue()J
    move-result-wide v14
    goto :L17
  :L16
    move-wide/from16 v18, v14
  .line 131
    invoke-virtual { v9 }, Ljava/io/File;->lastModified()J
    move-result-wide v14
    div-long v14, v14, v16
  :L17
  .line 133
    invoke-virtual { v4 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->hashCode()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    move-object/from16 v20, v4
    move-object/from16 p1, v5
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/ValueOf;->toLong(Ljava/lang/Object;)J
    move-result-wide v4
  .line 134
    invoke-virtual { v9 }, Ljava/io/File;->lastModified()J
    move-result-wide v21
    move v2, v7
    move/from16 v23, v8
    div-long v7, v21, v16
  .line 137
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v16
    if-eqz v16, :L19
  .line 138
    invoke-static { v1, v11 }, Lcom/luck/picture/lib/utils/MediaUtils;->getVideoSize(Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    move-result-object v16
  .line 139
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getWidth()I
    move-result v17
  .line 140
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getHeight()I
    move-result v21
  .line 141
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getDuration()J
    move-result-wide v24
  :L18
    move-object/from16 v16, v0
    move/from16 v0, v17
    move/from16 v1, v21
    move/from16 v21, v2
    move-object/from16 v17, v3
    move-wide/from16 v2, v24
    goto :L21
  :L19
  .line 142
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result v16
    if-eqz v16, :L20
  .line 143
    invoke-static { v1, v11 }, Lcom/luck/picture/lib/utils/MediaUtils;->getAudioSize(Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    move-result-object v16
  .line 144
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getWidth()I
    move-result v17
  .line 145
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getHeight()I
    move-result v21
  .line 146
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getDuration()J
    move-result-wide v24
    goto :L18
  :L20
  .line 148
    invoke-static { v1, v11 }, Lcom/luck/picture/lib/utils/MediaUtils;->getImageSize(Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/MediaExtraInfo;
    move-result-object v16
  .line 149
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getWidth()I
    move-result v17
  .line 150
    invoke-virtual/range { v16 .. v16 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getHeight()I
    move-result v21
    move-object/from16 v16, v0
    move/from16 v0, v17
    move/from16 v1, v21
    move/from16 v21, v2
    move-object/from16 v17, v3
    move-wide/from16 v2, v18
  :L21
  .line 154
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v22
    if-nez v22, :L23
    invoke-static { v10 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result v22
    if-eqz v22, :L22
    goto :L23
  :L22
    move-wide/from16 v24, v7
    move-object/from16 v22, v9
    goto :L29
  :L23
    move-object/from16 v22, v9
  .line 155
    iget v9, v6, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMinSecond:I
    if-lez v9, :L25
    iget v9, v6, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMinSecond:I
    move-wide/from16 v24, v7
    int-to-long v7, v9
    cmp-long v7, v2, v7
    if-gez v7, :L26
  :L24
    move-object/from16 v1, v17
    goto :L33
  :L25
    move-wide/from16 v24, v7
  :L26
  .line 159
    iget v7, v6, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMaxSecond:I
    if-lez v7, :L27
    iget v7, v6, Lcom/luck/picture/lib/config/SelectorConfig;->filterVideoMaxSecond:I
    int-to-long v7, v7
    cmp-long v7, v2, v7
    if-lez v7, :L27
    goto :L28
  :L27
    cmp-long v7, v2, v18
    if-nez v7, :L29
  :L28
    goto :L24
  :L29
  .line 168
    invoke-static { }, Lcom/luck/picture/lib/entity/LocalMedia;->create()Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v7
  .line 169
    invoke-virtual { v7, v14, v15 }, Lcom/luck/picture/lib/entity/LocalMedia;->setId(J)V
  .line 170
    invoke-virtual { v7, v11 }, Lcom/luck/picture/lib/entity/LocalMedia;->setPath(Ljava/lang/String;)V
  .line 171
    invoke-virtual { v7, v11 }, Lcom/luck/picture/lib/entity/LocalMedia;->setRealPath(Ljava/lang/String;)V
  .line 172
    invoke-virtual/range { v22 .. v22 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v7, v8 }, Lcom/luck/picture/lib/entity/LocalMedia;->setFileName(Ljava/lang/String;)V
  .line 173
    invoke-virtual/range { v20 .. v20 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v7, v8 }, Lcom/luck/picture/lib/entity/LocalMedia;->setParentFolderName(Ljava/lang/String;)V
  .line 174
    invoke-virtual { v7, v2, v3 }, Lcom/luck/picture/lib/entity/LocalMedia;->setDuration(J)V
  .line 175
    iget v2, v6, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-virtual { v7, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setChooseModel(I)V
  .line 176
    invoke-virtual { v7, v10 }, Lcom/luck/picture/lib/entity/LocalMedia;->setMimeType(Ljava/lang/String;)V
  .line 177
    invoke-virtual { v7, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setWidth(I)V
  .line 178
    invoke-virtual { v7, v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setHeight(I)V
  .line 179
    invoke-virtual { v7, v12, v13 }, Lcom/luck/picture/lib/entity/LocalMedia;->setSize(J)V
  .line 180
    invoke-virtual { v7, v4, v5 }, Lcom/luck/picture/lib/entity/LocalMedia;->setBucketId(J)V
    move-wide/from16 v0, v24
  .line 181
    invoke-virtual { v7, v0, v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setDateAddedTime(J)V
  .line 182
    iget-object v0, v6, Lcom/luck/picture/lib/config/SelectorConfig;->onQueryFilterListener:Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;
    if-eqz v0, :L30
  .line 183
    iget-object v0, v6, Lcom/luck/picture/lib/config/SelectorConfig;->onQueryFilterListener:Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;
    invoke-interface { v0, v7 }, Lcom/luck/picture/lib/interfaces/OnQueryFilterListener;->onFilter(Lcom/luck/picture/lib/entity/LocalMedia;)Z
    move-result v0
    if-eqz v0, :L30
    goto :L28
  :L30
  .line 187
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v0
    if-eqz v0, :L31
    goto :L32
  :L31
    const/4 v11, 0
  :L32
    invoke-virtual { v7, v11 }, Lcom/luck/picture/lib/entity/LocalMedia;->setSandboxPath(Ljava/lang/String;)V
    move-object/from16 v1, v17
  .line 188
    invoke-virtual { v1, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L33
    add-int/lit8 v8, v23, 1
    move-object/from16 v5, p1
    move-object v3, v1
    move-object/from16 v0, v16
    move-object/from16 v4, v20
    move/from16 v7, v21
    const/4 v2, 0
    move-object/from16 v1, p0
    goto/16 :L6
  :L34
    move-object v1, v3
    return-object v1
.end method

.method public static loadInAppSandboxFolderFile(Landroid/content/Context;Ljava/lang/String;)Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .registers 5
  .line 39
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/loader/SandboxFileLoader;->loadInAppSandboxFile(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object p0
    if-eqz p0, :L0
  .line 41
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-lez p1, :L0
  .line 42
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/SortUtils;->sortLocalMediaAddedTime(Ljava/util/List;)V
    const/4 p1, 0
  .line 43
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 44
    new-instance v0, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;-><init>()V
  .line 45
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderName(Ljava/lang/String;)V
  .line 46
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  .line 47
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstMimeType(Ljava/lang/String;)V
  .line 48
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getBucketId()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 49
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  .line 50
    invoke-virtual { v0, p0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setData(Ljava/util/ArrayList;)V
    return-object v0
  :L0
    const/4 p0, 0
    return-object p0
.end method
