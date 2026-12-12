.class final Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
.super Ljava/lang/Object;
.source "DeviceConfig2501.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "FrontReplyRule"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J8\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0017J\u0014\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001b\u001a\u00020\u0005H\u00d6\u0081\u0004J\n\u0010\u001c\u001a\u00020\u0003H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000b\u00a8\u0006\u001d"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;",
    "",
    "frameKeyword",
    "",
    "valueOffset",
    "",
    "subCmdOffset",
    "subCmdValue",
    "<init>",
    "(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)V",
    "getFrameKeyword",
    "()Ljava/lang/String;",
    "getValueOffset",
    "()I",
    "getSubCmdOffset",
    "()Ljava/lang/Integer;",
    "Ljava/lang/Integer;",
    "getSubCmdValue",
    "component1",
    "component2",
    "component3",
    "component4",
    "copy",
    "(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;",
    "equals",
    "",
    "other",
    "hashCode",
    "toString",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private final frameKeyword:Ljava/lang/String;

.field private final subCmdOffset:Ljava/lang/Integer;

.field private final subCmdValue:Ljava/lang/String;

.field private final valueOffset:I

.method public constructor <init>(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)V
  .registers 6
    const-string v0, "frameKeyword"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "subCmdValue"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 124
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 125
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
  .line 126
    iput p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
  .line 127
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
  .line 128
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 7
    and-int/lit8 p6, p5, 4
    if-eqz p6, :L0
    const/4 p3, 0
  :L0
    and-int/lit8 p5, p5, 8
    if-eqz p5, :L1
  .line 128
    const-string p4, "26"
  :L1
  .line 124
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;-><init>(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)V
    return-void
.end method

.method public static synthetic copy$default(Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
  .registers 7
    and-int/lit8 p6, p5, 1
    if-eqz p6, :L0
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
  :L0
    and-int/lit8 p6, p5, 2
    if-eqz p6, :L1
    iget p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
  :L1
    and-int/lit8 p6, p5, 4
    if-eqz p6, :L2
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
  :L2
    and-int/lit8 p5, p5, 8
    if-eqz p5, :L3
    iget-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
  :L3
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->copy(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
    move-result-object p0
    return-object p0
.end method

.method public final component1()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
    return-object v0
.end method

.method public final component2()I
  .registers 2
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
    return v0
.end method

.method public final component3()Ljava/lang/Integer;
  .registers 2
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
    return-object v0
.end method

.method public final component4()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    return-object v0
.end method

.method public final copy(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
  .registers 6
    const-string v0, "frameKeyword"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "subCmdValue"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;-><init>(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;)V
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    instance-of v1, p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
    iget-object v3, p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    return v2
  :L2
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
    iget v3, p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
    if-eq v1, v3, :L3
    return v2
  :L3
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
    iget-object v3, p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    return v2
  :L4
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    invoke-static { v1, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L5
    return v2
  :L5
    return v0
.end method

.method public final getFrameKeyword()Ljava/lang/String;
  .registers 2
  .line 125
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
    return-object v0
.end method

.method public final getSubCmdOffset()Ljava/lang/Integer;
  .registers 2
  .line 127
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
    return-object v0
.end method

.method public final getSubCmdValue()Ljava/lang/String;
  .registers 2
  .line 128
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    return-object v0
.end method

.method public final getValueOffset()I
  .registers 2
  .line 126
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
    return v0
.end method

.method public hashCode()I
  .registers 3
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    mul-int/lit8 v0, v0, 31
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
    invoke-static { v1 }, Ljava/lang/Integer;->hashCode(I)I
    move-result v1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
    if-nez v1, :L0
    const/4 v1, 0
    goto :L1
  :L0
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
  :L1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 7
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->frameKeyword:Ljava/lang/String;
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->valueOffset:I
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdOffset:Ljava/lang/Integer;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontReplyRule;->subCmdValue:Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "FrontReplyRule(frameKeyword="
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, ", valueOffset="
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", subCmdOffset="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", subCmdValue="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
