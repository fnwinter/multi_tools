.class public interface abstract Lcom/ltwoo/estep/db/GearDataDao;
.super Ljava/lang/Object;
.source "GearDataDao.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0008g\u0018\u00002\u00020\u0001J%\u0010\u0002\u001a\u00020\u00032\u0016\u0010\u0004\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\u00060\u0005\"\u0004\u0018\u00010\u0006H'\u00a2\u0006\u0002\u0010\u0007J\u0008\u0010\u0008\u001a\u00020\u0003H'J\u0014\u0010\t\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u000b0\nH'J\u001c\u0010\u000c\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u000b0\n2\u0006\u0010\r\u001a\u00020\u000eH'\u00a8\u0006\u000f\u00c0\u0006\u0003"
  }
  d2 = {
    "Lcom/ltwoo/estep/db/GearDataDao;",
    "",
    "insertData",
    "",
    "data",
    "",
    "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
    "([Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;)V",
    "deleteAll",
    "loadAllData",
    "Lio/reactivex/rxjava3/core/Flowable;",
    "",
    "searchGearFromId",
    "dmId",
    "",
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

.method public abstract deleteAll()V
.end method

.method public varargs abstract insertData([Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;)V
.end method

.method public abstract loadAllData()Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;>;"
    }
  .end annotation
.end method

.method public abstract searchGearFromId(I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;>;"
    }
  .end annotation
.end method
