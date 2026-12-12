.class public final Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "SelectPictureAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;,
    Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nSelectPictureAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SelectPictureAdapter.kt\ncom/ltwoo/estep/module/mine/setting/SelectPictureAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,151:1\n1915#2,2:152\n*S KotlinDebug\n*F\n+ 1 SelectPictureAdapter.kt\ncom/ltwoo/estep/module/mine/setting/SelectPictureAdapter\n*L\n114#1:152,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0002#$B%\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0010J\"\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\u00102\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0002H\u0014J \u0010\u001d\u001a\u00020\u00032\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\u0010H\u0014R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0002X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006%"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;",
    "data",
    "",
    "mActivity",
    "Landroid/app/Activity;",
    "mOnAddDataListener",
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;",
    "<init>",
    "(Ljava/util/List;Landroid/app/Activity;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;)V",
    "getData",
    "()Ljava/util/List;",
    "mDefault",
    "mMaxSelect",
    "",
    "getMMaxSelect",
    "()I",
    "setMMaxSelect",
    "(I)V",
    "mSelectNum",
    "deletePos",
    "",
    "pos",
    "onBindViewHolder",
    "holder",
    "position",
    "item",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "VH",
    "OnAddDataListener",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private final data:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
.end field

.field private final mActivity:Landroid/app/Activity;

.field private final mDefault:Lcom/luck/picture/lib/entity/LocalMedia;

.field private mMaxSelect:I

.field private final mOnAddDataListener:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;

.field private mSelectNum:I

