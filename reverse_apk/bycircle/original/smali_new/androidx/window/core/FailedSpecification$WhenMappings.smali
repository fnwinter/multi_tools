.class public final synthetic Landroidx/window/core/FailedSpecification$WhenMappings;
.super Ljava/lang/Object;
.source "SpecificationComputer.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/core/FailedSpecification;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4097
  name = "WhenMappings"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static synthetic $EnumSwitchMapping$0:[I

.method static constructor <clinit>()V
  .registers 3
    invoke-static { }, Landroidx/window/core/SpecificationComputer$VerificationMode;->values()[Landroidx/window/core/SpecificationComputer$VerificationMode;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sget-object v1, Landroidx/window/core/SpecificationComputer$VerificationMode;->STRICT:Landroidx/window/core/SpecificationComputer$VerificationMode;
    invoke-virtual { v1 }, Landroidx/window/core/SpecificationComputer$VerificationMode;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
    sget-object v1, Landroidx/window/core/SpecificationComputer$VerificationMode;->LOG:Landroidx/window/core/SpecificationComputer$VerificationMode;
    invoke-virtual { v1 }, Landroidx/window/core/SpecificationComputer$VerificationMode;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
    sget-object v1, Landroidx/window/core/SpecificationComputer$VerificationMode;->QUIET:Landroidx/window/core/SpecificationComputer$VerificationMode;
    invoke-virtual { v1 }, Landroidx/window/core/SpecificationComputer$VerificationMode;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
    sput-object v0, Landroidx/window/core/FailedSpecification$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
