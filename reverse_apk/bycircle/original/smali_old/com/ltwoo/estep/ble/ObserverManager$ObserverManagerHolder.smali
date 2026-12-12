.class Lcom/ltwoo/estep/ble/ObserverManager$ObserverManagerHolder;
.super Ljava/lang/Object;
.source "ObserverManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/ObserverManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ObserverManagerHolder"
.end annotation

.field private final static sObserverManager:Lcom/ltwoo/estep/ble/ObserverManager;

.method static bridge synthetic \u002d$$Nest$sfgetsObserverManager()Lcom/ltwoo/estep/ble/ObserverManager;
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/ble/ObserverManager$ObserverManagerHolder;->sObserverManager:Lcom/ltwoo/estep/ble/ObserverManager;
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 1
  .line 17
    new-instance v0, Lcom/ltwoo/estep/ble/ObserverManager;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/ObserverManager;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/ObserverManager$ObserverManagerHolder;->sObserverManager:Lcom/ltwoo/estep/ble/ObserverManager;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
