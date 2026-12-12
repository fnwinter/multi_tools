.class public abstract Lcom/bumptech/glide/request/BaseRequestOptions;
.super Ljava/lang/Object;
.implements Ljava/lang/Cloneable;
.source "BaseRequestOptions.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Lcom/bumptech/glide/request/BaseRequestOptions<",
    "TT;>;>",
    "Ljava/lang/Object;",
    "Ljava/lang/Cloneable;"
  }
.end annotation

.field private final static DISK_CACHE_STRATEGY:I = 4

.field private final static ERROR_ID:I = 32

.field private final static ERROR_PLACEHOLDER:I = 16

.field private final static FALLBACK:I = 8192

.field private final static FALLBACK_ID:I = 16384

.field private final static IS_CACHEABLE:I = 256

.field private final static ONLY_RETRIEVE_FROM_CACHE:I = 524288

.field private final static OVERRIDE:I = 512

.field private final static PLACEHOLDER:I = 64

.field private final static PLACEHOLDER_ID:I = 128

.field private final static PRIORITY:I = 8

.field private final static RESOURCE_CLASS:I = 4096

.field private final static SIGNATURE:I = 1024

.field private final static SIZE_MULTIPLIER:I = 2

.field private final static THEME:I = 32768

.field private final static TRANSFORMATION:I = 2048

.field private final static TRANSFORMATION_ALLOWED:I = 65536

.field private final static TRANSFORMATION_REQUIRED:I = 131072

.field private final static UNSET:I = -1

.field private final static USE_ANIMATION_POOL:I = 1048576

.field private final static USE_UNLIMITED_SOURCE_GENERATORS_POOL:I = 262144

.field private diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.field private errorId:I

.field private errorPlaceholder:Landroid/graphics/drawable/Drawable;

.field private fallbackDrawable:Landroid/graphics/drawable/Drawable;

.field private fallbackId:I

.field private fields:I

.field private isAutoCloneEnabled:Z

.field private isCacheable:Z

.field private isLocked:Z

.field private isScaleOnlyOrNoTransform:Z

.field private isTransformationAllowed:Z

.field private isTransformationRequired:Z

.field private onlyRetrieveFromCache:Z

.field private options:Lcom/bumptech/glide/load/Options;

.field private overrideHeight:I

.field private overrideWidth:I

.field private placeholderDrawable:Landroid/graphics/drawable/Drawable;

.field private placeholderId:I

.field private priority:Lcom/bumptech/glide/Priority;

.field private resourceClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field private signature:Lcom/bumptech/glide/load/Key;

.field private sizeMultiplier:F

.field private theme:Landroid/content/res/Resources$Theme;

.field private transformations:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "*>;>;"
    }
  .end annotation
.end field

.field private useAnimationPool:Z

.field private useUnlimitedSourceGeneratorsPool:Z

.method public constructor <init>()V
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/high16 v0, 16256
  .line 73
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
  .line 74
    sget-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->AUTOMATIC:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 75
    sget-object v0, Lcom/bumptech/glide/Priority;->NORMAL:Lcom/bumptech/glide/Priority;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
    const/4 v0, 1
  .line 80
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
    const/4 v1, -1
  .line 81
    iput v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
  .line 82
    iput v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
  .line 83
    invoke-static { }, Lcom/bumptech/glide/signature/EmptySignature;->obtain()Lcom/bumptech/glide/signature/EmptySignature;
    move-result-object v1
    iput-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
  .line 85
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
  .line 88
    new-instance v1, Lcom/bumptech/glide/load/Options;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/Options;-><init>()V
    iput-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
  .line 90
    new-instance v1, Lcom/bumptech/glide/util/CachedHashCodeArrayMap;
    invoke-direct { v1 }, Lcom/bumptech/glide/util/CachedHashCodeArrayMap;-><init>()V
    iput-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
  .line 93
    const-class v1, Ljava/lang/Object;
    iput-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
  .line 99
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
    return-void
