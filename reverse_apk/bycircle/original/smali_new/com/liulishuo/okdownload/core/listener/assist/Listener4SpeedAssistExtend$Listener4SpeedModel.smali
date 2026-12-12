.class public Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
.super Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;
.source "Listener4SpeedAssistExtend.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Listener4SpeedModel"
.end annotation

.field blockSpeeds:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/SpeedCalculator;",
      ">;"
    }
  .end annotation
.end field

.field taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;

.method public constructor <init>(I)V
  .registers 2
  .line 117
    invoke-direct { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;-><init>(I)V
    return-void
.end method

.method public getBlockSpeed(I)Lcom/liulishuo/okdownload/SpeedCalculator;
  .registers 3
  .line 113
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->blockSpeeds:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/liulishuo/okdownload/SpeedCalculator;
    return-object p1
.end method

.method public getTaskSpeed()Lcom/liulishuo/okdownload/SpeedCalculator;
  .registers 2
  .line 109
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;
    return-object v0
.end method

.method public onInfoValid(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 5
  .line 121
    invoke-super { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->onInfoValid(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .line 122
    new-instance v0, Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/SpeedCalculator;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;
  .line 123
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->blockSpeeds:Landroid/util/SparseArray;
  .line 125
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result p1
    const/4 v0, 0
  :L0
    if-ge v0, p1, :L1
  .line 127
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->blockSpeeds:Landroid/util/SparseArray;
    new-instance v2, Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-direct { v2 }, Lcom/liulishuo/okdownload/SpeedCalculator;-><init>()V
    invoke-virtual { v1, v0, v2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method
