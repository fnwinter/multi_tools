.class interface abstract Landroidx/transition/Transition$TransitionNotification;
.super Ljava/lang/Object;
.source "Transition.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/Transition;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1544
  name = "TransitionNotification"
.end annotation

.field public final static ON_CANCEL:Landroidx/transition/Transition$TransitionNotification;

.field public final static ON_END:Landroidx/transition/Transition$TransitionNotification;

.field public final static ON_PAUSE:Landroidx/transition/Transition$TransitionNotification;

.field public final static ON_RESUME:Landroidx/transition/Transition$TransitionNotification;

.field public final static ON_START:Landroidx/transition/Transition$TransitionNotification;

.method static constructor <clinit>()V
  .registers 1
  .line 2686
    new-instance v0, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda0;-><init>()V
    sput-object v0, Landroidx/transition/Transition$TransitionNotification;->ON_START:Landroidx/transition/Transition$TransitionNotification;
  .line 2691
    new-instance v0, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda1;
    invoke-direct { v0 }, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda1;-><init>()V
    sput-object v0, Landroidx/transition/Transition$TransitionNotification;->ON_END:Landroidx/transition/Transition$TransitionNotification;
  .line 2696
    new-instance v0, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda2;
    invoke-direct { v0 }, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda2;-><init>()V
    sput-object v0, Landroidx/transition/Transition$TransitionNotification;->ON_CANCEL:Landroidx/transition/Transition$TransitionNotification;
  .line 2702
    new-instance v0, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda3;
    invoke-direct { v0 }, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda3;-><init>()V
    sput-object v0, Landroidx/transition/Transition$TransitionNotification;->ON_PAUSE:Landroidx/transition/Transition$TransitionNotification;
  .line 2708
    new-instance v0, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda4;
    invoke-direct { v0 }, Landroidx/transition/Transition$TransitionNotification$$ExternalSyntheticLambda4;-><init>()V
    sput-object v0, Landroidx/transition/Transition$TransitionNotification;->ON_RESUME:Landroidx/transition/Transition$TransitionNotification;
    return-void
.end method

.method public static synthetic lambda$static$0(Landroidx/transition/Transition$TransitionListener;Landroidx/transition/Transition;Z)V
  .registers 3
  .line 2697
    invoke-interface { p0, p1 }, Landroidx/transition/Transition$TransitionListener;->onTransitionCancel(Landroidx/transition/Transition;)V
    return-void
.end method

.method public static synthetic lambda$static$1(Landroidx/transition/Transition$TransitionListener;Landroidx/transition/Transition;Z)V
  .registers 3
  .line 2703
    invoke-interface { p0, p1 }, Landroidx/transition/Transition$TransitionListener;->onTransitionPause(Landroidx/transition/Transition;)V
    return-void
.end method

.method public static synthetic lambda$static$2(Landroidx/transition/Transition$TransitionListener;Landroidx/transition/Transition;Z)V
  .registers 3
  .line 2709
    invoke-interface { p0, p1 }, Landroidx/transition/Transition$TransitionListener;->onTransitionResume(Landroidx/transition/Transition;)V
    return-void
.end method

.method public abstract notifyListener(Landroidx/transition/Transition$TransitionListener;Landroidx/transition/Transition;Z)V
.end method
