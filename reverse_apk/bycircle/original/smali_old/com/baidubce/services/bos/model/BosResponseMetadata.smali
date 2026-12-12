.class public Lcom/baidubce/services/bos/model/BosResponseMetadata;
.super Lcom/baidubce/BceResponseMetadata;
.source "BosResponseMetadata.java"

.field private debugId:Ljava/lang/String;

.field private nextAppendOffset:Ljava/lang/Long;

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Lcom/baidubce/BceResponseMetadata;-><init>()V
    return-void
.end method

.method public getBosDebugId()Ljava/lang/String;
  .registers 2
  .line 24
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosResponseMetadata;->debugId:Ljava/lang/String;
    return-object v0
.end method

.method public getNextAppendOffset()Ljava/lang/Long;
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosResponseMetadata;->nextAppendOffset:Ljava/lang/Long;
    return-object v0
.end method

.method public setBosDebugId(Ljava/lang/String;)V
  .registers 2
  .line 28
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosResponseMetadata;->debugId:Ljava/lang/String;
    return-void
.end method

.method public setNextAppendOffset(Ljava/lang/Long;)V
  .registers 2
  .line 36
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosResponseMetadata;->nextAppendOffset:Ljava/lang/Long;
    return-void
.end method
