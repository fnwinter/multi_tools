.class public Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;
.super Ljava/lang/Object;
.implements Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
.source "CompatDecoderFactory.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory<",
    "TT;>;"
  }
.end annotation

.field private final bitmapConfig:Landroid/graphics/Bitmap$Config;

.field private final clazz:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "+TT;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 24
    invoke-direct { p0, p1, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;Landroid/graphics/Bitmap$Config;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Landroid/graphics/Bitmap$Config;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+TT;>;",
      "Landroid/graphics/Bitmap$Config;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;->clazz:Ljava/lang/Class;
  .line 34
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    return-void
.end method

.method public make()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalAccessException;,
      Ljava/lang/InstantiationException;,
      Ljava/lang/NoSuchMethodException;,
      Ljava/lang/reflect/InvocationTargetException;
    }
  .end annotation
  .registers 5
  .line 40
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    if-nez v0, :L0
  .line 41
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;->clazz:Ljava/lang/Class;
    invoke-virtual { v0 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v0
    return-object v0
  :L0
  .line 43
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;->clazz:Ljava/lang/Class;
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Class;
    const/4 v2, 0
    const-class v3, Landroid/graphics/Bitmap$Config;
    aput-object v3, v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  .line 44
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/CompatDecoderFactory;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
