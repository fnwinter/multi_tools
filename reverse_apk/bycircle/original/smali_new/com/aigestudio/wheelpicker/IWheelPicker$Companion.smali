.class public final Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;
.super Ljava/lang/Object;
.source "IWheelPicker.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/aigestudio/wheelpicker/IWheelPicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0007"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;",
    "",
    "()V",
    "ALIGN_CENTER",
    "",
    "ALIGN_LEFT",
    "ALIGN_RIGHT",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final static synthetic $$INSTANCE:Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;

.field public final static ALIGN_CENTER:I = 0

.field public final static ALIGN_LEFT:I = 1

.field public final static ALIGN_RIGHT:I = 2

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;
    invoke-direct { v0 }, Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;-><init>()V
    sput-object v0, Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;->$$INSTANCE:Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
