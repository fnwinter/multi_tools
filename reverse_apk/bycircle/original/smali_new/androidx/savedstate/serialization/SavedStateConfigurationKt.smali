.class public final Landroidx/savedstate/serialization/SavedStateConfigurationKt;
.super Ljava/lang/Object;
.source "SavedStateConfiguration.kt"

.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nSavedStateConfiguration.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SavedStateConfiguration.kt\nandroidx/savedstate/serialization/SavedStateConfigurationKt\n+ 2 SerializersModuleBuilders.kt\nkotlinx/serialization/modules/SerializersModuleBuildersKt\n*L\n1#1,138:1\n31#2,2:139\n243#2:141\n33#2:142\n*S KotlinDebug\n*F\n+ 1 SavedStateConfiguration.kt\nandroidx/savedstate/serialization/SavedStateConfigurationKt\n*L\n137#1:139,2\n137#1:141\n137#1:142\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\"\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a+\u0010\u0000\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00012\u0017\u0010\u0003\u001a\u0013\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u00a2\u0006\u0002\u0008\u0007H\u0007\"\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
  }
  d2 = {
    "SavedStateConfiguration",
    "Landroidx/savedstate/serialization/SavedStateConfiguration;",
    "from",
    "builderAction",
    "Lkotlin/Function1;",
    "Landroidx/savedstate/serialization/SavedStateConfiguration$Builder;",
    "",
    "Lkotlin/ExtensionFunctionType;",
    "DEFAULT_SERIALIZERS_MODULE",
    "Lkotlinx/serialization/modules/SerializersModule;",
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

.field private final static DEFAULT_SERIALIZERS_MODULE:Lkotlinx/serialization/modules/SerializersModule;

.method static constructor <clinit>()V
  .registers 3
  .line 139
    new-instance v0, Lkotlinx/serialization/modules/SerializersModuleBuilder;
    invoke-direct { v0 }, Lkotlinx/serialization/modules/SerializersModuleBuilder;-><init>()V
  .line 137
    sget-object v1, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/SavedStateSerializer;
    check-cast v1, Lkotlinx/serialization/KSerializer;
  .line 141
    const-class v2, Landroid/os/Bundle;
    invoke-static { v2 }, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;
    move-result-object v2
    invoke-virtual { v0, v2, v1 }, Lkotlinx/serialization/modules/SerializersModuleBuilder;->contextual(Lkotlin/reflect/KClass;Lkotlinx/serialization/KSerializer;)V
  .line 142
    invoke-virtual { v0 }, Lkotlinx/serialization/modules/SerializersModuleBuilder;->build()Lkotlinx/serialization/modules/SerializersModule;
    move-result-object v0
  .line 137
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateConfig_androidKt;->getDefaultSerializersModuleOnPlatform()Lkotlinx/serialization/modules/SerializersModule;
    move-result-object v1
    invoke-static { v0, v1 }, Lkotlinx/serialization/modules/SerializersModuleKt;->plus(Lkotlinx/serialization/modules/SerializersModule;Lkotlinx/serialization/modules/SerializersModule;)Lkotlinx/serialization/modules/SerializersModule;
    move-result-object v0
    sput-object v0, Landroidx/savedstate/serialization/SavedStateConfigurationKt;->DEFAULT_SERIALIZERS_MODULE:Lkotlinx/serialization/modules/SerializersModule;
    return-void
.end method

.method public final static SavedStateConfiguration(Landroidx/savedstate/serialization/SavedStateConfiguration;Lkotlin/jvm/functions/Function1;)Landroidx/savedstate/serialization/SavedStateConfiguration;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/savedstate/serialization/SavedStateConfiguration;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroidx/savedstate/serialization/SavedStateConfiguration$Builder;",
      "Lkotlin/Unit;",
      ">;)",
      "Landroidx/savedstate/serialization/SavedStateConfiguration;"
    }
  .end annotation
  .registers 3
    const-string v0, "from"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "builderAction"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 131
    new-instance v0, Landroidx/savedstate/serialization/SavedStateConfiguration$Builder;
    invoke-direct { v0, p0 }, Landroidx/savedstate/serialization/SavedStateConfiguration$Builder;-><init>(Landroidx/savedstate/serialization/SavedStateConfiguration;)V
    invoke-interface { p1, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v0 }, Landroidx/savedstate/serialization/SavedStateConfiguration$Builder;->build$savedstate_release()Landroidx/savedstate/serialization/SavedStateConfiguration;
    move-result-object p0
    return-object p0
.end method

.method public final static SavedStateConfiguration(Lkotlin/jvm/functions/Function1;)Landroidx/savedstate/serialization/SavedStateConfiguration;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroidx/savedstate/serialization/SavedStateConfiguration$Builder;",
      "Lkotlin/Unit;",
      ">;)",
      "Landroidx/savedstate/serialization/SavedStateConfiguration;"
    }
  .end annotation
  .registers 3
    const-string v0, "builderAction"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 1
    invoke-static { v0, p0, v1, v0 }, Landroidx/savedstate/serialization/SavedStateConfigurationKt;->SavedStateConfiguration$default(Landroidx/savedstate/serialization/SavedStateConfiguration;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/savedstate/serialization/SavedStateConfiguration;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic SavedStateConfiguration$default(Landroidx/savedstate/serialization/SavedStateConfiguration;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/savedstate/serialization/SavedStateConfiguration;
  .registers 4
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
  .line 128
    sget-object p0, Landroidx/savedstate/serialization/SavedStateConfiguration;->DEFAULT:Landroidx/savedstate/serialization/SavedStateConfiguration;
  :L0
  .line 126
    invoke-static { p0, p1 }, Landroidx/savedstate/serialization/SavedStateConfigurationKt;->SavedStateConfiguration(Landroidx/savedstate/serialization/SavedStateConfiguration;Lkotlin/jvm/functions/Function1;)Landroidx/savedstate/serialization/SavedStateConfiguration;
    move-result-object p0
    return-object p0
.end method

.method public final static synthetic access$getDEFAULT_SERIALIZERS_MODULE$p()Lkotlinx/serialization/modules/SerializersModule;
  .registers 1
  .line 1
    sget-object v0, Landroidx/savedstate/serialization/SavedStateConfigurationKt;->DEFAULT_SERIALIZERS_MODULE:Lkotlinx/serialization/modules/SerializersModule;
    return-object v0
.end method