.end method

.method private isSet(I)Z
  .registers 3
  .line 1408
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    invoke-static { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result p1
    return p1
.end method

.method private static isSet(II)Z
  .registers 2
    and-int/2addr p0, p1
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method private optionalScaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 858
    invoke-direct { p0, p1, p2, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->scaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method private scaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 852
    invoke-direct { p0, p1, p2, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->scaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method private scaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;Z)TT;"
    }
  .end annotation
  .registers 4
    if-eqz p3, :L0
  .line 870
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    goto :L1
  :L0
  .line 871
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
  :L1
    const/4 p2, 1
  .line 872
    iput-boolean p2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
    return-object p1
.end method

.method private self()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 1
    return-object p0
.end method

.method public apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/request/BaseRequestOptions<",
      "*>;)TT;"
    }
  .end annotation
  .registers 6
  .line 1103
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 1104
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 1108
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 v1, 2
    invoke-static { v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L1
  .line 1109
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
  :L1
  .line 1111
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v1, 4
    invoke-static { v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L2
  .line 1112
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
  :L2
  .line 1114
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v1, 16
    invoke-static { v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L3
  .line 1115
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->useAnimationPool:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useAnimationPool:Z
  :L3
  .line 1117
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 v1, 4
    invoke-static { v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L4
  .line 1118
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  :L4
  .line 1120
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v1, 8
    invoke-static { v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L5
  .line 1121
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
  :L5
  .line 1123
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v1, 16
    invoke-static { v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L6
  .line 1124
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
  .line 1125
    iput v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
  .line 1126
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    and-int/lit8 v0, v0, -33
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  :L6
  .line 1128
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v2, 32
    invoke-static { v0, v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    const/4 v2, 0
    if-eqz v0, :L7
  .line 1129
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
  .line 1130
    iput-object v2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
  .line 1131
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    and-int/lit8 v0, v0, -17
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  :L7
  .line 1133
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 64
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L8
  .line 1134
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
  .line 1135
    iput v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
  .line 1136
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    and-int/lit16 v0, v0, -129
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  :L8
  .line 1138
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 128
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L9
  .line 1139
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
  .line 1140
    iput-object v2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
  .line 1141
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    and-int/lit8 v0, v0, -65
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  :L9
  .line 1143
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 256
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L10
  .line 1144
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
  :L10
  .line 1146
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 512
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L11
  .line 1147
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
  .line 1148
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
  :L11
  .line 1150
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 1024
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L12
  .line 1151
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
  :L12
  .line 1153
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 4096
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L13
  .line 1154
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
  :L13
  .line 1156
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 8192
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L14
  .line 1157
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
  .line 1158
    iput v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
  .line 1159
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    and-int/lit16 v0, v0, -16385
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  :L14
  .line 1161
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v3, 16384
    invoke-static { v0, v3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L15
  .line 1162
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
  .line 1163
    iput-object v2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
  .line 1164
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    and-int/lit16 v0, v0, -8193
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  :L15
  .line 1166
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const v2, 32768
    invoke-static { v0, v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L16
  .line 1167
    iget-object v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
  :L16
  .line 1169
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v2, 1
    invoke-static { v0, v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L17
  .line 1170
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
  :L17
  .line 1172
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v2, 2
    invoke-static { v0, v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L18
  .line 1173
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
  :L18
  .line 1175
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/16 v2, 2048
    invoke-static { v0, v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L19
  .line 1176
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    invoke-interface { v0, v2 }, Ljava/util/Map;->putAll(Ljava/util/Map;)V
  .line 1177
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
  :L19
  .line 1179
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v2, 8
    invoke-static { v0, v2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(II)Z
    move-result v0
    if-eqz v0, :L20
  .line 1180
    iget-boolean v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
  :L20
  .line 1184
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    if-nez v0, :L21
  .line 1185
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  .line 1186
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 1187
    iput-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    const v1, -133121
    and-int/2addr v0, v1
  .line 1188
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 v0, 1
  .line 1189
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
  :L21
  .line 1192
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    iget v1, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/2addr v0, v1
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 1193
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    iget-object p1, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/Options;->putAll(Lcom/bumptech/glide/load/Options;)V
  .line 1195
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public autoClone()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 1276
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isLocked:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 1277
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "You cannot auto lock an already locked options object, try clone() first"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    const/4 v0, 1
  .line 1280
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
  .line 1281
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->lock()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 722
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->CENTER_OUTSIDE:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;-><init>()V
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public centerInside()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 786
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->CENTER_INSIDE:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/CenterInside;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/CenterInside;-><init>()V
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->scaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public circleCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 815
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->CENTER_INSIDE:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/CircleCrop;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/CircleCrop;-><init>()V
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public clone()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .catch Ljava/lang/CloneNotSupportedException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 532
    invoke-super { p0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 533
    new-instance v1, Lcom/bumptech/glide/load/Options;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/Options;-><init>()V
    iput-object v1, v0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
  .line 534
    iget-object v2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/load/Options;->putAll(Lcom/bumptech/glide/load/Options;)V
  .line 535
    new-instance v1, Lcom/bumptech/glide/util/CachedHashCodeArrayMap;
    invoke-direct { v1 }, Lcom/bumptech/glide/util/CachedHashCodeArrayMap;-><init>()V
    iput-object v1, v0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
  .line 536
    iget-object v2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    invoke-interface { v1, v2 }, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    const/4 v1, 0
  .line 537
    iput-boolean v1, v0, Lcom/bumptech/glide/request/BaseRequestOptions;->isLocked:Z
  .line 538
    iput-boolean v1, v0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 541
    new-instance v1, Ljava/lang/RuntimeException;
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/CloneNotSupportedException;
    }
  .end annotation
  .registers 2
  .line 48
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public decode(Ljava/lang/Class;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)TT;"
    }
  .end annotation
  .registers 3
  .line 561
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 562
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->decode(Ljava/lang/Class;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 565
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Class;
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
  .line 566
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 4096
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 567
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public disallowHardwareConfig()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 663
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/Downsampler;->ALLOW_HARDWARE_CONFIG:Lcom/bumptech/glide/load/Option;
    const/4 v1, 0
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/DiskCacheStrategy;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 213
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 214
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 216
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 217
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit8 p1, p1, 4
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 219
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public dontAnimate()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 1083
    sget-object v0, Lcom/bumptech/glide/load/resource/gif/GifOptions;->DISABLE_ANIMATION:Lcom/bumptech/glide/load/Option;
    const/4 v1, 1
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public dontTransform()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 4
  .line 1057
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 1058
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->dontTransform()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
  :L0
  .line 1061
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  .line 1062
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 v1, 0
  .line 1063
    iput-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    const v2, -133121
    and-int/2addr v0, v2
  .line 1065
    iput-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    const/high16 v1, 1
    or-int/2addr v0, v1
  .line 1066
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 v0, 1
  .line 1067
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
  .line 1068
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 676
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->OPTION:Lcom/bumptech/glide/load/Option;
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public encodeFormat(Landroid/graphics/Bitmap$CompressFormat;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Bitmap$CompressFormat;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 589
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/BitmapEncoder;->COMPRESSION_FORMAT:Lcom/bumptech/glide/load/Option;
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public encodeQuality(I)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 596
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/BitmapEncoder;->COMPRESSION_QUALITY:Lcom/bumptech/glide/load/Option;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 1200
    instance-of v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 1201
    check-cast p1, Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 1202
    iget v0, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
    iget v2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
    invoke-static { v0, v2 }, Ljava/lang/Float;->compare(FF)I
    move-result v0
    if-nez v0, :L0
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
    iget v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
  .line 1204
    invoke-static { v0, v2 }, Lcom/bumptech/glide/util/Util;->bothNullOrEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
    iget v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
  .line 1206
    invoke-static { v0, v2 }, Lcom/bumptech/glide/util/Util;->bothNullOrEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
    iget v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
  .line 1208
    invoke-static { v0, v2 }, Lcom/bumptech/glide/util/Util;->bothNullOrEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
    iget-boolean v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
    if-ne v0, v2, :L0
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
    iget v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
    if-ne v0, v2, :L0
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
    iget v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
    if-ne v0, v2, :L0
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    iget-boolean v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    if-ne v0, v2, :L0
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    iget-boolean v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    if-ne v0, v2, :L0
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
    iget-boolean v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
    if-ne v0, v2, :L0
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
    iget-boolean v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 1216
    invoke-virtual { v0, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
  .line 1218
    invoke-virtual { v0, v2 }, Lcom/bumptech/glide/load/Options;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
  .line 1219
    invoke-virtual { v0, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
  .line 1220
    invoke-virtual { v0, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
    iget-object v2, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
  .line 1221
    invoke-static { v0, v2 }, Lcom/bumptech/glide/util/Util;->bothNullOrEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
    iget-object p1, p1, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
  .line 1222
    invoke-static { v0, p1 }, Lcom/bumptech/glide/util/Util;->bothNullOrEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    return v1
.end method

.method public error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 385
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 386
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 388
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
  .line 389
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit8 p1, p1, 32
    const/4 v0, 0
  .line 391
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
    and-int/lit8 p1, p1, -17
  .line 392
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 394
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public error(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/drawable/Drawable;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 361
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 362
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->error(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 365
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
  .line 366
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit8 p1, p1, 16
    const/4 v0, 0
  .line 368
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
    and-int/lit8 p1, p1, -33
  .line 369
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 371
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public fallback(I)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 337
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 338
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->fallback(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 341
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
  .line 342
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 16384
    const/4 v0, 0
  .line 344
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    and-int/lit16 p1, p1, -8193
  .line 345
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 347
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public fallback(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/drawable/Drawable;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 307
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 308
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->fallback(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 311
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
  .line 312
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 8192
    const/4 v0, 0
  .line 314
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
    and-int/lit16 p1, p1, -16385
  .line 315
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 317
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public fitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 754
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->FIT_CENTER:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/FitCenter;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/FitCenter;-><init>()V
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->scaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public format(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/DecodeFormat;",
      ")TT;"
    }
  .end annotation
  .registers 4
  .line 639
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 640
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/Downsampler;->DECODE_FORMAT:Lcom/bumptech/glide/load/Option;
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    sget-object v1, Lcom/bumptech/glide/load/resource/gif/GifOptions;->DECODE_FORMAT:Lcom/bumptech/glide/load/Option;
    invoke-virtual { v0, v1, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public frame(J)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)TT;"
    }
  .end annotation
  .registers 4
  .line 612
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder;->TARGET_FRAME:Lcom/bumptech/glide/load/Option;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public final getDiskCacheStrategy()Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .registers 2
  .line 1327
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    return-object v0
.end method

.method public final getErrorId()I
  .registers 2
  .line 1338
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
    return v0
.end method

.method public final getErrorPlaceholder()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1333
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public final getFallbackDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1360
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public final getFallbackId()I
  .registers 2
  .line 1354
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
    return v0
.end method

.method public final getOnlyRetrieveFromCache()Z
  .registers 2
  .line 1426
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
    return v0
.end method

.method public final getOptions()Lcom/bumptech/glide/load/Options;
  .registers 2
  .line 1317
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    return-object v0
.end method

.method public final getOverrideHeight()I
  .registers 2
  .line 1396
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
    return v0
.end method

.method public final getOverrideWidth()I
  .registers 2
  .line 1388
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
    return v0
.end method

.method public final getPlaceholderDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1349
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public final getPlaceholderId()I
  .registers 2
  .line 1343
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
    return v0
.end method

.method public final getPriority()Lcom/bumptech/glide/Priority;
  .registers 2
  .line 1384
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
    return-object v0
.end method

.method public final getResourceClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 1322
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
    return-object v0
.end method

.method public final getSignature()Lcom/bumptech/glide/load/Key;
  .registers 2
  .line 1375
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
    return-object v0
.end method

.method public final getSizeMultiplier()F
  .registers 2
  .line 1400
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
    return v0
.end method

.method public final getTheme()Landroid/content/res/Resources$Theme;
  .registers 2
  .line 1365
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
    return-object v0
.end method

.method public final getTransformations()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "*>;>;"
    }
  .end annotation
  .registers 2
  .line 1307
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    return-object v0
.end method

.method public final getUseAnimationPool()Z
  .registers 2
  .line 1420
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useAnimationPool:Z
    return v0
.end method

.method public final getUseUnlimitedSourceGeneratorsPool()Z
  .registers 2
  .line 1414
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
    return v0
.end method

.method public hashCode()I
  .registers 3
  .line 1229
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->hashCode(F)I
    move-result v0
  .line 1230
    iget v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorId:I
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result v0
  .line 1231
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->errorPlaceholder:Landroid/graphics/drawable/Drawable;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1232
    iget v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result v0
  .line 1233
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1234
    iget v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackId:I
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result v0
  .line 1235
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fallbackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1236
    iget-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(ZI)I
    move-result v0
  .line 1237
    iget v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result v0
  .line 1238
    iget v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result v0
  .line 1239
    iget-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(ZI)I
    move-result v0
  .line 1240
    iget-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(ZI)I
    move-result v0
  .line 1241
    iget-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(ZI)I
    move-result v0
  .line 1242
    iget-boolean v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(ZI)I
    move-result v0
  .line 1243
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1244
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1245
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1246
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1247
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->resourceClass:Ljava/lang/Class;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1248
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
  .line 1249
    iget-object v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(Ljava/lang/Object;I)I
    move-result v0
    return v0
.end method

.method protected final isAutoCloneEnabled()Z
  .registers 2
  .line 1294
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    return v0
.end method

.method public final isDiskCacheStrategySet()Z
  .registers 2
    const/4 v0, 4
  .line 1298
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(I)Z
    move-result v0
    return v0
.end method

.method public final isLocked()Z
  .registers 2
  .line 579
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isLocked:Z
    return v0
.end method

.method public final isMemoryCacheable()Z
  .registers 2
  .line 1370
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
    return v0
.end method

.method public final isPrioritySet()Z
  .registers 2
    const/16 v0, 8
  .line 1379
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(I)Z
    move-result v0
    return v0
.end method

.method isScaleOnlyOrNoTransform()Z
  .registers 2
  .line 1404
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
    return v0
.end method

.method public final isSkipMemoryCacheSet()Z
  .registers 2
    const/16 v0, 256
  .line 1302
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(I)Z
    move-result v0
    return v0
.end method

.method public final isTransformationAllowed()Z
  .registers 2
  .line 571
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    return v0
.end method

.method public final isTransformationRequired()Z
  .registers 2
  .line 1312
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
    return v0
.end method

.method public final isTransformationSet()Z
  .registers 2
    const/16 v0, 2048
  .line 575
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->isSet(I)Z
    move-result v0
    return v0
.end method

.method public final isValidOverride()Z
  .registers 3
  .line 1392
    iget v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
    iget v1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
    invoke-static { v0, v1 }, Lcom/bumptech/glide/util/Util;->isValidDimensions(II)Z
    move-result v0
    return v0
.end method

.method public lock()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
    const/4 v0, 1
  .line 1261
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isLocked:Z
  .line 1263
    invoke-direct { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->self()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public onlyRetrieveFromCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 3
  .line 187
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 188
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 191
    iput-boolean p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->onlyRetrieveFromCache:Z
  .line 192
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v0, 8
    or-int/2addr p1, v0
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 194
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public optionalCenterCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 707
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->CENTER_OUTSIDE:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;-><init>()V
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public optionalCenterInside()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 770
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->CENTER_INSIDE:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/CenterInside;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/CenterInside;-><init>()V
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalScaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public optionalCircleCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 800
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->CENTER_OUTSIDE:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/CircleCrop;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/CircleCrop;-><init>()V
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public optionalFitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 738
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->FIT_CENTER:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/FitCenter;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/resource/bitmap/FitCenter;-><init>()V
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalScaleOnlyTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
.end method

.method public optionalTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 960
    invoke-virtual { p0, p1, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method final optionalTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 4
  .line 825
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 826
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->optionalTransform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 829
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    const/4 p1, 0
  .line 830
    invoke-virtual { p0, p2, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public optionalTransform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Y:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TY;>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "TY;>;)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 1003
    invoke-virtual { p0, p1, p2, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public override(I)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 2
  .line 484
    invoke-virtual { p0, p1, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II)TT;"
    }
  .end annotation
  .registers 4
  .line 462
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 463
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 466
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideWidth:I
  .line 467
    iput p2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->overrideHeight:I
  .line 468
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 512
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 470
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 277
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 278
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 281
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
  .line 282
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 128
    const/4 v0, 0
  .line 284
    iput-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
    and-int/lit8 p1, p1, -65
  .line 285
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 287
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/drawable/Drawable;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 252
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 253
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 256
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderDrawable:Landroid/graphics/drawable/Drawable;
  .line 257
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit8 p1, p1, 64
    const/4 v0, 0
  .line 259
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholderId:I
    and-int/lit16 p1, p1, -129
  .line 260
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 262
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public priority(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/Priority;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 231
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 232
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->priority(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 235
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/Priority;
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->priority:Lcom/bumptech/glide/Priority;
  .line 236
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit8 p1, p1, 8
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 238
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method protected final selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 1287
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isLocked:Z
    if-nez v0, :L0
  .line 1290
    invoke-direct { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->self()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    return-object v0
  :L0
  .line 1288
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "You cannot modify locked T, consider clone()"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Y:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/Option<",
      "TY;>;TY;)TT;"
    }
  .end annotation
  .registers 4
  .line 548
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 549
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 552
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 553
    invoke-static { p2 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 554
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->options:Lcom/bumptech/glide/load/Options;
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/load/Options;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/load/Options;
  .line 555
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public signature(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 501
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 502
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->signature(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 505
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/Key;
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->signature:Lcom/bumptech/glide/load/Key;
  .line 506
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 1024
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 507
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public sizeMultiplier(F)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(F)TT;"
    }
  .end annotation
  .registers 3
  .line 118
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 119
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier(F)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
    const/4 v0, 0
    cmpg-float v0, p1, v0
    if-ltz v0, :L1
    const/high16 v0, 16256
    cmpl-float v0, p1, v0
    if-gtz v0, :L1
  .line 125
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->sizeMultiplier:F
  .line 126
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit8 p1, p1, 2
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 128
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L1
  .line 123
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "sizeMultiplier must be between 0 and 1"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 4
  .line 440
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    const/4 v1, 1
    if-eqz v0, :L0
  .line 441
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
    xor-int/2addr p1, v1
  .line 444
    iput-boolean p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isCacheable:Z
  .line 445
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    or-int/lit16 p1, p1, 256
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 447
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public theme(Landroid/content/res/Resources$Theme;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/res/Resources$Theme;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 418
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 419
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->theme(Landroid/content/res/Resources$Theme;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 422
    iput-object p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->theme:Landroid/content/res/Resources$Theme;
  .line 423
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const v0, 32768
    or-int/2addr p1, v0
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 425
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public timeout(I)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 692
    sget-object v0, Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader;->TIMEOUT:Lcom/bumptech/glide/load/Option;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->set(Lcom/bumptech/glide/load/Option;Ljava/lang/Object;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public transform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 893
    invoke-virtual { p0, p1, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;Z)TT;"
    }
  .end annotation
  .registers 5
  .line 965
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 966
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 969
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DrawableTransformation;
    invoke-direct { v0, p1, p2 }, Lcom/bumptech/glide/load/resource/bitmap/DrawableTransformation;-><init>(Lcom/bumptech/glide/load/Transformation;Z)V
  .line 971
    const-class v1, Landroid/graphics/Bitmap;
    invoke-virtual { p0, v1, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 972
    const-class v1, Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, v1, v0, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 977
    const-class v1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/resource/bitmap/DrawableTransformation;->asBitmapDrawable()Lcom/bumptech/glide/load/Transformation;
    move-result-object v0
    invoke-virtual { p0, v1, v0, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 978
    const-class v0, Lcom/bumptech/glide/load/resource/gif/GifDrawable;
    new-instance v1, Lcom/bumptech/glide/load/resource/gif/GifDrawableTransformation;
    invoke-direct { v1, p1 }, Lcom/bumptech/glide/load/resource/gif/GifDrawableTransformation;-><init>(Lcom/bumptech/glide/load/Transformation;)V
    invoke-virtual { p0, v0, v1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 979
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method final transform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 4
  .line 841
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 842
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 845
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 846
    invoke-virtual { p0, p2 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Y:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TY;>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "TY;>;)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 1047
    invoke-virtual { p0, p1, p2, v0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Y:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TY;>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "TY;>;Z)TT;"
    }
  .end annotation
  .registers 5
  .line 1011
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 1012
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Ljava/lang/Class;Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 1015
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 1016
    invoke-static { p2 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 1017
    iget-object v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->transformations:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 1018
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 p2, 1
  .line 1019
    iput-boolean p2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationAllowed:Z
    const v0, 67584
    or-int/2addr v0, p1
  .line 1020
    iput v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/4 v0, 0
  .line 1023
    iput-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isScaleOnlyOrNoTransform:Z
    if-eqz p3, :L1
    const p3, 198656
    or-int/2addr p1, p3
  .line 1025
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 1026
    iput-boolean p2, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isTransformationRequired:Z
  :L1
  .line 1028
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public varargs transform([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .registers 4
  .line 913
    array-length v0, p1
    const/4 v1, 1
    if-le v0, v1, :L0
  .line 914
    new-instance v0, Lcom/bumptech/glide/load/MultiTransformation;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/MultiTransformation;-><init>([Lcom/bumptech/glide/load/Transformation;)V
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 915
    array-length v0, p1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 916
    aget-object p1, p1, v0
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L1
  .line 918
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public varargs transforms([Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Lcom/bumptech/glide/load/Transformation<",
      "Landroid/graphics/Bitmap;",
      ">;)TT;"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 941
    new-instance v0, Lcom/bumptech/glide/load/MultiTransformation;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/MultiTransformation;-><init>([Lcom/bumptech/glide/load/Transformation;)V
    const/4 p1, 1
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->transform(Lcom/bumptech/glide/load/Transformation;Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public useAnimationPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 3
  .line 171
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 172
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->useAnimationPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 175
    iput-boolean p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useAnimationPool:Z
  .line 176
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v0, 16
    or-int/2addr p1, v0
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 178
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method

.method public useUnlimitedSourceGeneratorsPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 3
  .line 146
    iget-boolean v0, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->isAutoCloneEnabled:Z
    if-eqz v0, :L0
  .line 147
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->clone()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
  :L0
  .line 150
    iput-boolean p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->useUnlimitedSourceGeneratorsPool:Z
  .line 151
    iget p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
    const/high16 v0, 4
    or-int/2addr p1, v0
    iput p1, p0, Lcom/bumptech/glide/request/BaseRequestOptions;->fields:I
  .line 153
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/BaseRequestOptions;->selfOrThrowIfLocked()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    return-object p1
.end method
