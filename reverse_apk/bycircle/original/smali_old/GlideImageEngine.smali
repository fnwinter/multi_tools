.class public final LGlideImageEngine;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/engine/ImageEngine;
.source "GlideImageEngine.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    LGlideImageEngine$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J2\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rH\u0016J \u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J \u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0014"
  }
  d2 = {
    "LGlideImageEngine;",
    "Lcom/luck/picture/lib/engine/ImageEngine;",
    "<init>",
    "()V",
    "loadImage",
    "",
    "context",
    "Landroid/content/Context;",
    "url",
    "",
    "imageView",
    "Landroid/widget/ImageView;",
    "maxWidth",
    "",
    "maxHeight",
    "loadAlbumCover",
    "loadGridImage",
    "pauseRequests",
    "resumeRequests",
    "Companion",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:LGlideImageEngine$Companion;

.field private static instance:LGlideImageEngine;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, LGlideImageEngine$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, LGlideImageEngine$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, LGlideImageEngine;->Companion:LGlideImageEngine$Companion;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static synthetic access$getInstance$cp()LGlideImageEngine;
  .registers 1
  .line 15
    sget-object v0, LGlideImageEngine;->instance:LGlideImageEngine;
    return-object v0
.end method

.method public final static synthetic access$setInstance$cp(LGlideImageEngine;)V
  .registers 1
  .line 15
    sput-object p0, LGlideImageEngine;->instance:LGlideImageEngine;
    return-void
.end method

.method public loadAlbumCover(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "url"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "imageView"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 51
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->assertValidRequest(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 54
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 55
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 56
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    const/16 p2, 180
  .line 57
    invoke-virtual { p1, p2, p2 }, Lcom/bumptech/glide/RequestBuilder;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
    const/high16 p2, 16128
  .line 58
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->sizeMultiplier(F)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
    const/4 p2, 2
  .line 59
    new-array p2, p2, [Lcom/bumptech/glide/load/Transformation;
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;-><init>()V
    const/4 v1, 0
    aput-object v0, p2, v1
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;
    const/16 v1, 8
    invoke-direct { v0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;-><init>(I)V
    const/4 v1, 1
    aput-object v0, p2, v1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->transform([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
  .line 60
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public loadGridImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "url"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "imageView"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 71
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->assertValidRequest(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 74
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 75
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    const/16 p2, 200
  .line 76
    invoke-virtual { p1, p2, p2 }, Lcom/bumptech/glide/RequestBuilder;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
  .line 77
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
  .line 78
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;II)V
  .registers 6
    const-string p4, "context"
    invoke-static { p1, p4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p4, "imageView"
    invoke-static { p2, p4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->assertValidRequest(Landroid/content/Context;)Z
    move-result p4
    if-nez p4, :L0
    return-void
  :L0
  .line 40
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public loadImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "url"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "imageView"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 24
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->assertValidRequest(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 27
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public pauseRequests(Landroid/content/Context;)V
  .registers 3
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 82
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->pauseRequests()V
    return-void
.end method

.method public resumeRequests(Landroid/content/Context;)V
  .registers 3
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 86
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->resumeRequests()V
    return-void
.end method
