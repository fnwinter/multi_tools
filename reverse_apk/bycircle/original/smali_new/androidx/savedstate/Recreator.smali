.class public final Landroidx/savedstate/Recreator;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/LifecycleEventObserver;
.source "Recreator.android.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/savedstate/Recreator$Companion;,
    Landroidx/savedstate/Recreator$SavedStateProvider;
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nRecreator.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Recreator.android.kt\nandroidx/savedstate/Recreator\n+ 2 SavedState.kt\nandroidx/savedstate/SavedStateKt__SavedStateKt\n*L\n1#1,98:1\n90#2:99\n*S KotlinDebug\n*F\n+ 1 Recreator.android.kt\nandroidx/savedstate/Recreator\n*L\n34#1:99\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0000\u0018\u0000 \u00102\u00020\u0001:\u0002\u000f\u0010B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\u000c\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
  }
  d2 = {
    "Landroidx/savedstate/Recreator;",
    "Landroidx/lifecycle/LifecycleEventObserver;",
    "owner",
    "Landroidx/savedstate/SavedStateRegistryOwner;",
    "<init>",
    "(Landroidx/savedstate/SavedStateRegistryOwner;)V",
    "onStateChanged",
    "",
    "source",
    "Landroidx/lifecycle/LifecycleOwner;",
    "event",
    "Landroidx/lifecycle/Lifecycle$Event;",
    "reflectiveNew",
    "className",
    "",
    "SavedStateProvider",
    "Companion",
    "savedstate_release"
  }
  k = 1
  mv = {
    2,
    0,
    0
  }
  xi = 48
.end annotation

.field public final static CLASSES_KEY:Ljava/lang/String; = "classes_to_restore"

.field public final static COMPONENT_KEY:Ljava/lang/String; = "androidx.savedstate.Restarter"

.field public final static Companion:Landroidx/savedstate/Recreator$Companion;

.field private final owner:Landroidx/savedstate/SavedStateRegistryOwner;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Landroidx/savedstate/Recreator$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Landroidx/savedstate/Recreator$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Landroidx/savedstate/Recreator;->Companion:Landroidx/savedstate/Recreator$Companion;
    return-void
.end method

.method public constructor <init>(Landroidx/savedstate/SavedStateRegistryOwner;)V
  .registers 3
    const-string v0, "owner"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/savedstate/Recreator;->owner:Landroidx/savedstate/SavedStateRegistryOwner;
    return-void
.end method

.method private final reflectiveNew(Ljava/lang/String;)V
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L7
  .catch Ljava/lang/NoSuchMethodException; { :L1 .. :L2 } :L6
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 6
  .line 49
    const-string v0, "Class "
  :L0
  .line 50
    const-class v1, Landroidx/savedstate/Recreator;
    invoke-virtual { v1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    const/4 v2, 0
    invoke-static { p1, v2, v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v1
  .line 51
    const-class v3, Landroidx/savedstate/SavedStateRegistry$AutoRecreated;
    invoke-virtual { v1, v3 }, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object v1
  .line 49
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  :L1
  .line 57
    new-array v3, v2, [Ljava/lang/Class;
    invoke-virtual { v1, v3 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  :L2
    const/4 v1, 1
  .line 65
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Constructor;->setAccessible(Z)V
  :L3
  .line 68
    new-array v1, v2, [Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 67
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Landroidx/savedstate/SavedStateRegistry$AutoRecreated;
  :L4
  .line 72
    iget-object p1, p0, Landroidx/savedstate/Recreator;->owner:Landroidx/savedstate/SavedStateRegistryOwner;
    invoke-interface { v0, p1 }, Landroidx/savedstate/SavedStateRegistry$AutoRecreated;->onRecreated(Landroidx/savedstate/SavedStateRegistryOwner;)V
    return-void
  :L5
    move-exception v0
  .line 70
    new-instance v1, Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Failed to instantiate "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast v0, Ljava/lang/Throwable;
    invoke-direct { v1, p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
  :L6
    move-exception p1
  .line 59
    new-instance v2, Ljava/lang/IllegalStateException;
  .line 60
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " must have default constructor in order to be automatically recreated"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 62
    check-cast p1, Ljava/lang/Throwable;
  .line 59
    invoke-direct { v2, v0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
  :L7
    move-exception v1
  .line 53
    new-instance v2, Ljava/lang/RuntimeException;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " wasn't found"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast v1, Ljava/lang/Throwable;
    invoke-direct { v2, p1, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
.end method

.method public onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
  .registers 4
    const-string v0, "source"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "event"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 26
    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;
    if-ne p2, v0, :L4
  .line 29
    invoke-interface { p1 }, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;
    move-result-object p1
    move-object p2, p0
    check-cast p2, Landroidx/lifecycle/LifecycleObserver;
    invoke-virtual { p1, p2 }, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V
  .line 31
    iget-object p1, p0, Landroidx/savedstate/Recreator;->owner:Landroidx/savedstate/SavedStateRegistryOwner;
    invoke-interface { p1 }, Landroidx/savedstate/SavedStateRegistryOwner;->getSavedStateRegistry()Landroidx/savedstate/SavedStateRegistry;
    move-result-object p1
  .line 32
    const-string p2, "androidx.savedstate.Restarter"
    invoke-virtual { p1, p2 }, Landroidx/savedstate/SavedStateRegistry;->consumeRestoredStateForKey(Ljava/lang/String;)Landroid/os/Bundle;
    move-result-object p1
    if-nez p1, :L0
    goto :L2
  :L0
  .line 99
    invoke-static { p1 }, Landroidx/savedstate/SavedStateReader;->constructor\u002dimpl(Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object p1
  .line 35
    const-string p2, "classes_to_restore"
    invoke-static { p1, p2 }, Landroidx/savedstate/SavedStateReader;->getStringListOrNull\u002dimpl(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L3
  .line 42
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
  .line 43
    invoke-direct { p0, p2 }, Landroidx/savedstate/Recreator;->reflectiveNew(Ljava/lang/String;)V
    goto :L1
  :L2
    return-void
  :L3
  .line 36
    new-instance p1, Ljava/lang/IllegalStateException;
  .line 37
    const-string p2, "SavedState with restored state for the component \"androidx.savedstate.Restarter\" must contain list of strings by the key \"classes_to_restore\""
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 27
    new-instance p1, Ljava/lang/AssertionError;
    const-string p2, "Next event must be ON_CREATE"
    invoke-direct { p1, p2 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw p1
.end method
