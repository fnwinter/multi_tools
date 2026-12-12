.class public final Lcom/ltwoo/estep/module/main/GearDataListBean;
.super Ljava/lang/Object;
.source "GearDataListBean.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0001\u0017B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\"\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016\u00a8\u0006\u0018"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/main/GearDataListBean;",
    "",
    "<init>",
    "()V",
    "msg",
    "",
    "getMsg",
    "()Ljava/lang/String;",
    "setMsg",
    "(Ljava/lang/String;)V",
    "code",
    "",
    "getCode",
    "()I",
    "setCode",
    "(I)V",
    "data",
    "",
    "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "DataBean",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field private code:I

.field private data:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field private msg:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getCode()I
  .registers 2
  .line 9
    iget v0, p0, Lcom/ltwoo/estep/module/main/GearDataListBean;->code:I
    return v0
.end method

.method public final getData()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 10
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/GearDataListBean;->data:Ljava/util/List;
    return-object v0
.end method

.method public final getMsg()Ljava/lang/String;
  .registers 2
  .line 8
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/GearDataListBean;->msg:Ljava/lang/String;
    return-object v0
.end method

.method public final setCode(I)V
  .registers 2
  .line 9
    iput p1, p0, Lcom/ltwoo/estep/module/main/GearDataListBean;->code:I
    return-void
.end method

.method public final setData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 10
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/GearDataListBean;->data:Ljava/util/List;
    return-void
.end method

.method public final setMsg(Ljava/lang/String;)V
  .registers 2
  .line 8
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/GearDataListBean;->msg:Ljava/lang/String;
    return-void
.end method
