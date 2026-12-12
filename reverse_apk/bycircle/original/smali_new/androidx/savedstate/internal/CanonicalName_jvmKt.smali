.class public final Landroidx/savedstate/internal/CanonicalName_jvmKt;
.super Ljava/lang/Object;
.source "CanonicalName.jvm.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\" \u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00028@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0003\u0010\u0004\u00a8\u0006\u0005"
  }
  d2 = {
    "canonicalName",
    "",
    "Lkotlin/reflect/KClass;",
    "getCanonicalName",
    "(Lkotlin/reflect/KClass;)Ljava/lang/String;",
    "savedstate_release"
  }
  k = 2
  mv = {
    2,
    0,
    0
  }
  xi = 48
.end annotation

.method public final static getCanonicalName(Lkotlin/reflect/KClass;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/reflect/KClass<",
      "*>;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 1
    if-eqz p0, :L0
  .line 22
    invoke-interface { p0 }, Lkotlin/reflect/KClass;->getQualifiedName()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method
