.class public Lcom/baidu/trace/model/StatusCodes;
.super Ljava/lang/Object;

.field public final static AUTHENTICATION_FAILED:I = 14004

.field public final static AUTHENTICATION_UNFINISHED:I = 14003

.field public final static BOS_UNINITIALIZED:I = 16000

.field public final static CACHE_TRACK_NOT_UPLOAD:I = 11004

.field public final static CLOSED:I = 2

.field public final static CREATE_FENCE_FAILED:I = 15001

.field public final static DELETE_FENCE_FAILED:I = 15003

.field public final static FAILED:I = 1

.field public final static GATHER_STARTED:I = 12003

.field public final static GATHER_STOPPED:I = 13003

.field public final static GPS_STATUS_ACTION:Ljava/lang/String; = "com.baidu.trace.action.GPS_STATUS"

.field public final static LOCATED:I = 0

.field public final static MSG_AUTHENTICATION_FAILED:Ljava/lang/String; = "\u9274\u6743\u5931\u8d25"

.field public final static MSG_AUTHENTICATION_UNFINISHED:Ljava/lang/String; = "\u9274\u6743\u672a\u5b8c\u6210"

.field public final static MSG_BOS_UNINITIALIZED:Ljava/lang/String; = "\u5b58\u50a8\u670d\u52a1\u672a\u521d\u59cb\u5316"

.field public final static MSG_CACHE_TRACK_NOT_UPLOAD_:Ljava/lang/String; = "\u670d\u52a1\u505c\u6b62\u6210\u529f\uff0c\u8fd8\u6709\u672a\u4e0a\u4f20\u7684\u7f13\u5b58\u8f68\u8ff9"

.field public final static MSG_CREATE_FENCE_FAILED:Ljava/lang/String; = "\u521b\u5efa\u672c\u5730\u56f4\u680f\u5931\u8d25"

.field public final static MSG_DELETE_FENCE_FAILED:Ljava/lang/String; = "\u5220\u9664\u672c\u5730\u56f4\u680f\u5931\u8d25"

.field public final static MSG_FAILED:Ljava/lang/String; = "\u5931\u8d25"

.field public final static MSG_GATHER_STARTED:Ljava/lang/String; = "\u91c7\u96c6\u5df2\u5f00\u542f"

.field public final static MSG_GATHER_STOPPED:Ljava/lang/String; = "\u91c7\u96c6\u5df2\u505c\u6b62"

.field public final static MSG_GPS_CLOSED:Ljava/lang/String; = "\u5df2\u5173\u95edGPS"

.field public final static MSG_GPS_LOCATED:Ljava/lang/String; = "\u5df2\u901a\u8fc7GPS\u5b9a\u4f4d"

.field public final static MSG_GPS_SEARCHING:Ljava/lang/String; = "\u6b63\u5728\u641c\u7d22GPS"

.field public final static MSG_NETWORK_NOT_AVAILABLE:Ljava/lang/String; = "\u7f51\u7edc\u4e0d\u53ef\u7528"

.field public final static MSG_NOT_EXIST_FENCE:Ljava/lang/String; = "\u6307\u5b9afenceId\u4e0d\u5b58\u5728"

.field public final static MSG_NOT_EXIST_OBJECT_KEY:Ljava/lang/String; = "\u6307\u5b9aobjectKey\u4e0d\u5b58\u5728"

.field public final static MSG_NOT_GRANTED_PERMISSIONS:Ljava/lang/String; = "\u672a\u6388\u4e88GPS\u5b9a\u4f4d\u6240\u9700\u6743\u9650"

.field public final static MSG_NOT_START_TRACE:Ljava/lang/String; = "\u670d\u52a1\u672a\u5f00\u542f"

.field public final static MSG_PARAMETER_ERROR:Ljava/lang/String; = "\u53c2\u6570\u9519\u8bef"

.field public final static MSG_PARSE_RESPONSE_FAILED:Ljava/lang/String; = "\u54cd\u5e94\u89e3\u6790\u5931\u8d25"

.field public final static MSG_REQUEST_FAILED:Ljava/lang/String; = "\u8bf7\u6c42\u5931\u8d25"

.field public final static MSG_SERVICE_INTERNAL_ERROR:Ljava/lang/String; = "\u670d\u52a1\u5185\u90e8\u9519\u8bef"

.field public final static MSG_START_GATHER_FAILED:Ljava/lang/String; = "\u91c7\u96c6\u5f00\u542f\u5931\u8d25"

.field public final static MSG_START_GATHER_NOT_STARTED:Ljava/lang/String; = "\u670d\u52a1\u672a\u5f00\u542f"

