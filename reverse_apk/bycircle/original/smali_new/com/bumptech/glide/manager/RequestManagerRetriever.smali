.class public Lcom/bumptech/glide/manager/RequestManagerRetriever;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "RequestManagerRetriever.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
  }
.end annotation

.field private final static DEFAULT_FACTORY:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;

.field private final static FRAGMENT_INDEX_KEY:Ljava/lang/String; = "key"

.field final static FRAGMENT_TAG:Ljava/lang/String; = "com.bumptech.glide.manager"

.field private final static ID_REMOVE_FRAGMENT_MANAGER:I = 1

.field private final static ID_REMOVE_SUPPORT_FRAGMENT_MANAGER:I = 2

.field private final static TAG:Ljava/lang/String; = "RMRetriever"

.field private volatile applicationManager:Lcom/bumptech/glide/RequestManager;

.field private final factory:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;

.field private final frameWaiter:Lcom/bumptech/glide/manager/FrameWaiter;

.field private final handler:Landroid/os/Handler;

.field final pendingRequestManagerFragments:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/app/FragmentManager;",
      "Lcom/bumptech/glide/manager/RequestManagerFragment;",
      ">;"
    }
  .end annotation
.end field

.field final pendingSupportRequestManagerFragments:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroidx/fragment/app/FragmentManager;",
      "Lcom/bumptech/glide/manager/SupportRequestManagerFragment;",
      ">;"
    }
  .end annotation
.end field

.field private final tempBundle:Landroid/os/Bundle;

.field private final tempViewToFragment:Landroidx/collection/ArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/ArrayMap<",
      "Landroid/view/View;",
      "Landroid/app/Fragment;",
      ">;"
    }
  .end annotation
.end field

