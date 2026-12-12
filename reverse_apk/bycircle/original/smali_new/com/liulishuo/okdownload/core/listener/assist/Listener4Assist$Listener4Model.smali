.class public Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
.source "Listener4Assist.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Listener4Model"
.end annotation

.field blockCurrentOffsetMap:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field currentOffset:J

.field private final id:I

.field info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;

.method public constructor <init>(I)V
  .registers 2
  .line 129
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 130
    iput p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->id:I
    return-void
.end method

.method public cloneBlockCurrentOffsetMap()Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroid/util/SparseArray<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 146
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->blockCurrentOffsetMap:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;
    move-result-object v0
    return-object v0
.end method

.method public getBlockCurrentOffset(I)J
  .registers 4
  .line 142
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->blockCurrentOffsetMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Long;
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    return-wide v0
.end method

.method getBlockCurrentOffsetMap()Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroid/util/SparseArray<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 134
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->blockCurrentOffsetMap:Landroid/util/SparseArray;
    return-object v0
.end method

.method public getCurrentOffset()J
  .registers 3
  .line 138
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->currentOffset:J
    return-wide v0
.end method

.method public getId()I
  .registers 2
  .line 154
    iget v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->id:I
    return v0
.end method

.method public getInfo()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 2
  .line 150
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    return-object v0
.end method

.method public onInfoValid(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 7
  .line 158
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .line 159
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalOffset()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->currentOffset:J
  .line 161
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
  .line 162
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
  .line 164
    invoke-virtual { p1, v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v3
  .line 165
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    invoke-virtual { v0, v2, v3 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 167
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->blockCurrentOffsetMap:Landroid/util/SparseArray;
    return-void
.end method