.method public static synthetic $r8$lambda$MYKmvlFeR5qhJWBdA3mePQMXEtw(Landroid/content/Context;Ljava/util/ArrayList;Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onBindViewHolder$lambda$0$0(Landroid/content/Context;Ljava/util/ArrayList;Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;)V
    return-void
.end method

.method public static synthetic $r8$lambda$lp08\u002dpfE\u002d\u002dT95zCpCn\u002dua0uIkgg(Lcom/luck/picture/lib/entity/LocalMedia;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onBindViewHolder$lambda$0(Lcom/luck/picture/lib/entity/LocalMedia;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$sRCxxW\u002dDmDw0mw_MuTTqE84yPaY(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Landroid/app/Activity;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;",
      "Landroid/app/Activity;",
      "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;",
      ")V"
    }
  .end annotation
  .registers 5
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "mActivity"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "mOnAddDataListener"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->data:Ljava/util/List;
  .line 34
    iput-object p2, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mActivity:Landroid/app/Activity;
  .line 35
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mOnAddDataListener:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
  .line 43
    new-instance p1, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-direct { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mDefault:Lcom/luck/picture/lib/entity/LocalMedia;
    const/4 p1, 5
  .line 44
    iput p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mMaxSelect:I
    return-void
.end method

.method public final static synthetic access$getMDefault$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)Lcom/luck/picture/lib/entity/LocalMedia;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mDefault:Lcom/luck/picture/lib/entity/LocalMedia;
    return-object p0
.end method

.method public final static synthetic access$getMOnAddDataListener$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mOnAddDataListener:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
    return-object p0
.end method

.method public final static synthetic access$getMSelectNum$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mSelectNum:I
    return p0
.end method

.method public final static synthetic access$setMSelectNum$p(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;I)V
  .registers 2
  .line 32
    iput p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mSelectNum:I
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/luck/picture/lib/entity/LocalMedia;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;Landroid/view/View;)V
  .registers 6
  .line 65
    iget-object p3, p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mDefault:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-static { p0, p3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    const/4 p3, 1
    if-eqz p0, :L0
  .line 66
    iget-object p0, p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mActivity:Landroid/app/Activity;
    check-cast p0, Landroid/content/Context;
    invoke-static { p0 }, Lcom/luck/picture/lib/basic/PictureSelector;->create(Landroid/content/Context;)Lcom/luck/picture/lib/basic/PictureSelector;
    move-result-object p0
  .line 67
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelector;->openGallery(I)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
  .line 68
    iget p2, p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mMaxSelect:I
    iget v0, p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mSelectNum:I
    sub-int/2addr p2, v0
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->setMaxSelectNum(I)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
  .line 69
    new-instance p2, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$$ExternalSyntheticLambda2;
    invoke-direct { p2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$$ExternalSyntheticLambda2;-><init>()V
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->setCompressEngine(Lcom/luck/picture/lib/engine/CompressFileEngine;)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
    const/16 p2, 14
  .line 85
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->setRecordVideoMaxSecond(I)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
    const/16 p2, 15
  .line 86
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->setFilterVideoMaxSecond(I)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
  .line 87
    invoke-virtual { p0, p3 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->setFilterVideoMinSecond(I)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
  .line 88
    sget-object p2, LGlideImageEngine;->Companion:LGlideImageEngine$Companion;
    invoke-virtual { p2 }, LGlideImageEngine$Companion;->createGlideEngine()LGlideImageEngine;
    move-result-object p2
    check-cast p2, Lcom/luck/picture/lib/engine/ImageEngine;
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->setImageEngine(Lcom/luck/picture/lib/engine/ImageEngine;)Lcom/luck/picture/lib/basic/PictureSelectionModel;
    move-result-object p0
  .line 89
    new-instance p2, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;
    invoke-direct { p2, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$2;-><init>(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;)V
    check-cast p2, Lcom/luck/picture/lib/interfaces/OnResultCallbackListener;
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/basic/PictureSelectionModel;->forResult(Lcom/luck/picture/lib/interfaces/OnResultCallbackListener;)V
    return-void
  :L0
  .line 113
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
  .line 114
    iget-object v0, p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->data:Ljava/util/List;
    check-cast v0, Ljava/lang/Iterable;
  .line 152
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 115
    invoke-virtual { p0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 118
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/basic/PictureSelector;->create(Landroid/content/Context;)Lcom/luck/picture/lib/basic/PictureSelector;
    move-result-object v0
  .line 119
    invoke-virtual { v0 }, Lcom/luck/picture/lib/basic/PictureSelector;->openPreview()Lcom/luck/picture/lib/basic/PictureSelectionPreviewModel;
    move-result-object v0
  .line 120
    sget-object v1, LGlideImageEngine;->Companion:LGlideImageEngine$Companion;
    invoke-virtual { v1 }, LGlideImageEngine$Companion;->createGlideEngine()LGlideImageEngine;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/engine/ImageEngine;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/basic/PictureSelectionPreviewModel;->setImageEngine(Lcom/luck/picture/lib/engine/ImageEngine;)Lcom/luck/picture/lib/basic/PictureSelectionPreviewModel;
    move-result-object v0
  .line 121
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;
    invoke-direct { v1, p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$4;-><init>(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;)V
    check-cast v1, Lcom/luck/picture/lib/interfaces/OnExternalPreviewEventListener;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/basic/PictureSelectionPreviewModel;->setExternalPreviewEventListener(Lcom/luck/picture/lib/interfaces/OnExternalPreviewEventListener;)Lcom/luck/picture/lib/basic/PictureSelectionPreviewModel;
    move-result-object p1
  .line 129
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;->getAbsoluteAdapterPosition()I
    move-result p2
    invoke-virtual { p1, p2, p3, p0 }, Lcom/luck/picture/lib/basic/PictureSelectionPreviewModel;->startActivityPreview(IZLjava/util/ArrayList;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0$0(Landroid/content/Context;Ljava/util/ArrayList;Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;)V
  .registers 3
  .line 70
    sget-object p0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object p0
    invoke-static { p0 }, Ltop/zibin/luban/Luban;->with(Landroid/content/Context;)Ltop/zibin/luban/Luban$Builder;
    move-result-object p0
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Ltop/zibin/luban/Luban$Builder;->load(Ljava/util/List;)Ltop/zibin/luban/Luban$Builder;
    move-result-object p0
    const/16 p1, 100
  .line 71
    invoke-virtual { p0, p1 }, Ltop/zibin/luban/Luban$Builder;->ignoreBy(I)Ltop/zibin/luban/Luban$Builder;
    move-result-object p0
  .line 72
    new-instance p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1;
    invoke-direct { p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$onBindViewHolder$1$1$1;-><init>(Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;)V
    check-cast p1, Ltop/zibin/luban/OnNewCompressListener;
    invoke-virtual { p0, p1 }, Ltop/zibin/luban/Luban$Builder;->setCompressListener(Ltop/zibin/luban/OnNewCompressListener;)Ltop/zibin/luban/Luban$Builder;
    move-result-object p0
  .line 83
    invoke-virtual { p0 }, Ltop/zibin/luban/Luban$Builder;->launch()V
    return-void
.end method

.method private final static onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;Landroid/view/View;)V
  .registers 4
  .line 135
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mOnAddDataListener:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;->getBindingAdapterPosition()I
    move-result v0
    invoke-interface { p2, v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;->onDeleteData(I)V
  .line 136
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;->getBindingAdapterPosition()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->deletePos(I)V
    return-void
.end method

.method public final deletePos(I)V
  .registers 4
  .line 49
    iget v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mSelectNum:I
    iget v1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mMaxSelect:I
    if-ne v0, v1, :L0
  .line 50
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mDefault:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->add(Ljava/lang/Object;)V
  :L0
  .line 52
    iget v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mSelectNum:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mSelectNum:I
  .line 53
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->data:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 54
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->notifyItemRemoved(I)V
    return-void
.end method

.method public final getData()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 33
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->data:Ljava/util/List;
    return-object v0
.end method

.method public final getMMaxSelect()I
  .registers 2
  .line 44
    iget v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mMaxSelect:I
    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 32
    check-cast p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
    check-cast p3, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;ILcom/luck/picture/lib/entity/LocalMedia;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;ILcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
    move-result-object p2
  .line 64
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivImage:Lcom/ltwoo/estep/view/SquareImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v1, p3, p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/luck/picture/lib/entity/LocalMedia;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/SquareImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 134
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivPicDel:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 138
    iget-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mDefault:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-static { p3, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    const-string v0, "ivImage"
    if-eqz p1, :L0
  .line 139
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivImage:Lcom/ltwoo/estep/view/SquareImageView;
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/widget/ImageView;
    iget-object p3, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mActivity:Landroid/app/Activity;
    check-cast p3, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_select_pic:I
    invoke-static { p1, p3, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->setGlideResource(Landroid/widget/ImageView;Landroid/content/Context;I)V
  .line 140
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivPicDel:Landroid/widget/ImageView;
    const/16 p2, 8
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
  :L0
  .line 142
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivImage:Lcom/ltwoo/estep/view/SquareImageView;
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mActivity:Landroid/app/Activity;
    check-cast v0, Landroid/content/Context;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCompressPath()Ljava/lang/String;
    move-result-object p3
    const-string v1, "getCompressPath(...)"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0, p3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->setGlideResource(Landroid/widget/ImageView;Landroid/content/Context;Ljava/lang/String;)V
  .line 143
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivPicDel:Landroid/widget/ImageView;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 32
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
  .registers 5
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 148
    new-instance p1, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;
    const/4 p3, 0
    const/4 v0, 2
    invoke-direct { p1, p2, p3, v0, p3 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$VH;-><init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method

.method public final setMMaxSelect(I)V
  .registers 2
  .line 44
    iput p1, p0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->mMaxSelect:I
    return-void
.end method