.field private final tempViewToSupportFragment:Landroidx/collection/ArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/ArrayMap<",
      "Landroid/view/View;",
      "Landroidx/fragment/app/Fragment;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 519
    new-instance v0, Lcom/bumptech/glide/manager/RequestManagerRetriever$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever$1;-><init>()V
    sput-object v0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->DEFAULT_FACTORY:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;Lcom/bumptech/glide/GlideExperiments;)V
  .registers 4
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingRequestManagerFragments:Ljava/util/Map;
  .line 60
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingSupportRequestManagerFragments:Ljava/util/Map;
  .line 70
    new-instance v0, Landroidx/collection/ArrayMap;
    invoke-direct { v0 }, Landroidx/collection/ArrayMap;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToSupportFragment:Landroidx/collection/ArrayMap;
  .line 71
    new-instance v0, Landroidx/collection/ArrayMap;
    invoke-direct { v0 }, Landroidx/collection/ArrayMap;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToFragment:Landroidx/collection/ArrayMap;
  .line 72
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempBundle:Landroid/os/Bundle;
    if-eqz p1, :L0
    goto :L1
  :L0
  .line 80
    sget-object p1, Lcom/bumptech/glide/manager/RequestManagerRetriever;->DEFAULT_FACTORY:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
  :L1
    iput-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->factory:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
  .line 81
    new-instance p1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p1, v0, p0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    iput-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->handler:Landroid/os/Handler;
  .line 83
    invoke-static { p2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->buildFrameWaiter(Lcom/bumptech/glide/GlideExperiments;)Lcom/bumptech/glide/manager/FrameWaiter;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->frameWaiter:Lcom/bumptech/glide/manager/FrameWaiter;
    return-void
.end method

.method private static assertNotDestroyed(Landroid/app/Activity;)V
  .registers 2
  .line 347
    invoke-virtual { p0 }, Landroid/app/Activity;->isDestroyed()Z
    move-result p0
    if-nez p0, :L0
    return-void
  :L0
  .line 348
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "You cannot start a load for a destroyed activity"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static buildFrameWaiter(Lcom/bumptech/glide/GlideExperiments;)Lcom/bumptech/glide/manager/FrameWaiter;
  .registers 2
  .line 87
    sget-boolean v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->HARDWARE_BITMAPS_SUPPORTED:Z
    if-eqz v0, :L2
    sget-boolean v0, Lcom/bumptech/glide/load/resource/bitmap/HardwareConfigState;->BLOCK_HARDWARE_BITMAPS_WHEN_GL_CONTEXT_MIGHT_NOT_BE_INITIALIZED:Z
    if-nez v0, :L0
    goto :L2
  :L0
  .line 91
    const-class v0, Lcom/bumptech/glide/GlideBuilder$WaitForFramesAfterTrimMemory;
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/GlideExperiments;->isEnabled(Ljava/lang/Class;)Z
    move-result p0
    if-eqz p0, :L1
  .line 92
    new-instance p0, Lcom/bumptech/glide/manager/FirstFrameAndAfterTrimMemoryWaiter;
    invoke-direct { p0 }, Lcom/bumptech/glide/manager/FirstFrameAndAfterTrimMemoryWaiter;-><init>()V
    return-object p0
  :L1
  .line 93
    new-instance p0, Lcom/bumptech/glide/manager/FirstFrameWaiter;
    invoke-direct { p0 }, Lcom/bumptech/glide/manager/FirstFrameWaiter;-><init>()V
    return-object p0
  :L2
  .line 89
    new-instance p0, Lcom/bumptech/glide/manager/DoNothingFirstFrameWaiter;
    invoke-direct { p0 }, Lcom/bumptech/glide/manager/DoNothingFirstFrameWaiter;-><init>()V
    return-object p0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
  .registers 2
  .line 336
    instance-of v0, p0, Landroid/app/Activity;
    if-eqz v0, :L0
  .line 337
    check-cast p0, Landroid/app/Activity;
    return-object p0
  :L0
  .line 338
    instance-of v0, p0, Landroid/content/ContextWrapper;
    if-eqz v0, :L1
  .line 339
    check-cast p0, Landroid/content/ContextWrapper;
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p0
    invoke-static { p0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method private findAllFragmentsWithViews(Landroid/app/FragmentManager;Landroidx/collection/ArrayMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/app/FragmentManager;",
      "Landroidx/collection/ArrayMap<",
      "Landroid/view/View;",
      "Landroid/app/Fragment;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 297
    invoke-virtual { p1 }, Landroid/app/FragmentManager;->getFragments()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Fragment;
  .line 298
    invoke-virtual { v0 }, Landroid/app/Fragment;->getView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 299
    invoke-virtual { v0 }, Landroid/app/Fragment;->getView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p2, v1, v0 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 300
    invoke-virtual { v0 }, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;
    move-result-object v0
    invoke-direct { p0, v0, p2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findAllFragmentsWithViews(Landroid/app/FragmentManager;Landroidx/collection/ArrayMap;)V
    goto :L0
  :L1
    return-void
.end method

.method private findAllFragmentsWithViewsPreO(Landroid/app/FragmentManager;Landroidx/collection/ArrayMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/app/FragmentManager;",
      "Landroidx/collection/ArrayMap<",
      "Landroid/view/View;",
      "Landroid/app/Fragment;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 7
    const/4 v0, 0
  :L0
  .line 315
    iget-object v1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempBundle:Landroid/os/Bundle;
    add-int/lit8 v2, v0, 1
    const-string v3, "key"
    invoke-virtual { v1, v3, v0 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  :L1
  .line 318
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempBundle:Landroid/os/Bundle;
    invoke-virtual { p1, v0, v3 }, Landroid/app/FragmentManager;->getFragment(Landroid/os/Bundle;Ljava/lang/String;)Landroid/app/Fragment;
    move-result-object v0
  :L2
    goto :L4
  :L3
    const/4 v0, 0
  :L4
    if-nez v0, :L5
    return-void
  :L5
  .line 325
    invoke-virtual { v0 }, Landroid/app/Fragment;->getView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L6
  .line 326
    invoke-virtual { v0 }, Landroid/app/Fragment;->getView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p2, v1, v0 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 328
    invoke-virtual { v0 }, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;
    move-result-object v0
    invoke-direct { p0, v0, p2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findAllFragmentsWithViews(Landroid/app/FragmentManager;Landroidx/collection/ArrayMap;)V
  :L6
    move v0, v2
    goto :L0
.end method

.method private static findAllSupportFragmentsWithViews(Ljava/util/Collection;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Landroidx/fragment/app/Fragment;",
      ">;",
      "Ljava/util/Map<",
      "Landroid/view/View;",
      "Landroidx/fragment/app/Fragment;",
      ">;)V"
    }
  .end annotation
  .registers 4
    if-nez p0, :L0
    goto :L3
  :L0
  .line 228
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/fragment/app/Fragment;
    if-eqz v0, :L1
  .line 230
    invoke-virtual { v0 }, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;
    move-result-object v1
    if-nez v1, :L2
    goto :L1
  :L2
  .line 233
    invoke-virtual { v0 }, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;
    move-result-object v1
    invoke-interface { p1, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 234
    invoke-virtual { v0 }, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findAllSupportFragmentsWithViews(Ljava/util/Collection;Ljava/util/Map;)V
    goto :L1
  :L3
    return-void
.end method

.method private findFragment(Landroid/view/View;Landroid/app/Activity;)Landroid/app/Fragment;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 266
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToFragment:Landroidx/collection/ArrayMap;
    invoke-virtual { v0 }, Landroidx/collection/ArrayMap;->clear()V
  .line 267
    invoke-virtual { p2 }, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;
    move-result-object v0
    iget-object v1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToFragment:Landroidx/collection/ArrayMap;
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findAllFragmentsWithViews(Landroid/app/FragmentManager;Landroidx/collection/ArrayMap;)V
    const v0, 16908290
  .line 271
    invoke-virtual { p2, v0 }, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object p2
    const/4 v0, 0
  :L0
  .line 273
    invoke-virtual { p1, p2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
  .line 274
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToFragment:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Fragment;
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 278
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v1, v1, Landroid/view/View;
    if-eqz v1, :L2
  .line 279
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    check-cast p1, Landroid/view/View;
    goto :L0
  :L2
  .line 284
    iget-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToFragment:Landroidx/collection/ArrayMap;
    invoke-virtual { p1 }, Landroidx/collection/ArrayMap;->clear()V
    return-object v0
.end method

.method private findSupportFragment(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;)Landroidx/fragment/app/Fragment;
  .registers 5
  .line 240
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToSupportFragment:Landroidx/collection/ArrayMap;
    invoke-virtual { v0 }, Landroidx/collection/ArrayMap;->clear()V
  .line 242
    invoke-virtual { p2 }, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;
    move-result-object v0
    iget-object v1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToSupportFragment:Landroidx/collection/ArrayMap;
  .line 241
    invoke-static { v0, v1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findAllSupportFragmentsWithViews(Ljava/util/Collection;Ljava/util/Map;)V
    const v0, 16908290
  .line 244
    invoke-virtual { p2, v0 }, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;
    move-result-object p2
    const/4 v0, 0
  :L0
  .line 246
    invoke-virtual { p1, p2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
  .line 247
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToSupportFragment:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/fragment/app/Fragment;
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 251
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v1, v1, Landroid/view/View;
    if-eqz v1, :L2
  .line 252
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    check-cast p1, Landroid/view/View;
    goto :L0
  :L2
  .line 258
    iget-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->tempViewToSupportFragment:Landroidx/collection/ArrayMap;
    invoke-virtual { p1 }, Landroidx/collection/ArrayMap;->clear()V
    return-object v0
.end method

.method private fragmentGet(Landroid/content/Context;Landroid/app/FragmentManager;Landroid/app/Fragment;Z)Lcom/bumptech/glide/RequestManager;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 8
  .line 409
    invoke-direct { p0, p2, p3 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->getRequestManagerFragment(Landroid/app/FragmentManager;Landroid/app/Fragment;)Lcom/bumptech/glide/manager/RequestManagerFragment;
    move-result-object p2
  .line 410
    invoke-virtual { p2 }, Lcom/bumptech/glide/manager/RequestManagerFragment;->getRequestManager()Lcom/bumptech/glide/RequestManager;
    move-result-object p3
    if-nez p3, :L1
  .line 413
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object p3
  .line 414
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->factory:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
  .line 416
    invoke-virtual { p2 }, Lcom/bumptech/glide/manager/RequestManagerFragment;->getGlideLifecycle()Lcom/bumptech/glide/manager/ActivityFragmentLifecycle;
    move-result-object v1
    invoke-virtual { p2 }, Lcom/bumptech/glide/manager/RequestManagerFragment;->getRequestManagerTreeNode()Lcom/bumptech/glide/manager/RequestManagerTreeNode;
    move-result-object v2
  .line 415
    invoke-interface { v0, p3, v1, v2, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;->build(Lcom/bumptech/glide/Glide;Lcom/bumptech/glide/manager/Lifecycle;Lcom/bumptech/glide/manager/RequestManagerTreeNode;Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    if-eqz p4, :L0
  .line 421
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->onStart()V
  :L0
  .line 423
    invoke-virtual { p2, p1 }, Lcom/bumptech/glide/manager/RequestManagerFragment;->setRequestManager(Lcom/bumptech/glide/RequestManager;)V
    return-object p1
  :L1
    return-object p3
.end method

.method private getApplicationManager(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
  .catchall { :L0 .. :L3 } :L2
  .registers 6
  .line 99
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->applicationManager:Lcom/bumptech/glide/RequestManager;
    if-nez v0, :L4
  .line 100
    monitor-enter p0
  :L0
  .line 101
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->applicationManager:Lcom/bumptech/glide/RequestManager;
    if-nez v0, :L1
  .line 108
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object v0
  .line 109
    iget-object v1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->factory:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
    new-instance v2, Lcom/bumptech/glide/manager/ApplicationLifecycle;
    invoke-direct { v2 }, Lcom/bumptech/glide/manager/ApplicationLifecycle;-><init>()V
    new-instance v3, Lcom/bumptech/glide/manager/EmptyRequestManagerTreeNode;
    invoke-direct { v3 }, Lcom/bumptech/glide/manager/EmptyRequestManagerTreeNode;-><init>()V
  .line 114
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
  .line 110
    invoke-interface { v1, v0, v2, v3, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;->build(Lcom/bumptech/glide/Glide;Lcom/bumptech/glide/manager/Lifecycle;Lcom/bumptech/glide/manager/RequestManagerTreeNode;Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->applicationManager:Lcom/bumptech/glide/RequestManager;
  :L1
  .line 116
    monitor-exit p0
    goto :L4
  :L2
    move-exception p1
    monitor-exit p0
  :L3
    throw p1
  :L4
  .line 119
    iget-object p1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->applicationManager:Lcom/bumptech/glide/RequestManager;
    return-object p1
.end method

.method private getRequestManagerFragment(Landroid/app/FragmentManager;Landroid/app/Fragment;)Lcom/bumptech/glide/manager/RequestManagerFragment;
  .registers 5
  .line 387
    const-string v0, "com.bumptech.glide.manager"
    invoke-virtual { p1, v0 }, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/manager/RequestManagerFragment;
    if-nez v1, :L0
  .line 389
    iget-object v1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingRequestManagerFragments:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/manager/RequestManagerFragment;
    if-nez v1, :L0
  .line 391
    new-instance v1, Lcom/bumptech/glide/manager/RequestManagerFragment;
    invoke-direct { v1 }, Lcom/bumptech/glide/manager/RequestManagerFragment;-><init>()V
  .line 392
    invoke-virtual { v1, p2 }, Lcom/bumptech/glide/manager/RequestManagerFragment;->setParentFragmentHint(Landroid/app/Fragment;)V
  .line 393
    iget-object p2, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingRequestManagerFragments:Ljava/util/Map;
    invoke-interface { p2, p1, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 394
    invoke-virtual { p1 }, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;
    move-result-object p2
    invoke-virtual { p2, v1, v0 }, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I
  .line 395
    iget-object p2, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->handler:Landroid/os/Handler;
    const/4 v0, 1
    invoke-virtual { p2, v0, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L0
    return-object v1
.end method

.method private getSupportRequestManagerFragment(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
  .registers 5
  .line 444
    const-string v0, "com.bumptech.glide.manager"
    invoke-virtual { p1, v0 }, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
    if-nez v1, :L0
  .line 446
    iget-object v1, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingSupportRequestManagerFragments:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
    if-nez v1, :L0
  .line 448
    new-instance v1, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
    invoke-direct { v1 }, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;-><init>()V
  .line 449
    invoke-virtual { v1, p2 }, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;->setParentFragmentHint(Landroidx/fragment/app/Fragment;)V
  .line 450
    iget-object p2, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingSupportRequestManagerFragments:Ljava/util/Map;
    invoke-interface { p2, p1, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 451
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object p2
    invoke-virtual { p2, v1, v0 }, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object p2
    invoke-virtual { p2 }, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
  .line 452
    iget-object p2, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->handler:Landroid/os/Handler;
    const/4 v0, 2
    invoke-virtual { p2, v0, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L0
    return-object v1
.end method

.method private static isActivityVisible(Landroid/content/Context;)Z
  .registers 1
  .line 436
    invoke-static { p0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    if-eqz p0, :L1
  .line 437
    invoke-virtual { p0 }, Landroid/app/Activity;->isFinishing()Z
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method private supportFragmentGet(Landroid/content/Context;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Z)Lcom/bumptech/glide/RequestManager;
  .registers 8
  .line 464
    invoke-direct { p0, p2, p3 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->getSupportRequestManagerFragment(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
    move-result-object p2
  .line 465
    invoke-virtual { p2 }, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;->getRequestManager()Lcom/bumptech/glide/RequestManager;
    move-result-object p3
    if-nez p3, :L1
  .line 468
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object p3
  .line 469
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->factory:Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;
  .line 471
    invoke-virtual { p2 }, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;->getGlideLifecycle()Lcom/bumptech/glide/manager/ActivityFragmentLifecycle;
    move-result-object v1
    invoke-virtual { p2 }, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;->getRequestManagerTreeNode()Lcom/bumptech/glide/manager/RequestManagerTreeNode;
    move-result-object v2
  .line 470
    invoke-interface { v0, p3, v1, v2, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever$RequestManagerFactory;->build(Lcom/bumptech/glide/Glide;Lcom/bumptech/glide/manager/Lifecycle;Lcom/bumptech/glide/manager/RequestManagerTreeNode;Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    if-eqz p4, :L0
  .line 476
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->onStart()V
  :L0
  .line 478
    invoke-virtual { p2, p1 }, Lcom/bumptech/glide/manager/SupportRequestManagerFragment;->setRequestManager(Lcom/bumptech/glide/RequestManager;)V
    return-object p1
  :L1
    return-object p3
.end method

.method public get(Landroid/app/Activity;)Lcom/bumptech/glide/RequestManager;
  .registers 5
  .line 178
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnBackgroundThread()Z
    move-result v0
    if-eqz v0, :L0
  .line 179
    invoke-virtual { p1 }, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L0
  .line 180
    instance-of v0, p1, Landroidx/fragment/app/FragmentActivity;
    if-eqz v0, :L1
  .line 181
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L1
  .line 183
    invoke-static { p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->assertNotDestroyed(Landroid/app/Activity;)V
  .line 184
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->frameWaiter:Lcom/bumptech/glide/manager/FrameWaiter;
    invoke-interface { v0, p1 }, Lcom/bumptech/glide/manager/FrameWaiter;->registerSelf(Landroid/app/Activity;)V
  .line 185
    invoke-virtual { p1 }, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;
    move-result-object v0
    const/4 v1, 0
  .line 186
    invoke-static { p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->isActivityVisible(Landroid/content/Context;)Z
    move-result v2
    invoke-direct { p0, p1, v0, v1, v2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->fragmentGet(Landroid/content/Context;Landroid/app/FragmentManager;Landroid/app/Fragment;Z)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
.end method

.method public get(Landroid/app/Fragment;)Lcom/bumptech/glide/RequestManager;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 357
    invoke-virtual { p1 }, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L2
  .line 361
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnBackgroundThread()Z
    move-result v0
    if-nez v0, :L1
  .line 368
    invoke-virtual { p1 }, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L0
  .line 369
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->frameWaiter:Lcom/bumptech/glide/manager/FrameWaiter;
    invoke-virtual { p1 }, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/bumptech/glide/manager/FrameWaiter;->registerSelf(Landroid/app/Activity;)V
  :L0
  .line 371
    invoke-virtual { p1 }, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;
    move-result-object v0
  .line 372
    invoke-virtual { p1 }, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/app/Fragment;->isVisible()Z
    move-result v2
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->fragmentGet(Landroid/content/Context;Landroid/app/FragmentManager;Landroid/app/Fragment;Z)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L1
  .line 362
    invoke-virtual { p1 }, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L2
  .line 358
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "You cannot start a load on a fragment before it is attached"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
  .registers 4
    if-eqz p1, :L3
  .line 126
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnMainThread()Z
    move-result v0
    if-eqz v0, :L2
    instance-of v0, p1, Landroid/app/Application;
    if-nez v0, :L2
  .line 127
    instance-of v0, p1, Landroidx/fragment/app/FragmentActivity;
    if-eqz v0, :L0
  .line 128
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L0
  .line 129
    instance-of v0, p1, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 130
    check-cast p1, Landroid/app/Activity;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/app/Activity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L1
  .line 131
    instance-of v0, p1, Landroid/content/ContextWrapper;
    if-eqz v0, :L2
    move-object v0, p1
    check-cast v0, Landroid/content/ContextWrapper;
  .line 135
    invoke-virtual { v0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :L2
  .line 136
    invoke-virtual { v0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L2
  .line 140
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->getApplicationManager(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L3
  .line 125
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "You cannot start a load on a null Context"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public get(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
  .registers 4
  .line 193
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnBackgroundThread()Z
    move-result v0
    if-eqz v0, :L0
  .line 194
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L0
  .line 197
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 199
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "Unable to obtain a request manager for a view without a Context"
  .line 198
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 200
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L1
  .line 203
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L1
  .line 210
    instance-of v1, v0, Landroidx/fragment/app/FragmentActivity;
    if-eqz v1, :L3
  .line 211
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findSupportFragment(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;)Landroidx/fragment/app/Fragment;
    move-result-object p1
    if-eqz p1, :L2
  .line 212
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L2
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L3
  .line 216
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->findFragment(Landroid/view/View;Landroid/app/Activity;)Landroid/app/Fragment;
    move-result-object p1
    if-nez p1, :L4
  .line 218
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/app/Activity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L4
  .line 220
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
.end method

.method public get(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
  .registers 5
  .line 158
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "You cannot start a load on a fragment before it is attached or after it is destroyed"
  .line 157
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 160
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnBackgroundThread()Z
    move-result v0
    if-eqz v0, :L0
  .line 161
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L0
  .line 167
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    if-eqz v0, :L1
  .line 168
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->frameWaiter:Lcom/bumptech/glide/manager/FrameWaiter;
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/bumptech/glide/manager/FrameWaiter;->registerSelf(Landroid/app/Activity;)V
  :L1
  .line 170
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
  .line 171
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->isVisible()Z
    move-result v2
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->supportFragmentGet(Landroid/content/Context;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Z)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
.end method

.method public get(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
  .registers 5
  .line 145
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnBackgroundThread()Z
    move-result v0
    if-eqz v0, :L0
  .line 146
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->get(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
  :L0
  .line 148
    invoke-static { p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->assertNotDestroyed(Landroid/app/Activity;)V
  .line 149
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->frameWaiter:Lcom/bumptech/glide/manager/FrameWaiter;
    invoke-interface { v0, p1 }, Lcom/bumptech/glide/manager/FrameWaiter;->registerSelf(Landroid/app/Activity;)V
  .line 150
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
    const/4 v1, 0
  .line 151
    invoke-static { p1 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->isActivityVisible(Landroid/content/Context;)Z
    move-result v2
    invoke-direct { p0, p1, v0, v1, v2 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->supportFragmentGet(Landroid/content/Context;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Z)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    return-object p1
.end method

.method getRequestManagerFragment(Landroid/app/Activity;)Lcom/bumptech/glide/manager/RequestManagerFragment;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 380
    invoke-virtual { p1 }, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;
    move-result-object p1
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->getRequestManagerFragment(Landroid/app/FragmentManager;Landroid/app/Fragment;)Lcom/bumptech/glide/manager/RequestManagerFragment;
    move-result-object p1
    return-object p1
.end method

.method getSupportRequestManagerFragment(Landroidx/fragment/app/FragmentManager;)Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
  .registers 3
    const/4 v0, 0
  .line 430
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/manager/RequestManagerRetriever;->getSupportRequestManagerFragment(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/manager/SupportRequestManagerFragment;
    move-result-object p1
    return-object p1
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .registers 7
  .line 488
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v2, 2
    if-eq v0, v2, :L0
    const/4 p1, 0
    const/4 v1, 0
    move-object v0, p1
    goto :L3
  :L0
  .line 495
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Landroidx/fragment/app/FragmentManager;
  .line 497
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingSupportRequestManagerFragments:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    goto :L2
  :L1
  .line 490
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Landroid/app/FragmentManager;
  .line 492
    iget-object v0, p0, Lcom/bumptech/glide/manager/RequestManagerRetriever;->pendingRequestManagerFragments:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  :L2
    move-object v4, v0
    move-object v0, p1
    move-object p1, v4
  :L3
    if-eqz v1, :L4
    if-nez p1, :L4
    const/4 p1, 5
  .line 503
    const-string v2, "RMRetriever"
    invoke-static { v2, p1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L4
  .line 504
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v3, "Failed to remove expected request manager fragment, manager: "
    invoke-direct { p1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    return v1
.end method
