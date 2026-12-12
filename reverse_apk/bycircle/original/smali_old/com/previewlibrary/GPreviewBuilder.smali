.class public final Lcom/previewlibrary/GPreviewBuilder;
.super Ljava/lang/Object;
.source "GPreviewBuilder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
  }
.end annotation

.field private className:Ljava/lang/Class;

.field private intent:Landroid/content/Intent;

.field private mContext:Landroid/app/Activity;

.field private videoClickListener:Lcom/previewlibrary/loader/VideoClickListener;

.method private constructor <init>(Landroid/app/Activity;)V
  .registers 2
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    iput-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
  .line 31
    new-instance p1, Landroid/content/Intent;
    invoke-direct { p1 }, Landroid/content/Intent;-><init>()V
    iput-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    return-void
.end method

.method public static from(Landroid/app/Activity;)Lcom/previewlibrary/GPreviewBuilder;
  .registers 2
  .line 40
    new-instance v0, Lcom/previewlibrary/GPreviewBuilder;
    invoke-direct { v0, p0 }, Lcom/previewlibrary/GPreviewBuilder;-><init>(Landroid/app/Activity;)V
    return-object v0
.end method

.method public static from(Landroidx/fragment/app/Fragment;)Lcom/previewlibrary/GPreviewBuilder;
  .registers 2
  .line 49
    new-instance v0, Lcom/previewlibrary/GPreviewBuilder;
    invoke-virtual { p0 }, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p0
    invoke-direct { v0, p0 }, Lcom/previewlibrary/GPreviewBuilder;-><init>(Landroid/app/Activity;)V
    return-object v0
.end method

.method public setCurrentIndex(I)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 114
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "position"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    return-object p0
.end method

.method public setData(Ljava/util/List;)Lcom/previewlibrary/GPreviewBuilder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Lcom/previewlibrary/enitity/IThumbViewInfo;",
      ">(",
      "Ljava/util/List<",
      "TT;>;)",
      "Lcom/previewlibrary/GPreviewBuilder;"
    }
  .end annotation
  .registers 4
  .line 81
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1, p1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    const-string p1, "imagePaths"
    invoke-virtual { v0, p1, v1 }, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;
    return-object p0
.end method

.method public setDrag(Z)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 134
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "isDrag"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    return-object p0
.end method

.method public setDrag(ZF)Lcom/previewlibrary/GPreviewBuilder;
  .registers 5
  .line 145
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "isDrag"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
  .line 146
    iget-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v0, "sensitivity"
    invoke-virtual { p1, v0, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;
    return-object p0
.end method

.method public setDuration(I)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 176
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "duration"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    return-object p0
.end method

.method public setFullscreen(Z)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 185
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "isFullscreen"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    return-object p0
.end method

.method public setIsScale(Z)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 194
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "isScale"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    return-object p0
.end method

.method public setOnVideoPlayerListener(Lcom/previewlibrary/loader/VideoClickListener;)Lcom/previewlibrary/GPreviewBuilder;
  .registers 2
  .line 202
    iput-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->videoClickListener:Lcom/previewlibrary/loader/VideoClickListener;
    return-object p0
.end method

.method public setSingleData(Lcom/previewlibrary/enitity/IThumbViewInfo;)Lcom/previewlibrary/GPreviewBuilder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<E::",
      "Lcom/previewlibrary/enitity/IThumbViewInfo;",
      ">(TE;)",
      "Lcom/previewlibrary/GPreviewBuilder;"
    }
  .end annotation
  .registers 4
  .line 92
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 93
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 94
    iget-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "imagePaths"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;
    return-object p0
.end method

.method public setSingleFling(Z)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 166
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "isSingleFling"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    return-object p0
.end method

.method public setSingleShowType(Z)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 156
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "isShow"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    return-object p0
.end method

.method public setType(Lcom/previewlibrary/GPreviewBuilder$IndicatorType;)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 124
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "type"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;
    return-object p0
.end method

.method public setUserFragment(Ljava/lang/Class;)Lcom/previewlibrary/GPreviewBuilder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Lcom/previewlibrary/view/BasePhotoFragment;",
      ">;)",
      "Lcom/previewlibrary/GPreviewBuilder;"
    }
  .end annotation
  .registers 4
  .line 104
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    const-string v1, "className"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;
    return-object p0
.end method

.method public start()V
  .registers 4
  .line 210
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->className:Ljava/lang/Class;
    if-nez v0, :L0
  .line 211
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    iget-object v1, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    const-class v2, Lcom/previewlibrary/GPreviewActivity;
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
    goto :L1
  :L0
  .line 213
    iget-object v1, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    iget-object v2, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
  :L1
  .line 215
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->videoClickListener:Lcom/previewlibrary/loader/VideoClickListener;
    sput-object v0, Lcom/previewlibrary/view/BasePhotoFragment;->listener:Lcom/previewlibrary/loader/VideoClickListener;
  .line 216
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    iget-object v1, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    invoke-virtual { v0, v1 }, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
  .line 217
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    const/4 v1, 0
    invoke-virtual { v0, v1, v1 }, Landroid/app/Activity;->overridePendingTransition(II)V
    const/4 v0, 0
  .line 218
    iput-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
  .line 219
    iput-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    return-void
.end method

.method public to(Ljava/lang/Class;)Lcom/previewlibrary/GPreviewBuilder;
  .registers 4
  .line 58
    iput-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->className:Ljava/lang/Class;
  .line 59
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    iget-object v1, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
    return-object p0
.end method

.method public to(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/previewlibrary/GPreviewBuilder;
  .registers 5
  .line 69
    iput-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->className:Ljava/lang/Class;
  .line 70
    iget-object v0, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    iget-object v1, p0, Lcom/previewlibrary/GPreviewBuilder;->mContext:Landroid/app/Activity;
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
  .line 71
    iget-object p1, p0, Lcom/previewlibrary/GPreviewBuilder;->intent:Landroid/content/Intent;
    invoke-virtual { p1, p2 }, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;
    return-object p0
.end method
