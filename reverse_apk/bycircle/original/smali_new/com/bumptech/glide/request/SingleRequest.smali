.class public final Lcom/bumptech/glide/request/SingleRequest;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/Request;
.implements Lcom/bumptech/glide/request/target/SizeReadyCallback;
.implements Lcom/bumptech/glide/request/ResourceCallback;
.source "SingleRequest.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/request/SingleRequest$Status;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/Request;",
    "Lcom/bumptech/glide/request/target/SizeReadyCallback;",
    "Lcom/bumptech/glide/request/ResourceCallback;"
  }
.end annotation

.field private final static GLIDE_TAG:Ljava/lang/String; = "Glide"

.field private final static IS_VERBOSE_LOGGABLE:Z = false

.field private final static TAG:Ljava/lang/String; = "Request"

.field private final animationFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "-TR;>;"
    }
  .end annotation
.end field

.field private final callbackExecutor:Ljava/util/concurrent/Executor;

.field private final context:Landroid/content/Context;

.field private volatile engine:Lcom/bumptech/glide/load/engine/Engine;

.field private errorDrawable:Landroid/graphics/drawable/Drawable;

.field private fallbackDrawable:Landroid/graphics/drawable/Drawable;

.field private final glideContext:Lcom/bumptech/glide/GlideContext;

.field private height:I

.field private isCallingCallbacks:Z

.field private loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;

.field private final model:Ljava/lang/Object;

.field private final overrideHeight:I

.field private final overrideWidth:I

.field private placeholderDrawable:Landroid/graphics/drawable/Drawable;

.field private final priority:Lcom/bumptech/glide/Priority;

.field private final requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;

.field private final requestListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/request/RequestListener<",
      "TR;>;>;"
    }
  .end annotation
.end field

.field private final requestLock:Ljava/lang/Object;

.field private final requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/BaseRequestOptions<",
      "*>;"
    }
  .end annotation
.end field

.field private requestOrigin:Ljava/lang/RuntimeException;

.field private resource:Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TR;>;"
    }
  .end annotation
.end field

.field private startTime:J

.field private final stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;

.field private status:Lcom/bumptech/glide/request/SingleRequest$Status;

.field private final tag:Ljava/lang/String;

.field private final target:Lcom/bumptech/glide/request/target/Target;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/target/Target<",
      "TR;>;"
    }
  .end annotation
.end field

.field private final targetListener:Lcom/bumptech/glide/request/RequestListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/RequestListener<",
      "TR;>;"
    }
  .end annotation
.end field

.field private final transcodeClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TR;>;"
    }
  .end annotation
.end field

.field private width:I

