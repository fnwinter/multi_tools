.class public final Lcom/bumptech/glide/load/resource/UnitTransformation;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Transformation;
.source "UnitTransformation.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/Transformation<",
    "TT;>;"
  }
.end annotation

.field private final static TRANSFORMATION:Lcom/bumptech/glide/load/Transformation;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/Transformation<",
      "*>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 15
    new-instance v0, Lcom/bumptech/glide/load/resource/UnitTransformation;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/resource/UnitTransformation;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/resource/UnitTransformation;->TRANSFORMATION:Lcom/bumptech/glide/load/Transformation;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static get()Lcom/bumptech/glide/load/resource/UnitTransformation;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()",
      "Lcom/bumptech/glide/load/resource/UnitTransformation<",
      "TT;>;"
    }
  .end annotation
  .registers 1
  .line 25
    sget-object v0, Lcom/bumptech/glide/load/resource/UnitTransformation;->TRANSFORMATION:Lcom/bumptech/glide/load/Transformation;
    check-cast v0, Lcom/bumptech/glide/load/resource/UnitTransformation;
    return-object v0
.end method

.method public transform(Landroid/content/Context;Lcom/bumptech/glide/load/engine/Resource;II)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TT;>;II)",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TT;>;"
    }
  .end annotation
  .registers 5
    return-object p2
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
  .registers 2
    return-void
.end method
