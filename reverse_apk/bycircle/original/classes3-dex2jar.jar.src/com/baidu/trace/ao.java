package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.Fence;
import com.baidu.trace.api.fence.MonitoredAction;
import com.baidu.trace.api.fence.MonitoredStatus;
import com.baidu.trace.api.fence.MonitoredStatusInfo;
import com.baidu.trace.b.g;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import java.io.File;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONException;
import org.json.JSONObject;

public final class ao {
  private Map<Long, Fence> a = new ConcurrentHashMap<>();
  
  private Map<Long, MonitoredStatus> b = new ConcurrentHashMap<>();
  
  private bu.a c;
  
  public ao(Context paramContext) {
    try {
      File file = new File();
      String str = g.b(paramContext);
      StringBuilder stringBuilder = new StringBuilder();
      this("/data/data/");
      this(stringBuilder.append(str).append("/shared_prefs").toString(), "fenceStatus.xml");
      if (file.exists())
        file.delete(); 
    } catch (Exception exception) {}
  }
  
  private void a(CircleFence paramCircleFence, bu.a parama, MonitoredAction paramMonitoredAction, Handler paramHandler) {
    JSONObject jSONObject1 = new JSONObject();
    JSONObject jSONObject2 = new JSONObject();
    JSONObject jSONObject3 = new JSONObject();
    try {
      jSONObject1.put("fence_id", paramCircleFence.getFenceId());
      jSONObject1.put("fence", paramCircleFence.getFenceName());
      jSONObject1.put("monitored_person", paramCircleFence.getMonitoredPerson());
      jSONObject1.put("action", paramMonitoredAction.name());
      jSONObject2.put("time", g.b());
      jSONObject2.put("latitude", (parama.getLocation()).latitude);
      jSONObject2.put("longitude", (parama.getLocation()).longitude);
      jSONObject2.put("radius", parama.getRadius());
      jSONObject2.put("coord_type", CoordType.bd09ll.name());
      jSONObject1.put("cur_point", jSONObject2);
      if (this.c == null)
        this.c = parama; 
      jSONObject3.put("time", this.c.getLocTime());
      jSONObject3.put("latitude", (this.c.getLocation()).latitude);
      jSONObject3.put("longitude", (this.c.getLocation()).longitude);
      jSONObject3.put("radius", this.c.getRadius());
      jSONObject3.put("coord_type", CoordType.bd09ll.name());
      jSONObject1.put("pre_point", jSONObject3);
      as.a(paramCircleFence, paramMonitoredAction, jSONObject2.toString(), jSONObject3.toString());
      Message message = paramHandler.obtainMessage(163);
      message.obj = jSONObject1.toString();
      paramHandler.sendMessage(message);
    } catch (JSONException jSONException) {}
  }
  
  private void b(long paramLong, MonitoredStatus paramMonitoredStatus) {
    this.b.put(Long.valueOf(paramLong), paramMonitoredStatus);
    as.a(paramLong, paramMonitoredStatus);
  }
  
