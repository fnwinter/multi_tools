.class final enum Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
.super Ljava/lang/Enum;
.source "BleBluetooth.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/clj/fastble/bluetooth/BleBluetooth;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "LastState"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;

.field public final static enum CONNECT_CONNECTED:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;

.field public final static enum CONNECT_CONNECTING:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;

.field public final static enum CONNECT_DISCONNECT:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;

.field public final static enum CONNECT_FAILURE:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;

.field public final static enum CONNECT_IDLE:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;

.method static constructor <clinit>()V
  .registers 7
  .line 605
    new-instance v0, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    const-string v1, "CONNECT_IDLE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->CONNECT_IDLE:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .line 606
    new-instance v1, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    const-string v2, "CONNECT_CONNECTING"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->CONNECT_CONNECTING:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .line 607
    new-instance v2, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    const-string v3, "CONNECT_CONNECTED"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->CONNECT_CONNECTED:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .line 608
    new-instance v3, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    const-string v4, "CONNECT_FAILURE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->CONNECT_FAILURE:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .line 609
    new-instance v4, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    const-string v5, "CONNECT_DISCONNECT"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->CONNECT_DISCONNECT:Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .line 604
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    move-result-object v0
    sput-object v0, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->$VALUES:[Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 604
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .registers 2
  .line 604
    const-class v0, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    return-object p0
.end method

.method public static values()[Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
  .registers 1
  .line 604
    sget-object v0, Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->$VALUES:[Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    invoke-virtual { v0 }, [Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/clj/fastble/bluetooth/BleBluetooth$LastState;
    return-object v0
.end method
