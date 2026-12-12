.class public final Lcom/ltwoo/estep/app/MyApplication$Companion;
.super Ljava/lang/Object;
.source "MyApplication.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/app/MyApplication;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0016\u001a\u00020\u0015H\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R+\u0010\u0008\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u00078F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\r\u0010\u000e\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR&\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u00108\u0006@BX\u0087\u000e\u00a2\u0006\u000e\n\u0000\u0012\u0004\u0008\u0012\u0010\u0003\u001a\u0004\u0008\u0011\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
  }
  d2 = {
    "Lcom/ltwoo/estep/app/MyApplication$Companion;",
    "",
    "<init>",
    "()V",
    "TAG",
    "",
    "<set-?>",
    "Landroid/content/Context;",
    "context",
    "getContext",
    "()Landroid/content/Context;",
    "setContext",
    "(Landroid/content/Context;)V",
    "context$delegate",
    "Lkotlin/properties/ReadWriteProperty;",
    "value",
    "",
    "isInited",
    "isInited$annotations",
    "()Z",
    "sDefault",
    "Lcom/ltwoo/estep/app/MyApplication;",
    "getDefault",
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

.field final static synthetic $$delegatedProperties:[Lkotlin/reflect/KProperty;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "[",
      "Lkotlin/reflect/KProperty<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 6
    const/4 v0, 1
    new-array v0, v0, [Lkotlin/reflect/KProperty;
  .line 48
    new-instance v1, Lkotlin/jvm/internal/MutablePropertyReference1Impl;
    const-string v2, "context"
    const-string v3, "getContext()Landroid/content/Context;"
    const-class v4, Lcom/ltwoo/estep/app/MyApplication$Companion;
    const/4 v5, 0
    invoke-direct { v1, v4, v2, v3, v5 }, Lkotlin/jvm/internal/MutablePropertyReference1Impl;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    check-cast v1, Lkotlin/jvm/internal/MutablePropertyReference1;
    invoke-static { v1 }, Lkotlin/jvm/internal/Reflection;->mutableProperty1(Lkotlin/jvm/internal/MutablePropertyReference1;)Lkotlin/reflect/KMutableProperty1;
    move-result-object v1
    aput-object v1, v0, v5
    sput-object v0, Lcom/ltwoo/estep/app/MyApplication$Companion;->$$delegatedProperties:[Lkotlin/reflect/KProperty;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;-><init>()V
    return-void
.end method

.method public final static synthetic access$setContext(Lcom/ltwoo/estep/app/MyApplication$Companion;Landroid/content/Context;)V
  .registers 2
  .line 46
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->setContext(Landroid/content/Context;)V
    return-void
.end method

.method public static synthetic isInited$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method private final setContext(Landroid/content/Context;)V
  .registers 5
  .line 48
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$getContext$delegate$cp()Lkotlin/properties/ReadWriteProperty;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/app/MyApplication$Companion;->$$delegatedProperties:[Lkotlin/reflect/KProperty;
    const/4 v2, 0
    aget-object v1, v1, v2
    invoke-interface { v0, p0, v1, p1 }, Lkotlin/properties/ReadWriteProperty;->setValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V
    return-void
.end method

.method public final getContext()Landroid/content/Context;
  .registers 4
  .line 48
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$getContext$delegate$cp()Lkotlin/properties/ReadWriteProperty;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/app/MyApplication$Companion;->$$delegatedProperties:[Lkotlin/reflect/KProperty;
    const/4 v2, 0
    aget-object v1, v1, v2
    invoke-interface { v0, p0, v1 }, Lkotlin/properties/ReadWriteProperty;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Context;
    return-object v0
.end method

.method public final getDefault()Lcom/ltwoo/estep/app/MyApplication;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
  .line 58
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$getSDefault$cp()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, "sDefault"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    return-object v0
.end method

.method public final isInited()Z
  .registers 2
  .line 51
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$isInited$cp()Z
    move-result v0
    return v0
.end method
