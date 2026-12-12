.class public Lcom/clj/fastble/data/BleMsg;
.super Ljava/lang/Object;
.source "BleMsg.java"

.field public final static KEY_INDICATE_BUNDLE_STATUS:Ljava/lang/String; = "indicate_status"

.field public final static KEY_INDICATE_BUNDLE_VALUE:Ljava/lang/String; = "indicate_value"

.field public final static KEY_NOTIFY_BUNDLE_STATUS:Ljava/lang/String; = "notify_status"

.field public final static KEY_NOTIFY_BUNDLE_VALUE:Ljava/lang/String; = "notify_value"

.field public final static KEY_READ_BUNDLE_STATUS:Ljava/lang/String; = "read_status"

.field public final static KEY_READ_BUNDLE_VALUE:Ljava/lang/String; = "read_value"

.field public final static KEY_READ_RSSI_BUNDLE_STATUS:Ljava/lang/String; = "rssi_status"

.field public final static KEY_READ_RSSI_BUNDLE_VALUE:Ljava/lang/String; = "rssi_value"

.field public final static KEY_SET_MTU_BUNDLE_STATUS:Ljava/lang/String; = "mtu_status"

.field public final static KEY_SET_MTU_BUNDLE_VALUE:Ljava/lang/String; = "mtu_value"

.field public final static KEY_WRITE_BUNDLE_STATUS:Ljava/lang/String; = "write_status"

.field public final static KEY_WRITE_BUNDLE_VALUE:Ljava/lang/String; = "write_value"

.field public final static MSG_CHA_INDICATE_DATA_CHANGE:I = 35

.field public final static MSG_CHA_INDICATE_RESULT:I = 34

.field public final static MSG_CHA_INDICATE_START:I = 33

.field public final static MSG_CHA_NOTIFY_DATA_CHANGE:I = 19

.field public final static MSG_CHA_NOTIFY_RESULT:I = 18

.field public final static MSG_CHA_NOTIFY_START:I = 17

.field public final static MSG_CHA_READ_RESULT:I = 66

.field public final static MSG_CHA_READ_START:I = 65

.field public final static MSG_CHA_WRITE_RESULT:I = 50

.field public final static MSG_CHA_WRITE_START:I = 49

.field public final static MSG_CONNECT_FAIL:I = 1

.field public final static MSG_CONNECT_OVER_TIME:I = 7

.field public final static MSG_DISCONNECTED:I = 2

.field public final static MSG_DISCOVER_FAIL:I = 5

.field public final static MSG_DISCOVER_SERVICES:I = 4

.field public final static MSG_DISCOVER_SUCCESS:I = 6

.field public final static MSG_READ_RSSI_RESULT:I = 82

.field public final static MSG_READ_RSSI_START:I = 81

.field public final static MSG_RECONNECT:I = 3

.field public final static MSG_SCAN_DEVICE:I = 0

.field public final static MSG_SET_MTU_RESULT:I = 98

.field public final static MSG_SET_MTU_START:I = 97

.field public final static MSG_SPLIT_WRITE_NEXT:I = 51

.method public constructor <init>()V
  .registers 1
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