.field public final static MSG_START_GATHER_REQUEST_FAILED:Ljava/lang/String; = "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"

.field public final static MSG_START_TRACE_ENTITY_EXCESS:Ljava/lang/String; = "\u670d\u52a1\u5f00\u542f\u5931\u8d25\uff0centity\u6570\u91cf\u8d85\u9650"

.field public final static MSG_START_TRACE_FAILED:Ljava/lang/String; = "\u670d\u52a1\u5f00\u542f\u5931\u8d25"

.field public final static MSG_START_TRACE_NETWORK_CLOSED:Ljava/lang/String; = "\u7f51\u7edc\u672a\u5f00\u542f"

.field public final static MSG_START_TRACE_NETWORK_CONNECT_FAILED:Ljava/lang/String; = "\u7f51\u7edc\u8fde\u63a5\u5931\u8d25"

.field public final static MSG_START_TRACE_PARAMETER_ERROR:Ljava/lang/String; = "\u53c2\u6570\u9519\u8bef"

.field public final static MSG_START_TRACE_REQUEST_FAILED:Ljava/lang/String; = "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"

.field public final static MSG_STOPPING_TRACE:Ljava/lang/String; = "\u670d\u52a1\u6b63\u5728\u505c\u6b62"

.field public final static MSG_STOP_GATHER_FAILED:Ljava/lang/String; = "\u91c7\u96c6\u505c\u6b62\u5931\u8d25"

.field public final static MSG_STOP_GATHER_NOT_STARTED:Ljava/lang/String; = "\u670d\u52a1\u672a\u5f00\u542f"

.field public final static MSG_STOP_GATHER_REQUEST_FAILED:Ljava/lang/String; = "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"

.field public final static MSG_STOP_TRACE_FAILED:Ljava/lang/String; = "\u670d\u52a1\u505c\u6b62\u5931\u8d25"

.field public final static MSG_STOP_TRACE_REQUEST_FAILED:Ljava/lang/String; = "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"

.field public final static MSG_SUCCESS:Ljava/lang/String; = "\u6210\u529f"

.field public final static MSG_TRACE_STARTED:Ljava/lang/String; = "\u670d\u52a1\u5df2\u5f00\u542f"

.field public final static MSG_TRACE_STARTING:Ljava/lang/String; = "\u670d\u52a1\u6b63\u5728\u5f00\u542f"

.field public final static MSG_TRACE_STOPPING:Ljava/lang/String; = "\u670d\u52a1\u6b63\u5728\u505c\u6b62"

.field public final static MSG_UPDATE_FENCE_FAILED:Ljava/lang/String; = "\u66f4\u65b0\u672c\u5730\u56f4\u680f\u5931\u8d25"

.field public final static NETWORK_NOT_AVAILABLE:I = 14002

.field public final static NOT_EXIST_FENCE:I = 15000

.field public final static NOT_EXIST_OBJECT_KEY:I = 16001

.field public final static NOT_GRANTED_PERMISSIONS:I = 3

.field public final static NOT_START_TRACE:I = 11002

.field public final static PARAMETER_ERROR:I = 2

.field public final static PARSE_RESPONSE_FAILED:I = 14000

.field public final static REQUEST_FAILED:I = 14001

.field public final static SEARCHING:I = 1

.field public final static SERVICE_INTERNAL_ERROR:I = 1

.field public final static START_GATHER_FAILED:I = 12001

.field public final static START_GATHER_NOT_STARTED:I = 12002

.field public final static START_GATHER_REQUEST_FAILED:I = 12000

.field public final static START_TRACE_FAILED:I = 10001

.field public final static START_TRACE_NETWORK_CLOSED:I = 10004

.field public final static START_TRACE_NETWORK_CONNECT_FAILED:I = 10003

.field public final static START_TRACE_PARAMETER_ERROR:I = 10002

.field public final static START_TRACE_REQUEST_FAILED:I = 10000

.field public final static STOPPING_TRACE:I = 11003

.field public final static STOP_GATHER_FAILED:I = 13001

.field public final static STOP_GATHER_NOT_STARTED:I = 13002

.field public final static STOP_GATHER_REQUEST_FAILED:I = 13000

.field public final static STOP_TRACE_FAILED:I = 11001

.field public final static STOP_TRACE_REQUEST_FAILED:I = 11000

.field public final static SUCCESS:I = 0

.field public final static TRACE_STARTED:I = 10006

.field public final static TRACE_STARTING:I = 10005

.field public final static TRACE_STOPPING:I = 10007

.field public final static UPDATE_FENCE_FAILED:I = 15002

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
