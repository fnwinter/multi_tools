.class final Lcom/angcyo/tablayout/DslGravityKt$_config$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DslGravity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslGravityKt;->_config(Lcom/angcyo/tablayout/DslGravity;IFFIILkotlin/jvm/functions/Function3;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Ljava/lang/Integer;",
    "Ljava/lang/Integer;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
  }
  d2 = {
    "<anonymous>",
    "",
    "centerX",
    "",
    "centerY",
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

.field final synthetic $_dslGravity:Lcom/angcyo/tablayout/DslGravity;

.field final synthetic $callback:Lkotlin/jvm/functions/Function3;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function3<",
      "Lcom/angcyo/tablayout/DslGravity;",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function3;Lcom/angcyo/tablayout/DslGravity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Lcom/angcyo/tablayout/DslGravity;",
      "-",
      "Ljava/lang/Integer;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;",
      "Lcom/angcyo/tablayout/DslGravity;",
      ")V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/angcyo/tablayout/DslGravityKt$_config$1;->$callback:Lkotlin/jvm/functions/Function3;
    iput-object p2, p0, Lcom/angcyo/tablayout/DslGravityKt$_config$1;->$_dslGravity:Lcom/angcyo/tablayout/DslGravity;
    const/4 p1, 2
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 176
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/DslGravityKt$_config$1;->invoke(II)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(II)V
  .registers 5
  .line 177
    iget-object v0, p0, Lcom/angcyo/tablayout/DslGravityKt$_config$1;->$callback:Lkotlin/jvm/functions/Function3;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslGravityKt$_config$1;->$_dslGravity:Lcom/angcyo/tablayout/DslGravity;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, v1, p1, p2 }, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
