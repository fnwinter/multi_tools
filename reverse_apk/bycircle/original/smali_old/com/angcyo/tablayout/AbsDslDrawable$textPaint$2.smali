.class final Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function0;
.source "AbsDslDrawable.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/AbsDslDrawable;-><init>()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function0<",
    "Landroid/text/TextPaint;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
    "Landroid/text/TextPaint;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;-><init>()V
    sput-object v0, Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;->INSTANCE:Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke()Landroid/text/TextPaint;
  .registers 4
  .line 37
    new-instance v0, Landroid/text/TextPaint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/text/TextPaint;-><init>(I)V
  .line 38
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setFilterBitmap(Z)V
  .line 39
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/16 v1, 12
    int-to-float v1, v1
  .line 40
    invoke-static { }, Lcom/angcyo/tablayout/LibExKt;->getDp()F
    move-result v2
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/text/TextPaint;->setTextSize(F)V
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 36
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/AbsDslDrawable$textPaint$2;->invoke()Landroid/text/TextPaint;
    move-result-object v0
    return-object v0
.end method