  protected final void a(long paramLong) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: lload_1
    //   7: invokestatic valueOf : (J)Ljava/lang/Long;
    //   10: invokeinterface remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   15: pop
    //   16: aload_0
    //   17: monitorexit
    //   18: return
    //   19: astore_3
    //   20: aload_0
    //   21: monitorexit
    //   22: aload_3
    //   23: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	19	finally
    //   20	22	19	finally
  }
  
  protected final void a(long paramLong, Fence paramFence) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: lload_1
    //   7: invokestatic valueOf : (J)Ljava/lang/Long;
    //   10: aload_3
    //   11: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   16: pop
    //   17: aload_0
    //   18: monitorexit
    //   19: return
    //   20: astore_3
    //   21: aload_0
    //   22: monitorexit
    //   23: aload_3
    //   24: athrow
    // Exception table:
    //   from	to	target	type
    //   2	17	20	finally
    //   21	23	20	finally
  }
  
  protected final void a(long paramLong, MonitoredStatus paramMonitoredStatus) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield b : Ljava/util/Map;
    //   6: lload_1
    //   7: invokestatic valueOf : (J)Ljava/lang/Long;
    //   10: aload_3
    //   11: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   16: pop
    //   17: aload_0
    //   18: monitorexit
    //   19: return
    //   20: astore_3
    //   21: aload_0
    //   22: monitorexit
    //   23: aload_3
    //   24: athrow
    // Exception table:
    //   from	to	target	type
    //   2	17	20	finally
    //   21	23	20	finally
  }
  
  protected final void a(bu.a parama, Handler paramHandler) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: invokeinterface values : ()Ljava/util/Collection;
    //   11: invokeinterface iterator : ()Ljava/util/Iterator;
    //   16: astore #6
    //   18: aload #6
    //   20: invokeinterface hasNext : ()Z
    //   25: ifeq -> 270
    //   28: aload #6
    //   30: invokeinterface next : ()Ljava/lang/Object;
    //   35: checkcast com/baidu/trace/api/fence/Fence
    //   38: astore #5
    //   40: aload #5
    //   42: instanceof com/baidu/trace/api/fence/CircleFence
    //   45: ifeq -> 18
    //   48: aload #5
    //   50: checkcast com/baidu/trace/api/fence/CircleFence
    //   53: astore #7
    //   55: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   58: aload #7
    //   60: invokevirtual getMonitoredPerson : ()Ljava/lang/String;
    //   63: invokevirtual equals : (Ljava/lang/Object;)Z
    //   66: ifeq -> 18
    //   69: aload #7
    //   71: invokevirtual getDenoise : ()I
    //   74: ifle -> 91
    //   77: aload_1
    //   78: invokevirtual getRadius : ()D
    //   81: aload #7
    //   83: invokevirtual getDenoise : ()I
    //   86: i2d
    //   87: dcmpl
    //   88: ifgt -> 18
    //   91: aload #7
    //   93: invokevirtual getCenter : ()Lcom/baidu/trace/model/LatLng;
    //   96: astore #8
    //   98: getstatic com/baidu/trace/api/fence/MonitoredStatus.unknown : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   101: astore #5
    //   103: aload_0
    //   104: getfield b : Ljava/util/Map;
    //   107: aload #7
    //   109: invokevirtual getFenceId : ()J
    //   112: invokestatic valueOf : (J)Ljava/lang/Long;
    //   115: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   120: ifeq -> 145
    //   123: aload_0
    //   124: getfield b : Ljava/util/Map;
    //   127: aload #7
    //   129: invokevirtual getFenceId : ()J
    //   132: invokestatic valueOf : (J)Ljava/lang/Long;
    //   135: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   140: checkcast com/baidu/trace/api/fence/MonitoredStatus
    //   143: astore #5
    //   145: aload #8
    //   147: aload_1
    //   148: invokevirtual getLocation : ()Lcom/baidu/trace/model/LatLng;
    //   151: invokestatic a : (Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/LatLng;)D
    //   154: dstore_3
    //   155: aload #7
    //   157: invokevirtual getRadius : ()D
    //   160: dload_3
    //   161: dcmpl
    //   162: ifle -> 219
    //   165: getstatic com/baidu/trace/api/fence/MonitoredStatus.unknown : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   168: aload #5
    //   170: if_acmpeq -> 181
    //   173: getstatic com/baidu/trace/api/fence/MonitoredStatus.out : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   176: aload #5
    //   178: if_acmpne -> 18
    //   181: aload_0
    //   182: aload #7
    //   184: invokevirtual getFenceId : ()J
    //   187: getstatic com/baidu/trace/api/fence/MonitoredStatus.in : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   190: invokespecial b : (JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    //   193: getstatic com/baidu/trace/api/fence/MonitoredStatus.out : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   196: aload #5
    //   198: if_acmpne -> 18
    //   201: getstatic com/baidu/trace/api/fence/MonitoredAction.enter : Lcom/baidu/trace/api/fence/MonitoredAction;
    //   204: astore #5
    //   206: aload_0
    //   207: aload #7
    //   209: aload_1
    //   210: aload #5
    //   212: aload_2
    //   213: invokespecial a : (Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/bu$a;Lcom/baidu/trace/api/fence/MonitoredAction;Landroid/os/Handler;)V
    //   216: goto -> 18
    //   219: getstatic com/baidu/trace/api/fence/MonitoredStatus.in : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   222: aload #5
    //   224: if_acmpne -> 247
    //   227: aload_0
    //   228: aload #7
    //   230: invokevirtual getFenceId : ()J
    //   233: getstatic com/baidu/trace/api/fence/MonitoredStatus.out : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   236: invokespecial b : (JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    //   239: getstatic com/baidu/trace/api/fence/MonitoredAction.exit : Lcom/baidu/trace/api/fence/MonitoredAction;
    //   242: astore #5
    //   244: goto -> 206
    //   247: getstatic com/baidu/trace/api/fence/MonitoredStatus.unknown : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   250: aload #5
    //   252: if_acmpne -> 18
    //   255: aload_0
    //   256: aload #7
    //   258: invokevirtual getFenceId : ()J
    //   261: getstatic com/baidu/trace/api/fence/MonitoredStatus.out : Lcom/baidu/trace/api/fence/MonitoredStatus;
    //   264: invokespecial b : (JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    //   267: goto -> 18
    //   270: aload_0
    //   271: aload_1
    //   272: putfield c : Lcom/baidu/trace/bu$a;
    //   275: aload_0
    //   276: monitorexit
    //   277: return
    //   278: astore_1
    //   279: aload_0
    //   280: monitorexit
    //   281: aload_1
    //   282: athrow
    // Exception table:
    //   from	to	target	type
    //   2	18	278	finally
    //   18	91	278	finally
    //   91	103	278	finally
    //   103	145	278	finally
    //   145	181	278	finally
    //   181	206	278	finally
    //   206	216	278	finally
    //   219	244	278	finally
    //   247	267	278	finally
    //   270	275	278	finally
    //   279	281	278	finally
  }
  
  protected final void a(String paramString, LatLng paramLatLng, List<MonitoredStatusInfo> paramList) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: invokeinterface values : ()Ljava/util/Collection;
    //   11: invokeinterface iterator : ()Ljava/util/Iterator;
    //   16: astore #4
    //   18: aload #4
    //   20: invokeinterface hasNext : ()Z
    //   25: ifeq -> 47
    //   28: aload #4
    //   30: invokeinterface next : ()Ljava/lang/Object;
    //   35: checkcast com/baidu/trace/api/fence/Fence
    //   38: aload_1
    //   39: aload_2
    //   40: aload_3
    //   41: invokestatic a : (Lcom/baidu/trace/api/fence/Fence;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
    //   44: goto -> 18
    //   47: aload_0
    //   48: monitorexit
    //   49: return
    //   50: astore_1
    //   51: aload_0
    //   52: monitorexit
    //   53: aload_1
    //   54: athrow
    // Exception table:
    //   from	to	target	type
    //   2	18	50	finally
    //   18	44	50	finally
    //   51	53	50	finally
  }
  
  protected final boolean a() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: astore_2
    //   7: aload_2
    //   8: ifnull -> 29
    //   11: aload_2
    //   12: invokeinterface isEmpty : ()Z
    //   17: istore_1
    //   18: iload_1
    //   19: ifeq -> 25
    //   22: goto -> 29
    //   25: aload_0
    //   26: monitorexit
    //   27: iconst_0
    //   28: ireturn
    //   29: aload_0
    //   30: monitorexit
    //   31: iconst_1
    //   32: ireturn
    //   33: astore_2
    //   34: aload_0
    //   35: monitorexit
    //   36: aload_2
    //   37: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	33	finally
    //   11	18	33	finally
    //   34	36	33	finally
  }
  
  protected final Fence b(long paramLong) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: astore_3
    //   7: aload_3
    //   8: ifnonnull -> 15
    //   11: aload_0
    //   12: monitorexit
    //   13: aconst_null
    //   14: areturn
    //   15: aload_3
    //   16: lload_1
    //   17: invokestatic valueOf : (J)Ljava/lang/Long;
    //   20: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   25: checkcast com/baidu/trace/api/fence/Fence
    //   28: astore_3
    //   29: aload_0
    //   30: monitorexit
    //   31: aload_3
    //   32: areturn
    //   33: astore_3
    //   34: aload_0
    //   35: monitorexit
    //   36: aload_3
    //   37: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	33	finally
    //   15	29	33	finally
    //   34	36	33	finally
  }
  
  protected final void b() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokevirtual c : ()V
    //   6: aload_0
    //   7: aconst_null
    //   8: putfield a : Ljava/util/Map;
    //   11: aload_0
    //   12: aconst_null
    //   13: putfield b : Ljava/util/Map;
    //   16: aload_0
    //   17: monitorexit
    //   18: return
    //   19: astore_1
    //   20: aload_0
    //   21: monitorexit
    //   22: aload_1
    //   23: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	19	finally
    //   20	22	19	finally
  }
  
  protected final void c() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield a : Ljava/util/Map;
    //   6: astore_1
    //   7: aload_1
    //   8: ifnull -> 17
    //   11: aload_1
    //   12: invokeinterface clear : ()V
    //   17: aload_0
    //   18: getfield b : Ljava/util/Map;
    //   21: astore_1
    //   22: aload_1
    //   23: ifnull -> 32
    //   26: aload_1
    //   27: invokeinterface clear : ()V
    //   32: aload_0
    //   33: monitorexit
    //   34: return
    //   35: astore_1
    //   36: aload_0
    //   37: monitorexit
    //   38: aload_1
    //   39: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	35	finally
    //   11	17	35	finally
    //   17	22	35	finally
    //   26	32	35	finally
    //   36	38	35	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ao.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */