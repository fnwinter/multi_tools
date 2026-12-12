.class public Lcom/ltwoo/estep/module/mine/setting/CusDateBean;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/interfaces/IPickerViewData;
.source "CusDateBean.java"

.field private data:Ljava/lang/String;

.field private title:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->title:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "data"
    }
  .end annotation
  .registers 3
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->title:Ljava/lang/String;
  .line 23
    iput-object p2, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->data:Ljava/lang/String;
    return-void
.end method

.method public getData()Ljava/lang/String;
  .registers 2
  .line 10
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->data:Ljava/lang/String;
    return-object v0
.end method

.method public getPickerViewText()Ljava/lang/String;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->title:Ljava/lang/String;
    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
  .registers 2
  .line 27
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->title:Ljava/lang/String;
    return-object v0
.end method

.method public setData(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "data"
    }
  .end annotation
  .registers 2
  .line 14
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->data:Ljava/lang/String;
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/CusDateBean;->title:Ljava/lang/String;
    return-void
.end method