.method static constructor <clinit>()V
  .registers 2
  .line 41
    const-string v0, "Request"
    const/4 v1, 2
    invoke-static { v0, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    sput-boolean v0, Lcom/bumptech/glide/request/SingleRequest;->IS_VERBOSE_LOGGABLE:Z
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Class;Lcom/bumptech/glide/request/BaseRequestOptions;IILcom/bumptech/glide/Priority;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/request/RequestListener;Ljava/util/List;Lcom/bumptech/glide/request/RequestCoordinator;Lcom/bumptech/glide/load/engine/Engine;Lcom/bumptech/glide/request/transition/TransitionFactory;Ljava/util/concurrent/Executor;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/GlideContext;",
      "Ljava/lang/Object;",
      "Ljava/lang/Object;",
      "Ljava/lang/Class<",
      "TR;>;",
      "Lcom/bumptech/glide/request/BaseRequestOptions<",
      "*>;II",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/request/target/Target<",
      "TR;>;",
      "Lcom/bumptech/glide/request/RequestListener<",
      "TR;>;",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/request/RequestListener<",
      "TR;>;>;",
      "Lcom/bumptech/glide/request/RequestCoordinator;",
      "Lcom/bumptech/glide/load/engine/Engine;",
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "-TR;>;",
      "Ljava/util/concurrent/Executor;",
      ")V"
    }
  .end annotation
  .registers 18
  .line 188
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 59
    sget-boolean v0, Lcom/bumptech/glide/request/SingleRequest;->IS_VERBOSE_LOGGABLE:Z
    if-eqz v0, :L0
    invoke-super { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->tag:Ljava/lang/String;
  .line 61
    invoke-static { }, Lcom/bumptech/glide/util/pool/StateVerifier;->newInstance()Lcom/bumptech/glide/util/pool/StateVerifier;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
  .line 189
    iput-object p3, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
  .line 190
    iput-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->context:Landroid/content/Context;
  .line 191
    iput-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->glideContext:Lcom/bumptech/glide/GlideContext;
  .line 192
    iput-object p4, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
  .line 193
    iput-object p5, p0, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
  .line 194
    iput-object p6, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 195
    iput p7, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
  .line 196
    iput p8, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
  .line 197
    iput-object p9, p0, Lcom/bumptech/glide/request/SingleRequest;->priority:Lcom/bumptech/glide/Priority;
  .line 198
    iput-object p10, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
  .line 199
    iput-object p11, p0, Lcom/bumptech/glide/request/SingleRequest;->targetListener:Lcom/bumptech/glide/request/RequestListener;
  .line 200
    iput-object p12, p0, Lcom/bumptech/glide/request/SingleRequest;->requestListeners:Ljava/util/List;
  .line 201
    iput-object p13, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
  .line 202
    iput-object p14, p0, Lcom/bumptech/glide/request/SingleRequest;->engine:Lcom/bumptech/glide/load/engine/Engine;
    move-object/from16 p1, p15
  .line 203
    iput-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->animationFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
    move-object/from16 p1, p16
  .line 204
    iput-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->callbackExecutor:Ljava/util/concurrent/Executor;
  .line 205
    sget-object p1, Lcom/bumptech/glide/request/SingleRequest$Status;->PENDING:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
  .line 207
    iget-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOrigin:Ljava/lang/RuntimeException;
    if-nez p1, :L2
    invoke-virtual { p2 }, Lcom/bumptech/glide/GlideContext;->getExperiments()Lcom/bumptech/glide/GlideExperiments;
    move-result-object p1
    const-class p2, Lcom/bumptech/glide/GlideBuilder$LogRequestOrigins;
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/GlideExperiments;->isEnabled(Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L2
  .line 208
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Glide request origin trace"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    iput-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOrigin:Ljava/lang/RuntimeException;
  :L2
    return-void
.end method

.method private assertNotCallingCallbacks()V
  .registers 3
  .line 288
    iget-boolean v0, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 289
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "You can't start or clear loads in RequestListener or Target callbacks. If you're trying to start a fallback request when a load fails, use RequestBuilder#error(RequestBuilder). Otherwise consider posting your into() or clear() calls to the main thread using a Handler instead."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private canNotifyCleared()Z
  .registers 2
  .line 495
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->canNotifyCleared(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method private canNotifyStatusChanged()Z
  .registers 2
  .line 500
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->canNotifyStatusChanged(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method private canSetResource()Z
  .registers 2
  .line 490
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->canSetImage(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method private cancel()V
  .registers 2
  .line 276
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->assertNotCallingCallbacks()V
  .line 277
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v0 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 278
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/target/Target;->removeCallback(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  .line 279
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    if-eqz v0, :L0
  .line 280
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/Engine$LoadStatus;->cancel()V
    const/4 v0, 0
  .line 281
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  :L0
    return-void
.end method

.method private getErrorDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 371
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->errorDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 372
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getErrorPlaceholder()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->errorDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 373
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getErrorId()I
    move-result v0
    if-lez v0, :L0
  .line 374
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getErrorId()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/SingleRequest;->loadDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->errorDrawable:Landroid/graphics/drawable/Drawable;
  :L0
  .line 377
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->errorDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method private getFallbackDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 393
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 394
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getFallbackDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 395
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getFallbackId()I
    move-result v0
    if-lez v0, :L0
  .line 396
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getFallbackId()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/SingleRequest;->loadDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
  :L0
  .line 399
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method private getPlaceholderDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 382
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 383
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getPlaceholderDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 384
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getPlaceholderId()I
    move-result v0
    if-lez v0, :L0
  .line 385
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getPlaceholderId()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/SingleRequest;->loadDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
  :L0
  .line 388
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method private isFirstReadyResource()Z
  .registers 2
  .line 505
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0 }, Lcom/bumptech/glide/request/RequestCoordinator;->getRoot()Lcom/bumptech/glide/request/RequestCoordinator;
    move-result-object v0
    invoke-interface { v0 }, Lcom/bumptech/glide/request/RequestCoordinator;->isAnyResourceSet()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method private loadDrawable(I)Landroid/graphics/drawable/Drawable;
  .registers 4
  .line 405
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
  :L1
  .line 406
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->glideContext:Lcom/bumptech/glide/GlideContext;
    invoke-static { v1, p1, v0 }, Lcom/bumptech/glide/load/resource/drawable/DrawableDecoderCompat;->getDrawable(Landroid/content/Context;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    return-object p1
.end method

.method private logV(Ljava/lang/String;)V
  .registers 3
  .line 758
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " this: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->tag:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "Request"
    invoke-static { v0, p1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private static maybeApplySizeMultiplier(IF)I
  .registers 3
    const/high16 v0, -32768
    if-ne p0, v0, :L0
    return p0
  :L0
    int-to-float p0, p0
    mul-float/2addr p1, p0
  .line 485
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p0
    return p0
.end method

.method private notifyLoadFailed()V
  .registers 2
  .line 517
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L0
  .line 518
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->onRequestFailed(Lcom/bumptech/glide/request/Request;)V
  :L0
    return-void
.end method

.method private notifyLoadSuccess()V
  .registers 2
  .line 510
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestCoordinator:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L0
  .line 511
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->onRequestSuccess(Lcom/bumptech/glide/request/Request;)V
  :L0
    return-void
.end method

.method public static obtain(Landroid/content/Context;Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Class;Lcom/bumptech/glide/request/BaseRequestOptions;IILcom/bumptech/glide/Priority;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/request/RequestListener;Ljava/util/List;Lcom/bumptech/glide/request/RequestCoordinator;Lcom/bumptech/glide/load/engine/Engine;Lcom/bumptech/glide/request/transition/TransitionFactory;Ljava/util/concurrent/Executor;)Lcom/bumptech/glide/request/SingleRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/GlideContext;",
      "Ljava/lang/Object;",
      "Ljava/lang/Object;",
      "Ljava/lang/Class<",
      "TR;>;",
      "Lcom/bumptech/glide/request/BaseRequestOptions<",
      "*>;II",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/request/target/Target<",
      "TR;>;",
      "Lcom/bumptech/glide/request/RequestListener<",
      "TR;>;",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/request/RequestListener<",
      "TR;>;>;",
      "Lcom/bumptech/glide/request/RequestCoordinator;",
      "Lcom/bumptech/glide/load/engine/Engine;",
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "-TR;>;",
      "Ljava/util/concurrent/Executor;",
      ")",
      "Lcom/bumptech/glide/request/SingleRequest<",
      "TR;>;"
    }
  .end annotation
  .registers 33
  .line 151
    new-instance v0, Lcom/bumptech/glide/request/SingleRequest;
    move-object/from16 v1, p0
    move-object/from16 v2, p1
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move-object/from16 v5, p4
    move-object/from16 v6, p5
    move/from16 v7, p6
    move/from16 v8, p7
    move-object/from16 v9, p8
    move-object/from16 v10, p9
    move-object/from16 v11, p10
    move-object/from16 v12, p11
    move-object/from16 v13, p12
    move-object/from16 v14, p13
    move-object/from16 v15, p14
    move-object/from16 v16, p15
    invoke-direct/range { v0 .. v16 }, Lcom/bumptech/glide/request/SingleRequest;-><init>(Landroid/content/Context;Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Class;Lcom/bumptech/glide/request/BaseRequestOptions;IILcom/bumptech/glide/Priority;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/request/RequestListener;Ljava/util/List;Lcom/bumptech/glide/request/RequestCoordinator;Lcom/bumptech/glide/load/engine/Engine;Lcom/bumptech/glide/request/transition/TransitionFactory;Ljava/util/concurrent/Executor;)V
    return-object v0
.end method

.method private onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;I)V
  .catchall { :L0 .. :L2 } :L11
  .catchall { :L3 .. :L9 } :L10
  .catchall { :L9 .. :L12 } :L11
  .registers 11
    const-string v0, "Load failed for "
  .line 661
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v1 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 662
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v1
  :L0
  .line 663
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->requestOrigin:Ljava/lang/RuntimeException;
    invoke-virtual { p1, v2 }, Lcom/bumptech/glide/load/engine/GlideException;->setOrigin(Ljava/lang/Exception;)V
  .line 664
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->glideContext:Lcom/bumptech/glide/GlideContext;
    invoke-virtual { v2 }, Lcom/bumptech/glide/GlideContext;->getLogLevel()I
    move-result v2
    if-gt v2, p2, :L1
  .line 666
    const-string p2, "Glide"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " with size ["
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lcom/bumptech/glide/request/SingleRequest;->width:I
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string/jumbo v3, "x"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lcom/bumptech/glide/request/SingleRequest;->height:I
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "]"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p2, v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const/4 p2, 4
    if-gt v2, p2, :L1
  .line 669
    const-string p2, "Glide"
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/load/engine/GlideException;->logRootCauses(Ljava/lang/String;)V
  :L1
    const/4 p2, 0
  .line 673
    iput-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  .line 674
    sget-object p2, Lcom/bumptech/glide/request/SingleRequest$Status;->FAILED:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    const/4 p2, 1
  .line 676
    iput-boolean p2, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
  :L2
    const/4 v0, 0
  :L3
  .line 680
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->requestListeners:Ljava/util/List;
    if-eqz v2, :L5
  .line 681
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v3, v0
  :L4
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L6
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/bumptech/glide/request/RequestListener;
  .line 682
    iget-object v5, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    iget-object v6, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
  .line 683
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->isFirstReadyResource()Z
    move-result v7
    invoke-interface { v4, p1, v5, v6, v7 }, Lcom/bumptech/glide/request/RequestListener;->onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Z)Z
    move-result v4
    or-int/2addr v3, v4
    goto :L4
  :L5
    move v3, v0
  :L6
  .line 686
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->targetListener:Lcom/bumptech/glide/request/RequestListener;
    if-eqz v2, :L7
    iget-object v4, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    iget-object v5, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
  .line 688
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->isFirstReadyResource()Z
    move-result v6
    invoke-interface { v2, p1, v4, v5, v6 }, Lcom/bumptech/glide/request/RequestListener;->onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Z)Z
    move-result p1
    if-eqz p1, :L7
    goto :L8
  :L7
    move p2, v0
  :L8
    or-int p1, v3, p2
    if-nez p1, :L9
  .line 691
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->setErrorPlaceholder()V
  :L9
  .line 694
    iput-boolean v0, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
  .line 697
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->notifyLoadFailed()V
  .line 698
    monitor-exit v1
    return-void
  :L10
    move-exception p1
  .line 694
    iput-boolean v0, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
    throw p1
  :L11
    move-exception p1
  .line 698
    monitor-exit v1
  :L12
    throw p1
.end method

.method private onResourceReady(Lcom/bumptech/glide/load/engine/Resource;Ljava/lang/Object;Lcom/bumptech/glide/load/DataSource;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TR;>;TR;",
      "Lcom/bumptech/glide/load/DataSource;",
      "Z)V"
    }
  .end annotation
  .catchall { :L1 .. :L7 } :L8
  .registers 13
  .line 602
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->isFirstReadyResource()Z
    move-result v5
  .line 603
    sget-object p4, Lcom/bumptech/glide/request/SingleRequest$Status;->COMPLETE:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object p4, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
  .line 604
    iput-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->resource:Lcom/bumptech/glide/load/engine/Resource;
  .line 606
    iget-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->glideContext:Lcom/bumptech/glide/GlideContext;
    invoke-virtual { p1 }, Lcom/bumptech/glide/GlideContext;->getLogLevel()I
    move-result p1
    const/4 p4, 3
    if-gt p1, p4, :L0
  .line 607
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p4, "Finished loading "
    invoke-direct { p1, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 610
    invoke-virtual { p2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object p4
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " from "
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " for "
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object p4, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " with size ["
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget p4, p0, Lcom/bumptech/glide/request/SingleRequest;->width:I
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string/jumbo p4, "x"
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget p4, p0, Lcom/bumptech/glide/request/SingleRequest;->height:I
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, "] in "
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-wide v0, p0, Lcom/bumptech/glide/request/SingleRequest;->startTime:J
  .line 620
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " ms"
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 607
    const-string p4, "Glide"
    invoke-static { p4, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    const/4 p1, 1
  .line 624
    iput-boolean p1, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
    const/4 p4, 0
  :L1
  .line 627
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestListeners:Ljava/util/List;
    if-eqz v0, :L3
  .line 628
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v7, p4
  :L2
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/request/RequestListener;
  .line 629
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    iget-object v3, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    move-object v1, p2
    move-object v4, p3
  .line 630
    invoke-interface/range { v0 .. v5 }, Lcom/bumptech/glide/request/RequestListener;->onResourceReady(Ljava/lang/Object;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
    move-result p2
    or-int/2addr v7, p2
    move-object p2, v1
    move-object p3, v4
    goto :L2
  :L3
    move v7, p4
  :L4
    move-object v1, p2
    move-object v4, p3
  .line 633
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->targetListener:Lcom/bumptech/glide/request/RequestListener;
    if-eqz v0, :L5
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    iget-object v3, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
  .line 635
    invoke-interface/range { v0 .. v5 }, Lcom/bumptech/glide/request/RequestListener;->onResourceReady(Ljava/lang/Object;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
    move-result p2
    if-eqz p2, :L5
    goto :L6
  :L5
    move p1, p4
  :L6
    or-int/2addr p1, v7
    if-nez p1, :L7
  .line 638
    iget-object p1, p0, Lcom/bumptech/glide/request/SingleRequest;->animationFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
    invoke-interface { p1, v4, v5 }, Lcom/bumptech/glide/request/transition/TransitionFactory;->build(Lcom/bumptech/glide/load/DataSource;Z)Lcom/bumptech/glide/request/transition/Transition;
    move-result-object p1
  .line 639
    iget-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    invoke-interface { p2, v1, p1 }, Lcom/bumptech/glide/request/target/Target;->onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
  :L7
  .line 642
    iput-boolean p4, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
  .line 645
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->notifyLoadSuccess()V
    return-void
  :L8
    move-exception v0
    move-object p1, v0
  .line 642
    iput-boolean p4, p0, Lcom/bumptech/glide/request/SingleRequest;->isCallingCallbacks:Z
    throw p1
.end method

.method private setErrorPlaceholder()V
  .registers 3
  .line 411
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->canNotifyStatusChanged()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 416
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    if-nez v0, :L1
  .line 417
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->getFallbackDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    if-nez v0, :L3
  .line 421
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->getErrorDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L3
    if-nez v0, :L4
  .line 425
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->getPlaceholderDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L4
  .line 427
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    invoke-interface { v1, v0 }, Lcom/bumptech/glide/request/target/Target;->onLoadFailed(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public begin()V
  .catchall { :L0 .. :L13 } :L12
  .registers 6
    const-string v0, "finished run method in "
  .line 214
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v1
  :L0
  .line 215
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->assertNotCallingCallbacks()V
  .line 216
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v2 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 217
    invoke-static { }, Lcom/bumptech/glide/util/LogTime;->getLogTime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/bumptech/glide/request/SingleRequest;->startTime:J
  .line 218
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    if-nez v2, :L4
  .line 219
    iget v0, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
    iget v2, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
    invoke-static { v0, v2 }, Lcom/bumptech/glide/util/Util;->isValidDimensions(II)Z
    move-result v0
    if-eqz v0, :L1
  .line 220
    iget v0, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
    iput v0, p0, Lcom/bumptech/glide/request/SingleRequest;->width:I
  .line 221
    iget v0, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
    iput v0, p0, Lcom/bumptech/glide/request/SingleRequest;->height:I
  :L1
  .line 225
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->getFallbackDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L2
    const/4 v0, 5
    goto :L3
  :L2
    const/4 v0, 3
  :L3
  .line 226
    new-instance v2, Lcom/bumptech/glide/load/engine/GlideException;
    const-string v3, "Received null model"
    invoke-direct { v2, v3 }, Lcom/bumptech/glide/load/engine/GlideException;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v2, v0 }, Lcom/bumptech/glide/request/SingleRequest;->onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;I)V
  .line 227
    monitor-exit v1
    return-void
  :L4
  .line 230
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v3, Lcom/bumptech/glide/request/SingleRequest$Status;->RUNNING:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-eq v2, v3, :L11
  .line 240
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v3, Lcom/bumptech/glide/request/SingleRequest$Status;->COMPLETE:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v2, v3, :L5
  .line 241
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->resource:Lcom/bumptech/glide/load/engine/Resource;
    sget-object v2, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;
    const/4 v3, 0
    invoke-virtual { p0, v0, v2, v3 }, Lcom/bumptech/glide/request/SingleRequest;->onResourceReady(Lcom/bumptech/glide/load/engine/Resource;Lcom/bumptech/glide/load/DataSource;Z)V
  .line 243
    monitor-exit v1
    return-void
  :L5
  .line 249
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->WAITING_FOR_SIZE:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
  .line 250
    iget v2, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
    iget v3, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
    invoke-static { v2, v3 }, Lcom/bumptech/glide/util/Util;->isValidDimensions(II)Z
    move-result v2
    if-eqz v2, :L6
  .line 251
    iget v2, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
    iget v3, p0, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
    invoke-virtual { p0, v2, v3 }, Lcom/bumptech/glide/request/SingleRequest;->onSizeReady(II)V
    goto :L7
  :L6
  .line 253
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    invoke-interface { v2, p0 }, Lcom/bumptech/glide/request/target/Target;->getSize(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  :L7
  .line 256
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v3, Lcom/bumptech/glide/request/SingleRequest$Status;->RUNNING:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-eq v2, v3, :L8
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v3, Lcom/bumptech/glide/request/SingleRequest$Status;->WAITING_FOR_SIZE:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v2, v3, :L9
  :L8
  .line 257
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->canNotifyStatusChanged()Z
    move-result v2
    if-eqz v2, :L9
  .line 258
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->getPlaceholderDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-interface { v2, v3 }, Lcom/bumptech/glide/request/target/Target;->onLoadStarted(Landroid/graphics/drawable/Drawable;)V
  :L9
  .line 260
    sget-boolean v2, Lcom/bumptech/glide/request/SingleRequest;->IS_VERBOSE_LOGGABLE:Z
    if-eqz v2, :L10
  .line 261
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v3, p0, Lcom/bumptech/glide/request/SingleRequest;->startTime:J
    invoke-static { v3, v4 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/SingleRequest;->logV(Ljava/lang/String;)V
  :L10
  .line 263
    monitor-exit v1
    return-void
  :L11
  .line 231
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v2, "Cannot restart a running request"
    invoke-direct { v0, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L12
    move-exception v0
  .line 263
    monitor-exit v1
  :L13
    throw v0
.end method

.method public clear()V
  .catchall { :L0 .. :L5 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 5
  .line 308
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 309
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->assertNotCallingCallbacks()V
  .line 310
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v1 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 311
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->CLEARED:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v1, v2, :L1
  .line 312
    monitor-exit v0
    return-void
  :L1
  .line 314
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->cancel()V
  .line 316
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->resource:Lcom/bumptech/glide/load/engine/Resource;
    const/4 v2, 0
    if-eqz v1, :L2
  .line 318
    iput-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->resource:Lcom/bumptech/glide/load/engine/Resource;
    goto :L3
  :L2
    move-object v1, v2
  :L3
  .line 320
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->canNotifyCleared()Z
    move-result v2
    if-eqz v2, :L4
  .line 321
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->target:Lcom/bumptech/glide/request/target/Target;
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->getPlaceholderDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-interface { v2, v3 }, Lcom/bumptech/glide/request/target/Target;->onLoadCleared(Landroid/graphics/drawable/Drawable;)V
  :L4
  .line 324
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->CLEARED:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
  .line 325
    monitor-exit v0
  :L5
    if-eqz v1, :L6
  .line 328
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->engine:Lcom/bumptech/glide/load/engine/Engine;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/load/engine/Engine;->release(Lcom/bumptech/glide/load/engine/Resource;)V
  :L6
    return-void
  :L7
    move-exception v1
  :L8
  .line 325
    monitor-exit v0
  :L9
    throw v1
.end method

.method public getLock()Ljava/lang/Object;
  .registers 2
  .line 656
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v0 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 657
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    return-object v0
.end method

.method public isAnyResourceSet()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 364
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 365
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->COMPLETE:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v1, v2, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    monitor-exit v0
    return v1
  :L3
    move-exception v1
  .line 366
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isCleared()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 357
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 358
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->CLEARED:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v1, v2, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    monitor-exit v0
    return v1
  :L3
    move-exception v1
  .line 359
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isComplete()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 350
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 351
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->COMPLETE:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v1, v2, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    monitor-exit v0
    return v1
  :L3
    move-exception v1
  .line 352
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L1 .. :L4 } :L13
  .catchall { :L5 .. :L8 } :L10
  .catchall { :L11 .. :L12 } :L10
  .catchall { :L14 .. :L15 } :L13
  .registers 19
    move-object/from16 v1, p0
    move-object/from16 v0, p1
  .line 703
    instance-of v2, v0, Lcom/bumptech/glide/request/SingleRequest;
    const/4 v3, 0
    if-nez v2, :L0
    return v3
  :L0
  .line 714
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v2
  :L1
  .line 715
    iget v4, v1, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
  .line 716
    iget v5, v1, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
  .line 717
    iget-object v6, v1, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
  .line 718
    iget-object v7, v1, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
  .line 719
    iget-object v8, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 720
    iget-object v9, v1, Lcom/bumptech/glide/request/SingleRequest;->priority:Lcom/bumptech/glide/Priority;
  .line 721
    iget-object v10, v1, Lcom/bumptech/glide/request/SingleRequest;->requestListeners:Ljava/util/List;
    if-eqz v10, :L2
    invoke-interface { v10 }, Ljava/util/List;->size()I
    move-result v10
    goto :L3
  :L2
    move v10, v3
  :L3
  .line 722
    monitor-exit v2
  :L4
  .line 724
    check-cast v0, Lcom/bumptech/glide/request/SingleRequest;
  .line 732
    iget-object v11, v0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v11
  :L5
  .line 733
    iget v2, v0, Lcom/bumptech/glide/request/SingleRequest;->overrideWidth:I
  .line 734
    iget v12, v0, Lcom/bumptech/glide/request/SingleRequest;->overrideHeight:I
  .line 735
    iget-object v13, v0, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
  .line 736
    iget-object v14, v0, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
  .line 737
    iget-object v15, v0, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    move/from16 v16, v3
  .line 738
    iget-object v3, v0, Lcom/bumptech/glide/request/SingleRequest;->priority:Lcom/bumptech/glide/Priority;
  .line 739
    iget-object v0, v0, Lcom/bumptech/glide/request/SingleRequest;->requestListeners:Ljava/util/List;
    if-eqz v0, :L6
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    goto :L7
  :L6
    move/from16 v0, v16
  :L7
  .line 740
    monitor-exit v11
  :L8
    if-ne v4, v2, :L9
    if-ne v5, v12, :L9
  .line 747
    invoke-static { v6, v13 }, Lcom/bumptech/glide/util/Util;->bothModelsNullEquivalentOrEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L9
  .line 748
    invoke-virtual { v7, v14 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L9
  .line 749
    invoke-virtual { v8, v15 }, Lcom/bumptech/glide/request/BaseRequestOptions;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L9
    if-ne v9, v3, :L9
    if-ne v10, v0, :L9
    const/4 v0, 1
    return v0
  :L9
    return v16
  :L10
    move-exception v0
  :L11
  .line 740
    monitor-exit v11
  :L12
    throw v0
  :L13
    move-exception v0
  :L14
  .line 722
    monitor-exit v2
  :L15
    throw v0
.end method

.method public isRunning()Z
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 343
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 344
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->RUNNING:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-eq v1, v2, :L2
    iget-object v1, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v2, Lcom/bumptech/glide/request/SingleRequest$Status;->WAITING_FOR_SIZE:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-ne v1, v2, :L1
    goto :L2
  :L1
    const/4 v1, 0
    goto :L3
  :L2
    const/4 v1, 1
  :L3
    monitor-exit v0
    return v1
  :L4
    move-exception v1
  .line 345
    monitor-exit v0
  :L5
    throw v1
.end method

.method public onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;)V
  .registers 3
    const/4 v0, 5
  .line 651
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/request/SingleRequest;->onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;I)V
    return-void
.end method

.method public onResourceReady(Lcom/bumptech/glide/load/engine/Resource;Lcom/bumptech/glide/load/DataSource;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;",
      "Lcom/bumptech/glide/load/DataSource;",
      "Z)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L21
  .catchall { :L1 .. :L4 } :L18
  .catchall { :L5 .. :L6 } :L17
  .catchall { :L8 .. :L9 } :L18
  .catchall { :L10 .. :L15 } :L17
  .catchall { :L19 .. :L20 } :L18
  .catchall { :L20 .. :L21 } :L21
  .registers 10
    const-string v0, "Expected to receive an object of "
    const-string v1, "Expected to receive a Resource<R> with an object of "
  .line 527
    iget-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v2 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
    const/4 v2, 0
  :L0
  .line 530
    iget-object v3, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v3
  :L1
  .line 531
    iput-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    if-nez p1, :L2
  .line 533
    new-instance p1, Lcom/bumptech/glide/load/engine/GlideException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object p3, p0, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " inside, but instead got null."
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Lcom/bumptech/glide/load/engine/GlideException;-><init>(Ljava/lang/String;)V
  .line 539
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/SingleRequest;->onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;)V
  .line 540
    monitor-exit v3
    return-void
  :L2
  .line 543
    invoke-interface { p1 }, Lcom/bumptech/glide/load/engine/Resource;->get()Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L10
  .line 544
    iget-object v4, p0, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v4
    if-nez v4, :L3
    goto :L10
  :L3
  .line 570
    invoke-direct { p0 }, Lcom/bumptech/glide/request/SingleRequest;->canSetResource()Z
    move-result v0
  :L4
    if-nez v0, :L8
  :L5
  .line 572
    iput-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->resource:Lcom/bumptech/glide/load/engine/Resource;
  .line 574
    sget-object p2, Lcom/bumptech/glide/request/SingleRequest$Status;->COMPLETE:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
  .line 575
    monitor-exit v3
  :L6
    if-eqz p1, :L16
  :L7
  .line 583
    iget-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->engine:Lcom/bumptech/glide/load/engine/Engine;
    invoke-virtual { p2, p1 }, Lcom/bumptech/glide/load/engine/Engine;->release(Lcom/bumptech/glide/load/engine/Resource;)V
    return-void
  :L8
  .line 578
    invoke-direct { p0, p1, v1, p2, p3 }, Lcom/bumptech/glide/request/SingleRequest;->onResourceReady(Lcom/bumptech/glide/load/engine/Resource;Ljava/lang/Object;Lcom/bumptech/glide/load/DataSource;Z)V
  .line 580
    monitor-exit v3
  :L9
    return-void
  :L10
  .line 546
    iput-object v2, p0, Lcom/bumptech/glide/request/SingleRequest;->resource:Lcom/bumptech/glide/load/engine/Resource;
  .line 547
    new-instance p2, Lcom/bumptech/glide/load/engine/GlideException;
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string v0, " but instead got "
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    if-eqz v1, :L11
  .line 553
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    goto :L12
  :L11
    const-string v0, ""
  :L12
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string/jumbo v0, "{"
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string/jumbo v0, "} inside Resource{"
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string/jumbo v0, "}."
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    if-eqz v1, :L13
  .line 562
    const-string v0, ""
    goto :L14
  :L13
  .line 563
    const-string v0, " To indicate failure return a null Resource object, rather than a Resource object containing null data."
  :L14
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p2, p3 }, Lcom/bumptech/glide/load/engine/GlideException;-><init>(Ljava/lang/String;)V
  .line 566
    invoke-virtual { p0, p2 }, Lcom/bumptech/glide/request/SingleRequest;->onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;)V
  .line 567
    monitor-exit v3
  :L15
    if-eqz p1, :L16
    goto :L7
  :L16
    return-void
  :L17
    move-exception p2
    move-object v2, p1
    move-object p1, p2
    goto :L19
  :L18
    move-exception p1
  :L19
  .line 580
    monitor-exit v3
  :L20
    throw p1
  :L21
    move-exception p1
    if-eqz v2, :L22
  .line 583
    iget-object p2, p0, Lcom/bumptech/glide/request/SingleRequest;->engine:Lcom/bumptech/glide/load/engine/Engine;
    invoke-virtual { p2, v2 }, Lcom/bumptech/glide/load/engine/Engine;->release(Lcom/bumptech/glide/load/engine/Resource;)V
  :L22
    throw p1
.end method

.method public onSizeReady(II)V
  .catchall { :L0 .. :L4 } :L26
  .catchall { :L5 .. :L6 } :L25
  .catchall { :L7 .. :L8 } :L24
  .catchall { :L9 .. :L10 } :L23
  .catchall { :L11 .. :L12 } :L22
  .catchall { :L13 .. :L14 } :L21
  .catchall { :L15 .. :L16 } :L20
  .catchall { :L17 .. :L28 } :L29
  .registers 26
    move-object/from16 v1, p0
    const-string v0, "finished onSizeReady in "
    const-string v2, "finished setup for calling load in "
    const-string v3, "Got onSizeReady in "
  .line 433
    iget-object v4, v1, Lcom/bumptech/glide/request/SingleRequest;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v4 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 434
    iget-object v4, v1, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v4
  :L0
  .line 435
    sget-boolean v22, Lcom/bumptech/glide/request/SingleRequest;->IS_VERBOSE_LOGGABLE:Z
    if-eqz v22, :L1
  .line 436
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v6, v1, Lcom/bumptech/glide/request/SingleRequest;->startTime:J
    invoke-static { v6, v7 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v6
    invoke-virtual { v5, v6, v7 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v1, v3 }, Lcom/bumptech/glide/request/SingleRequest;->logV(Ljava/lang/String;)V
  :L1
  .line 438
    iget-object v3, v1, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v5, Lcom/bumptech/glide/request/SingleRequest$Status;->WAITING_FOR_SIZE:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-eq v3, v5, :L2
  .line 439
    monitor-exit v4
    return-void
  :L2
  .line 441
    sget-object v3, Lcom/bumptech/glide/request/SingleRequest$Status;->RUNNING:Lcom/bumptech/glide/request/SingleRequest$Status;
    iput-object v3, v1, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
  .line 443
    iget-object v3, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
    invoke-virtual { v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getSizeMultiplier()F
    move-result v3
    move/from16 v5, p1
  .line 444
    invoke-static { v5, v3 }, Lcom/bumptech/glide/request/SingleRequest;->maybeApplySizeMultiplier(IF)I
    move-result v5
    iput v5, v1, Lcom/bumptech/glide/request/SingleRequest;->width:I
    move/from16 v5, p2
  .line 445
    invoke-static { v5, v3 }, Lcom/bumptech/glide/request/SingleRequest;->maybeApplySizeMultiplier(IF)I
    move-result v3
    iput v3, v1, Lcom/bumptech/glide/request/SingleRequest;->height:I
    if-eqz v22, :L3
  .line 448
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v5, v1, Lcom/bumptech/glide/request/SingleRequest;->startTime:J
    invoke-static { v5, v6 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v5
    invoke-virtual { v3, v5, v6 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/bumptech/glide/request/SingleRequest;->logV(Ljava/lang/String;)V
  :L3
  .line 450
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->engine:Lcom/bumptech/glide/load/engine/Engine;
    iget-object v3, v1, Lcom/bumptech/glide/request/SingleRequest;->glideContext:Lcom/bumptech/glide/GlideContext;
  :L4
    move-object v5, v4
  :L5
    iget-object v4, v1, Lcom/bumptech/glide/request/SingleRequest;->model:Ljava/lang/Object;
    iget-object v6, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 454
    invoke-virtual { v6 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getSignature()Lcom/bumptech/glide/load/Key;
    move-result-object v6
  :L6
    move-object v7, v5
    move-object v5, v6
  :L7
    iget v6, v1, Lcom/bumptech/glide/request/SingleRequest;->width:I
  :L8
    move-object v8, v7
  :L9
    iget v7, v1, Lcom/bumptech/glide/request/SingleRequest;->height:I
    iget-object v9, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 457
    invoke-virtual { v9 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getResourceClass()Ljava/lang/Class;
    move-result-object v9
  :L10
    move-object v10, v8
    move-object v8, v9
  :L11
    iget-object v9, v1, Lcom/bumptech/glide/request/SingleRequest;->transcodeClass:Ljava/lang/Class;
  :L12
    move-object v11, v10
  :L13
    iget-object v10, v1, Lcom/bumptech/glide/request/SingleRequest;->priority:Lcom/bumptech/glide/Priority;
    iget-object v12, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 460
    invoke-virtual { v12 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getDiskCacheStrategy()Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    move-result-object v12
    iget-object v13, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 461
    invoke-virtual { v13 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getTransformations()Ljava/util/Map;
    move-result-object v13
    iget-object v14, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 462
    invoke-virtual { v14 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired()Z
    move-result v14
    iget-object v15, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 463
    invoke-virtual { v15 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform()Z
    move-result v15
    move-object/from16 v16, v2
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 464
    invoke-virtual { v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getOptions()Lcom/bumptech/glide/load/Options;
    move-result-object v2
    move-object/from16 p1, v2
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 465
    invoke-virtual { v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isMemoryCacheable()Z
    move-result v2
    move/from16 p2, v2
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 466
    invoke-virtual { v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getUseUnlimitedSourceGeneratorsPool()Z
    move-result v17
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 467
    invoke-virtual { v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getUseAnimationPool()Z
    move-result v18
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->requestOptions:Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 468
    invoke-virtual { v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->getOnlyRetrieveFromCache()Z
    move-result v19
    iget-object v2, v1, Lcom/bumptech/glide/request/SingleRequest;->callbackExecutor:Ljava/util/concurrent/Executor;
  :L14
    move-object/from16 v20, v1
    move-object/from16 v21, v2
    move-object v1, v11
    move-object v11, v12
    move-object v12, v13
    move v13, v14
    move v14, v15
    move-object/from16 v2, v16
    move-object/from16 v15, p1
    move/from16 v16, p2
  :L15
  .line 451
    invoke-virtual/range { v2 .. v21 }, Lcom/bumptech/glide/load/engine/Engine;->load(Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Lcom/bumptech/glide/load/Key;IILjava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/engine/DiskCacheStrategy;Ljava/util/Map;ZZLcom/bumptech/glide/load/Options;ZZZZLcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;)Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    move-result-object v2
  :L16
    move-object/from16 v3, v20
  :L17
    iput-object v2, v3, Lcom/bumptech/glide/request/SingleRequest;->loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  .line 475
    iget-object v2, v3, Lcom/bumptech/glide/request/SingleRequest;->status:Lcom/bumptech/glide/request/SingleRequest$Status;
    sget-object v4, Lcom/bumptech/glide/request/SingleRequest$Status;->RUNNING:Lcom/bumptech/glide/request/SingleRequest$Status;
    if-eq v2, v4, :L18
    const/4 v2, 0
  .line 476
    iput-object v2, v3, Lcom/bumptech/glide/request/SingleRequest;->loadStatus:Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  :L18
    if-eqz v22, :L19
  .line 479
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v4, v3, Lcom/bumptech/glide/request/SingleRequest;->startTime:J
    invoke-static { v4, v5 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v3, v0 }, Lcom/bumptech/glide/request/SingleRequest;->logV(Ljava/lang/String;)V
  :L19
  .line 481
    monitor-exit v1
    return-void
  :L20
    move-exception v0
    move-object/from16 v3, v20
    goto :L27
  :L21
    move-exception v0
    move-object v3, v1
    move-object v1, v11
    goto :L27
  :L22
    move-exception v0
    move-object v3, v1
    move-object v1, v10
    goto :L27
  :L23
    move-exception v0
    move-object v3, v1
    move-object v1, v8
    goto :L27
  :L24
    move-exception v0
    move-object v3, v1
    move-object v1, v7
    goto :L27
  :L25
    move-exception v0
    move-object v3, v1
    move-object v1, v5
    goto :L27
  :L26
    move-exception v0
    move-object v3, v1
    move-object v1, v4
  :L27
    monitor-exit v1
  :L28
    throw v0
  :L29
    move-exception v0
    goto :L27
.end method

.method public pause()V
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 334
    iget-object v0, p0, Lcom/bumptech/glide/request/SingleRequest;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 335
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/SingleRequest;->isRunning()Z
    move-result v1
    if-eqz v1, :L1
  .line 336
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/SingleRequest;->clear()V
  :L1
  .line 338
    monitor-exit v0
    return-void
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
.end method
