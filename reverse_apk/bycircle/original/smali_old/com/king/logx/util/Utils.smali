.class public final Lcom/king/logx/util/Utils;
.super Ljava/lang/Object;
.source "Utils.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/util/Utils$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0008\u0000\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
  }
  d2 = {
    "Lcom/king/logx/util/Utils;",
    "",
    "()V",
    "Companion",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:Lcom/king/logx/util/Utils$Companion;

.field private final static MAX_TAG_LENGTH:I = 23

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/king/logx/util/Utils$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/logx/util/Utils$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    new-instance v0, Ljava/lang/AssertionError;
    const-string v1, "No instances"
    invoke-direct { v0, v1 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
.end method
