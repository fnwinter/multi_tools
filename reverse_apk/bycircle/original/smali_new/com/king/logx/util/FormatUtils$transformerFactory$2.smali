.class final Lcom/king/logx/util/FormatUtils$transformerFactory$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function0;
.source "FormatUtils.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/util/FormatUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function0<",
    "Ljavax/xml/transform/TransformerFactory;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "Ljavax/xml/transform/TransformerFactory;",
    "kotlin.jvm.PlatformType",
    "invoke"
  }
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/king/logx/util/FormatUtils$transformerFactory$2;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/king/logx/util/FormatUtils$transformerFactory$2;
    invoke-direct { v0 }, Lcom/king/logx/util/FormatUtils$transformerFactory$2;-><init>()V
    sput-object v0, Lcom/king/logx/util/FormatUtils$transformerFactory$2;->INSTANCE:Lcom/king/logx/util/FormatUtils$transformerFactory$2;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 32
    invoke-virtual { p0 }, Lcom/king/logx/util/FormatUtils$transformerFactory$2;->invoke()Ljavax/xml/transform/TransformerFactory;
    move-result-object v0
    return-object v0
.end method

.method public final invoke()Ljavax/xml/transform/TransformerFactory;
  .registers 2
  .line 33
    invoke-static { }, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;
    move-result-object v0
    return-object v0
.end method
