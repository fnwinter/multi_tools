.class Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "CompleteMultipartUploadRequest.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setPartETags(Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Lcom/baidubce/services/bos/model/PartETag;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;

.method constructor <init>(Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;)V
  .registers 2
  .line 174
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest$1;->this$0:Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Lcom/baidubce/services/bos/model/PartETag;Lcom/baidubce/services/bos/model/PartETag;)I
  .registers 3
  .line 177
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PartETag;->getPartNumber()I
    move-result p1
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/PartETag;->getPartNumber()I
    move-result p2
    sub-int/2addr p1, p2
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 174
    check-cast p1, Lcom/baidubce/services/bos/model/PartETag;
    check-cast p2, Lcom/baidubce/services/bos/model/PartETag;
    invoke-virtual { p0, p1, p2 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest$1;->compare(Lcom/baidubce/services/bos/model/PartETag;Lcom/baidubce/services/bos/model/PartETag;)I
    move-result p1
    return p1
.end method
