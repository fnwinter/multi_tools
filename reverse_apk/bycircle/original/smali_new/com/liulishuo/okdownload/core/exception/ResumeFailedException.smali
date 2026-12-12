.class public Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;
.super Ljava/io/IOException;
.source "ResumeFailedException.java"

.field private final resumeFailedCause:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;

.method public constructor <init>(Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
  .registers 4
  .line 27
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Resume failed because of "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
  .line 28
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;->resumeFailedCause:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-void
.end method

.method public getResumeFailedCause()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;->resumeFailedCause:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object v0
.end method
