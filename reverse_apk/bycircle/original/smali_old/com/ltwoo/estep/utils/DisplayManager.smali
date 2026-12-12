.class public final Lcom/ltwoo/estep/utils/DisplayManager;
.super Ljava/lang/Object;
.source "DisplayManager.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0007\n\u0002\u0008\u0007\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\r\u0010\u0011\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0012J\r\u0010\u0013\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0012J\u0015\u0010\u0014\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0016J\u0015\u0010\u0017\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0018\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0016J\u001d\u0010\u0017\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0019\u001a\u00020\u001a\u00a2\u0006\u0002\u0010\u001bJ\u0015\u0010\u001c\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0018\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0016J\u001d\u0010\u001c\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u001d\u001a\u00020\u001a\u00a2\u0006\u0002\u0010\u001bJ\u0015\u0010\u001e\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u001f\u001a\u00020\u001a\u00a2\u0006\u0002\u0010 R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0008R\u0012\u0010\t\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0008R\u0012\u0010\n\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0008R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/DisplayManager;",
    "",
    "<init>",
    "()V",
    "displayMetrics",
    "Landroid/util/DisplayMetrics;",
    "screenWidth",
    "",
    "Ljava/lang/Integer;",
    "screenHeight",
    "screenDpi",
    "init",
    "",
    "context",
    "Landroid/content/Context;",
    "STANDARD_WIDTH",
    "STANDARD_HEIGHT",
    "getScreenWidth",
    "()Ljava/lang/Integer;",
    "getScreenHeight",
    "getPaintSize",
    "size",
    "(I)Ljava/lang/Integer;",
    "getRealWidth",
    "px",
    "parentWidth",
    "",
    "(IF)Ljava/lang/Integer;",
    "getRealHeight",
    "parentHeight",
    "dip2px",
    "dipValue",
    "(F)Ljava/lang/Integer;",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/utils/DisplayManager;

.field private final static STANDARD_HEIGHT:I = 1920

.field private final static STANDARD_WIDTH:I = 1080

.field private static displayMetrics:Landroid/util/DisplayMetrics;

.field private static screenDpi:Ljava/lang/Integer;

.field private static screenHeight:Ljava/lang/Integer;

.field private static screenWidth:Ljava/lang/Integer;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/utils/DisplayManager;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/DisplayManager;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/utils/DisplayManager;->INSTANCE:Lcom/ltwoo/estep/utils/DisplayManager;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final dip2px(F)Ljava/lang/Integer;
  .registers 3
  .line 105
    sget-object v0, Lcom/ltwoo/estep/utils/DisplayManager;->displayMetrics:Landroid/util/DisplayMetrics;
    if-eqz v0, :L0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 106
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public final getPaintSize(I)Ljava/lang/Integer;
  .registers 2
  .line 52
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/utils/DisplayManager;->getRealHeight(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public final getRealHeight(I)Ljava/lang/Integer;
  .registers 3
    const/high16 v0, 17648
  .line 85
    invoke-virtual { p0, p1, v0 }, Lcom/ltwoo/estep/utils/DisplayManager;->getRealHeight(IF)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public final getRealHeight(IF)Ljava/lang/Integer;
  .registers 3
    int-to-float p1, p1
    div-float/2addr p1, p2
  .line 96
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/DisplayManager;->getScreenHeight()Ljava/lang/Integer;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    int-to-float p2, p2
    mul-float/2addr p1, p2
    float-to-int p1, p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public final getRealWidth(I)Ljava/lang/Integer;
  .registers 3
    const/high16 v0, 17543
  .line 63
    invoke-virtual { p0, p1, v0 }, Lcom/ltwoo/estep/utils/DisplayManager;->getRealWidth(IF)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public final getRealWidth(IF)Ljava/lang/Integer;
  .registers 3
    int-to-float p1, p1
    div-float/2addr p1, p2
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/DisplayManager;->getScreenWidth()Ljava/lang/Integer;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    int-to-float p2, p2
    mul-float/2addr p1, p2
    float-to-int p1, p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public final getScreenHeight()Ljava/lang/Integer;
  .registers 2
  .line 42
    sget-object v0, Lcom/ltwoo/estep/utils/DisplayManager;->screenHeight:Ljava/lang/Integer;
    return-object v0
.end method

.method public final getScreenWidth()Ljava/lang/Integer;
  .registers 2
  .line 38
    sget-object v0, Lcom/ltwoo/estep/utils/DisplayManager;->screenWidth:Ljava/lang/Integer;
    return-object v0
.end method

.method public final init(Landroid/content/Context;)V
  .registers 3
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 25
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    sput-object p1, Lcom/ltwoo/estep/utils/DisplayManager;->displayMetrics:Landroid/util/DisplayMetrics;
    const/4 v0, 0
    if-eqz p1, :L0
  .line 26
    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    goto :L1
  :L0
    move-object p1, v0
  :L1
    sput-object p1, Lcom/ltwoo/estep/utils/DisplayManager;->screenWidth:Ljava/lang/Integer;
  .line 27
    sget-object p1, Lcom/ltwoo/estep/utils/DisplayManager;->displayMetrics:Landroid/util/DisplayMetrics;
    if-eqz p1, :L2
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    goto :L3
  :L2
    move-object p1, v0
  :L3
    sput-object p1, Lcom/ltwoo/estep/utils/DisplayManager;->screenHeight:Ljava/lang/Integer;
  .line 28
    sget-object p1, Lcom/ltwoo/estep/utils/DisplayManager;->displayMetrics:Landroid/util/DisplayMetrics;
    if-eqz p1, :L4
    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
  :L4
    sput-object v0, Lcom/ltwoo/estep/utils/DisplayManager;->screenDpi:Ljava/lang/Integer;
    return-void
.end method
