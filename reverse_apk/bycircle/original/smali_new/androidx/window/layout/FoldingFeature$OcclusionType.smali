.class public final Landroidx/window/layout/FoldingFeature$OcclusionType;
.super Ljava/lang/Object;
.source "FoldingFeature.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/FoldingFeature;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "OcclusionType"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/window/layout/FoldingFeature$OcclusionType$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0003H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0007"
  }
  d2 = {
    "Landroidx/window/layout/FoldingFeature$OcclusionType;",
    "",
    "description",
    "",
    "(Ljava/lang/String;)V",
    "toString",
    "Companion",
    "window_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:Landroidx/window/layout/FoldingFeature$OcclusionType$Companion;

.field public final static FULL:Landroidx/window/layout/FoldingFeature$OcclusionType;

.field public final static NONE:Landroidx/window/layout/FoldingFeature$OcclusionType;

.field private final description:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Landroidx/window/layout/FoldingFeature$OcclusionType$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Landroidx/window/layout/FoldingFeature$OcclusionType$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Landroidx/window/layout/FoldingFeature$OcclusionType;->Companion:Landroidx/window/layout/FoldingFeature$OcclusionType$Companion;
  .line 42
    new-instance v0, Landroidx/window/layout/FoldingFeature$OcclusionType;
    const-string v1, "NONE"
    invoke-direct { v0, v1 }, Landroidx/window/layout/FoldingFeature$OcclusionType;-><init>(Ljava/lang/String;)V
    sput-object v0, Landroidx/window/layout/FoldingFeature$OcclusionType;->NONE:Landroidx/window/layout/FoldingFeature$OcclusionType;
  .line 52
    new-instance v0, Landroidx/window/layout/FoldingFeature$OcclusionType;
    const-string v1, "FULL"
    invoke-direct { v0, v1 }, Landroidx/window/layout/FoldingFeature$OcclusionType;-><init>(Ljava/lang/String;)V
    sput-object v0, Landroidx/window/layout/FoldingFeature$OcclusionType;->FULL:Landroidx/window/layout/FoldingFeature$OcclusionType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/window/layout/FoldingFeature$OcclusionType;->description:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 31
    iget-object v0, p0, Landroidx/window/layout/FoldingFeature$OcclusionType;->description:Ljava/lang/String;
    return-object v0
.end method
