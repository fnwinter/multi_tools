package com.baidu.trace;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.baidu.trace.a.a;
import com.baidu.trace.api.fence.AlarmPoint;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.Fence;
import com.baidu.trace.api.fence.FenceAlarmInfo;
import com.baidu.trace.api.fence.FenceInfo;
import com.baidu.trace.api.fence.FenceShape;
import com.baidu.trace.api.fence.HistoryAlarmRequest;
import com.baidu.trace.api.fence.MonitoredAction;
import com.baidu.trace.api.fence.MonitoredStatus;
import com.baidu.trace.api.fence.MonitoredStatusInfo;
import com.baidu.trace.api.track.CacheTrackInfo;
import com.baidu.trace.api.track.QueryCacheTrackRequest;
import com.baidu.trace.b.e;
import com.baidu.trace.b.g;
import com.baidu.trace.model.CoordType;
import java.io.File;
import java.util.ArrayList;
import java.util.Deque;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Queue;
import org.json.JSONException;
import org.json.JSONObject;

public class as extends Thread {
  private static w a;
  
  private static SQLiteDatabase b;
  
  private static boolean c = false;
  
  private static File d;
  
  private static int e;
  
  private int f;
  
  private String g;
  
  public as(int paramInt, String paramString) {
    this.f = paramInt;
    this.g = paramString;
  }
  
  protected static long a(Context paramContext, String paramString1, String paramString2, CoordType paramCoordType, int paramInt, FenceShape paramFenceShape, String paramString3) {
    a(paramContext);
    null = b;
    long l2 = -1L;
    if (null == null)
      return -1L; 
    c();
    b.beginTransaction();
    long l1 = l2;
    try {
      ContentValues contentValues = new ContentValues();
      l1 = l2;
      this();
      l1 = l2;
      contentValues.put("fence_name", paramString1);
      l1 = l2;
      contentValues.put("monitored_person", paramString2);
      l1 = l2;
      contentValues.put("coord_type", paramCoordType.name());
      l1 = l2;
      contentValues.put("denoise", Integer.valueOf(paramInt));
      l1 = l2;
      contentValues.put("fence_shape", paramFenceShape.name());
      l1 = l2;
      contentValues.put("create_time", g.d());
      l1 = l2;
      contentValues.put("modify_time", g.d());
      l1 = l2;
      contentValues.put("monitored_status", MonitoredStatus.unknown.name());
      l1 = l2;
      contentValues.put("fence_extern_info", paramString3);
      l1 = l2;
      l2 = b.insert("trace_fence", null, contentValues);
      l1 = l2;
      b.setTransactionSuccessful();
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
    return l1;
  }
  
  protected static CircleFence a(Context paramContext, long paramLong) {
    CircleFence circleFence;
    a(paramContext);
    SQLiteDatabase sQLiteDatabase = b;
    paramContext = null;
    if (sQLiteDatabase == null)
      return null; 
    Cursor cursor = b.query("trace_fence", new String[] { "fence_id", "fence_name", "monitored_person", "coord_type", "denoise", "fence_shape", "fence_extern_info" }, "fence_id = ? ", new String[] { String.valueOf(paramLong) }, null, null, null);
    if (cursor == null)
      return null; 
    if (cursor.moveToNext()) {
      paramLong = cursor.getLong(0);
      String str4 = cursor.getString(1);
      String str3 = cursor.getString(2);
      CoordType coordType = CoordType.valueOf(cursor.getString(3));
      int i = cursor.getInt(4);
      String str1 = cursor.getString(5);
      String str2 = cursor.getString(6);
      if (!FenceShape.circle.name().equals(str1)) {
        if (cursor != null)
          cursor.close(); 
        return null;
      } 
      circleFence = CircleFence.buildLocalFence(paramLong, str4, str3, null, 0.0D, i, coordType);
      try {
        JSONObject jSONObject = new JSONObject();
        this(str2);
        am.a(jSONObject, circleFence);
      } catch (JSONException jSONException) {}
    } 
    if (cursor != null)
      cursor.close(); 
    return circleFence;
  }
  
  protected static String a(String paramString, int paramInt, Deque<az.a> paramDeque) {
    SQLiteDatabase sQLiteDatabase = b;
    String str = null;
    if (sQLiteDatabase == null)
      return null; 
    if (!a.d())
      return null; 
    StringBuffer stringBuffer = new StringBuffer("select * from trace_location");
    if (bn.g) {
      stringBuffer.append(" where entity_name like ?  limit 0,?;");
      String[] arrayOfString2 = new String[2];
      arrayOfString2[0] = paramString;
      arrayOfString2[1] = "10";
      String[] arrayOfString1 = arrayOfString2;
    } else if (bn.h) {
      stringBuffer.append(" where entity_name like (select entity_name from trace_location limit 1) limit 0,?;");
      String[] arrayOfString = new String[1];
      arrayOfString[0] = "10";
    } else {
      paramString = null;
    } 
    Cursor cursor = w.b(b, stringBuffer.toString(), (String[])paramString);
    if (cursor == null)
      return null; 
    paramInt = cursor.getCount();
    bf.c = paramInt;
    paramString = str;
    if (paramInt == 0) {
      if (bn.g) {
        bn.g = false;
      } else if (bn.h) {
        bn.h = false;
      } 
      cursor.close();
      return null;
    } 
    while (cursor.moveToNext()) {
      long l = cursor.getLong(cursor.getColumnIndex("loc_time"));
      paramString = cursor.getString(cursor.getColumnIndex("entity_name"));
      paramDeque.offer(new az.a(paramString, cursor.getBlob(cursor.getColumnIndex("location_data")), l));
    } 
    cursor.close();
    return paramString;
  }
  
  protected static void a() {
    // Byte code:
    //   0: iconst_0
    //   1: putstatic com/baidu/trace/as.c : Z
    //   4: getstatic com/baidu/trace/as.a : Lcom/baidu/trace/w;
    //   7: astore_0
    //   8: aload_0
    //   9: ifnonnull -> 19
    //   12: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   15: ifnonnull -> 19
    //   18: return
    //   19: aload_0
    //   20: ifnull -> 31
    //   23: aload_0
    //   24: invokevirtual close : ()V
    //   27: aconst_null
    //   28: putstatic com/baidu/trace/as.a : Lcom/baidu/trace/w;
    //   31: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   34: astore_0
    //   35: aload_0
    //   36: ifnull -> 47
    //   39: aload_0
    //   40: invokevirtual close : ()V
    //   43: aconst_null
    //   44: putstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   47: aconst_null
    //   48: putstatic com/baidu/trace/as.d : Ljava/io/File;
    //   51: return
    //   52: astore_0
    //   53: goto -> 47
    // Exception table:
    //   from	to	target	type
    //   23	31	52	java/lang/Exception
    //   31	35	52	java/lang/Exception
    //   39	47	52	java/lang/Exception
  }
  
  protected static void a(int paramInt) {
    if (paramInt < 50)
      return; 
    e = paramInt;
  }
  
  protected static void a(long paramLong, MonitoredStatus paramMonitoredStatus) {
    SQLiteDatabase sQLiteDatabase = b;
    if (sQLiteDatabase == null)
      return; 
    sQLiteDatabase.beginTransaction();
    try {
      ContentValues contentValues = new ContentValues();
      this();
      contentValues.put("monitored_status", paramMonitoredStatus.name());
      b.update("trace_fence", contentValues, "fence_id = ? ", new String[] { String.valueOf(paramLong) });
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
  }
  
  protected static void a(Context paramContext) {
    // Byte code:
    //   0: aload_0
    //   1: ifnull -> 79
    //   4: getstatic com/baidu/trace/as.a : Lcom/baidu/trace/w;
    //   7: ifnull -> 19
    //   10: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   13: ifnull -> 19
    //   16: goto -> 79
    //   19: ldc com/baidu/trace/as
    //   21: monitorenter
    //   22: getstatic com/baidu/trace/as.a : Lcom/baidu/trace/w;
    //   25: ifnonnull -> 41
    //   28: new com/baidu/trace/w
    //   31: astore_1
    //   32: aload_1
    //   33: aload_0
    //   34: invokespecial <init> : (Landroid/content/Context;)V
    //   37: aload_1
    //   38: putstatic com/baidu/trace/as.a : Lcom/baidu/trace/w;
    //   41: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   44: ifnonnull -> 69
    //   47: getstatic com/baidu/trace/as.c : Z
    //   50: ifne -> 69
    //   53: iconst_1
    //   54: putstatic com/baidu/trace/as.c : Z
    //   57: new com/baidu/trace/at
    //   60: astore_0
    //   61: aload_0
    //   62: invokespecial <init> : ()V
    //   65: aload_0
    //   66: invokevirtual start : ()V
    //   69: ldc com/baidu/trace/as
    //   71: monitorexit
    //   72: return
    //   73: astore_0
    //   74: ldc com/baidu/trace/as
    //   76: monitorexit
    //   77: aload_0
    //   78: athrow
    //   79: return
    // Exception table:
    //   from	to	target	type
    //   22	41	73	finally
    //   41	69	73	finally
    //   69	72	73	finally
  }
  
  protected static void a(Context paramContext, HistoryAlarmRequest paramHistoryAlarmRequest, List<FenceAlarmInfo> paramList) {
    a(paramContext);
    if (b == null)
      return; 
    ArrayList<String> arrayList = new ArrayList();
    String str2 = paramHistoryAlarmRequest.getMonitoredPerson();
    StringBuffer stringBuffer = new StringBuffer();
    if (g.a(str2)) {
      stringBuffer.append("monitored_person like ? ");
      arrayList.add(str2);
    } 
    List list = paramHistoryAlarmRequest.getFenceIds();
    if (paramHistoryAlarmRequest.getStartTime() > 0L) {
      stringBuffer.append(" and create_time >= ? ");
      arrayList.add(String.valueOf(paramHistoryAlarmRequest.getStartTime()));
    } 
    if (paramHistoryAlarmRequest.getEndTime() > 0L) {
      stringBuffer.append(" and create_time <= ? ");
      arrayList.add(String.valueOf(paramHistoryAlarmRequest.getEndTime()));
    } 
    if (list != null && !list.isEmpty()) {
      StringBuffer stringBuffer1 = new StringBuffer();
      for (byte b = 0; b < list.size(); b++) {
        stringBuffer1.append("?,");
        arrayList.add(String.valueOf(list.get(b)));
      } 
      stringBuffer1.deleteCharAt(stringBuffer1.length() - 1);
      stringBuffer.append(" and fence_id in( ").append(stringBuffer1.toString()).append(")");
    } 
    String[] arrayOfString = new String[arrayList.size()];
    arrayList.toArray(arrayOfString);
    SQLiteDatabase sQLiteDatabase = b;
    String str1 = stringBuffer.toString();
    Cursor cursor = sQLiteDatabase.query("trace_fence_alarm", new String[] { "fence_id", "fence_name", "monitored_person", "monitored_action", "cur_point", "pre_point" }, str1, arrayOfString, null, null, null);
    if (cursor == null)
      return; 
    while (true) {
      if (cursor.moveToNext()) {
        long l = cursor.getLong(0);
        String str3 = cursor.getString(1);
        String str4 = cursor.getString(2);
        if (paramHistoryAlarmRequest.getMonitoredPerson().equals(str4)) {
          MonitoredAction monitoredAction = MonitoredAction.valueOf(cursor.getString(3));
          String str6 = cursor.getString(4);
          String str5 = cursor.getString(5);
          AlarmPoint alarmPoint1 = new AlarmPoint();
          AlarmPoint alarmPoint2 = new AlarmPoint();
          try {
            JSONObject jSONObject2 = new JSONObject();
            this(str6);
            bl.a(jSONObject2, CoordType.bd09ll, alarmPoint1, String.class);
            JSONObject jSONObject1 = new JSONObject();
            this(str5);
            bl.a(jSONObject1, CoordType.bd09ll, alarmPoint2, String.class);
            paramList.add(new FenceAlarmInfo(l, str3, str4, monitoredAction, alarmPoint1, alarmPoint2));
          } catch (JSONException jSONException) {}
        } 
        continue;
      } 
      if (cursor != null)
        cursor.close(); 
      return;
    } 
  }
  
  protected static void a(Context paramContext, String paramString, List<Long> paramList, List<FenceInfo> paramList1) {
    a(paramContext);
    if (b == null)
      return; 
    StringBuffer stringBuffer = new StringBuffer();
    if (paramList != null && !paramList.isEmpty()) {
      StringBuffer stringBuffer1 = new StringBuffer();
      if (g.a(paramString)) {
        i = paramList.size() + 1;
      } else {
        i = paramList.size();
      } 
      String[] arrayOfString = new String[i];
      for (int i = 0; i < paramList.size(); i++) {
        stringBuffer1.append("?,");
        arrayOfString[i] = String.valueOf(paramList.get(i));
      } 
      stringBuffer1.deleteCharAt(stringBuffer1.length() - 1);
      stringBuffer.append("fence_id in( ").append(stringBuffer1.toString()).append(")");
      if (g.a(paramString)) {
        stringBuffer.append(" and monitored_person like ? ");
        arrayOfString[arrayOfString.length - 1] = paramString;
      } 
    } else if (g.a(paramString)) {
      String[] arrayOfString = new String[1];
      arrayOfString[0] = paramString;
      stringBuffer.append("monitored_person like ? ");
    } else {
      paramContext = null;
    } 
    null = b;
    String str = stringBuffer.toString();
    Cursor cursor = null.query("trace_fence", new String[] { "fence_id", "fence_name", "monitored_person", "coord_type", "denoise", "fence_shape", "create_time", "modify_time", "fence_extern_info" }, str, (String[])paramContext, null, null, null);
    if (cursor == null)
      return; 
    try {
      while (cursor.moveToNext()) {
        long l = cursor.getLong(0);
        String str3 = cursor.getString(1);
        String str2 = cursor.getString(2);
        CoordType coordType = CoordType.valueOf(cursor.getString(3));
        int i = cursor.getInt(4);
        String str4 = cursor.getString(5);
        str = cursor.getString(6);
        String str1 = cursor.getString(7);
        String str5 = cursor.getString(8);
        JSONObject jSONObject = new JSONObject();
        this(str5);
        if (FenceShape.circle.name().equals(str4)) {
          CircleFence circleFence = CircleFence.buildLocalFence(l, str3, str2, null, 0.0D, i, coordType);
          am.a(jSONObject, circleFence);
          FenceInfo fenceInfo = new FenceInfo();
          this(FenceShape.circle, circleFence, null, null, null, str, str1);
          paramList1.add(fenceInfo);
        } 
      } 
    } catch (Exception exception) {
    
    } finally {
      if (cursor != null)
        cursor.close(); 
    } 
  }
  
  protected static void a(Context paramContext, String paramString, String[] paramArrayOfString) {
    a(paramContext);
    SQLiteDatabase sQLiteDatabase = b;
    if (sQLiteDatabase == null)
      return; 
    try {
      Cursor cursor = sQLiteDatabase.query("trace_fence", new String[] { "fence_id", "fence_name", "monitored_person", "coord_type", "denoise", "fence_shape", "monitored_status", "fence_extern_info" }, null, null, null, null, null);
      if (cursor == null)
        return; 
      try {
        while (cursor.moveToNext()) {
          long l = cursor.getLong(0);
          String str1 = cursor.getString(1);
          String str4 = cursor.getString(2);
          CoordType coordType = CoordType.valueOf(cursor.getString(3));
          int i = cursor.getInt(4);
          String str2 = cursor.getString(5);
          MonitoredStatus monitoredStatus = MonitoredStatus.valueOf(cursor.getString(6));
          String str3 = cursor.getString(7);
          if (FenceShape.circle.name().equals(str2)) {
            JSONObject jSONObject = new JSONObject();
            this(str3);
            CircleFence circleFence = CircleFence.buildLocalFence(l, str1, str4, null, 0.0D, i, coordType);
            am.a(jSONObject, circleFence);
            az.a.a(l, (Fence)circleFence);
            az.a.a(l, monitoredStatus);
          } 
        } 
      } catch (Exception exception) {
      
      } finally {
        if (cursor != null)
          cursor.close(); 
      } 
    } catch (Exception exception) {}
  }
  
  protected static void a(Context paramContext, List<Long> paramList, String paramString, List<MonitoredStatusInfo> paramList1) {
    a(paramContext);
    if (b == null)
      return; 
    ArrayList<String> arrayList = new ArrayList();
    StringBuffer stringBuffer = new StringBuffer("monitored_person like ? ");
    arrayList.add(paramString);
    if (paramList != null && !paramList.isEmpty()) {
      StringBuffer stringBuffer1 = new StringBuffer();
      for (byte b = 0; b < paramList.size(); b++) {
        stringBuffer1.append("?,");
        arrayList.add(String.valueOf(paramList.get(b)));
      } 
      stringBuffer1.deleteCharAt(stringBuffer1.length() - 1);
      stringBuffer.append(" and fence_id in( ").append(stringBuffer1.toString()).append(")");
    } 
    String[] arrayOfString = new String[arrayList.size()];
    arrayList.toArray(arrayOfString);
    SQLiteDatabase sQLiteDatabase = b;
    String str = stringBuffer.toString();
    Cursor cursor = sQLiteDatabase.query("trace_fence", new String[] { "fence_id", "monitored_status" }, str, arrayOfString, null, null, null);
    if (cursor == null)
      return; 
    while (cursor.moveToNext()) {
      MonitoredStatusInfo monitoredStatusInfo = new MonitoredStatusInfo();
      monitoredStatusInfo.setFenceId(cursor.getLong(0));
      if (g.a(cursor.getString(1)))
        monitoredStatusInfo.setMonitoredStatus(MonitoredStatus.valueOf(cursor.getString(1))); 
      paramList1.add(monitoredStatusInfo);
    } 
    if (cursor != null)
      cursor.close(); 
  }
  
  protected static void a(CircleFence paramCircleFence, MonitoredAction paramMonitoredAction, String paramString1, String paramString2) {
    if (b == null)
      return; 
    c();
    b.beginTransaction();
    try {
      ContentValues contentValues = new ContentValues();
      this();
      contentValues.put("fence_id", Long.valueOf(paramCircleFence.getFenceId()));
      contentValues.put("fence_name", paramCircleFence.getFenceName());
      contentValues.put("monitored_person", paramCircleFence.getMonitoredPerson());
      contentValues.put("monitored_action", paramMonitoredAction.name());
      contentValues.put("create_time", Long.valueOf(g.b()));
      contentValues.put("cur_point", paramString1);
      contentValues.put("pre_point", paramString2);
      b.insert("trace_fence_alarm", null, contentValues);
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
  }
  
  private static void a(String paramString) {
    boolean bool;
    if (b == null)
      return; 
    Cursor cursor = w.b(b, "select distinct entity_name from trace_location", (String[])null);
    if (cursor == null)
      return; 
    if (cursor.getCount() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    bn.h = bool;
    while (cursor.moveToNext()) {
      if (paramString.equals(cursor.getString(0))) {
        bn.g = true;
        break;
      } 
    } 
    cursor.close();
  }
  
  protected static void a(String paramString, int paramInt) {
    SQLiteDatabase sQLiteDatabase = b;
    if (sQLiteDatabase == null)
      return; 
    sQLiteDatabase.beginTransaction();
    try {
      w.a(b, "delete from trace_location where rowid in(select rowid from trace_location where entity_name like ? limit 0,?);", new String[] { paramString, String.valueOf(paramInt) });
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
  }
  
  private static void a(Queue<az.a> paramQueue) {
    if (b == null)
      return; 
    c();
    b.beginTransaction();
    try {
      Iterator<az.a> iterator = paramQueue.iterator();
      while (iterator.hasNext()) {
        az.a a = iterator.next();
        StringBuffer stringBuffer = new StringBuffer();
        this("insert into ");
        stringBuffer.append("trace_location(").append("loc_time, ").append("entity_name, ").append("location_data) values(?,?,?);");
        long l = a.c;
        String str = a.a;
        byte[] arrayOfByte = a.b;
        b.execSQL(stringBuffer.toString(), new Object[] { Long.valueOf(l), str, arrayOfByte });
        iterator.remove();
      } 
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
  }
  
  protected static void a(boolean paramBoolean) {
    LinkedList<az.a> linkedList = new LinkedList();
    if (!bn.g && bf.a != null && !bf.a.isEmpty()) {
      linkedList.addAll(bf.a);
      bf.a.removeAll(linkedList);
    } 
    if (bn.c != null) {
      linkedList.addAll(bn.c);
      bn.c.removeAll(linkedList);
    } 
    if (!linkedList.isEmpty())
      a(linkedList); 
    linkedList.clear();
    if (paramBoolean)
      a(); 
  }
  
  protected static boolean a(Context paramContext, long paramLong, String paramString) {
    boolean bool;
    a(paramContext);
    null = b;
    if (null == null)
      return false; 
    null.beginTransaction();
    try {
      bool = b.delete("trace_fence", "fence_id = ?  and monitored_person like ? ", new String[] { String.valueOf(paramLong), paramString });
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
    return bool;
  }
  
  protected static boolean a(Context paramContext, long paramLong, String paramString1, String paramString2, CoordType paramCoordType, int paramInt, FenceShape paramFenceShape, String paramString3) {
    a(paramContext);
    null = b;
    if (null == null)
      return false; 
    null.beginTransaction();
    try {
      ContentValues contentValues = new ContentValues();
      this();
      contentValues.put("fence_name", paramString1);
      contentValues.put("monitored_person", paramString2);
      contentValues.put("coord_type", paramCoordType.name());
      contentValues.put("denoise", Integer.valueOf(paramInt));
      contentValues.put("fence_shape", paramFenceShape.name());
      contentValues.put("fence_extern_info", paramString3);
      contentValues.put("modify_time", g.d());
      paramInt = b.update("trace_fence", contentValues, "fence_id = ? ", new String[] { String.valueOf(paramLong) });
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
    return (paramInt > 0);
  }
  
  protected static boolean a(Context paramContext, QueryCacheTrackRequest paramQueryCacheTrackRequest, List<CacheTrackInfo> paramList) {
    ArrayList<az.a> arrayList;
    if (paramQueryCacheTrackRequest == null)
      return false; 
    if (paramQueryCacheTrackRequest.isQueryCacheDistance()) {
      a(paramContext);
      if (b == null)
        return false; 
      long l1 = paramQueryCacheTrackRequest.getStartTime();
      long l2 = paramQueryCacheTrackRequest.getEndTime();
      if (l1 <= 0L || l2 <= 0L || l2 <= l1)
        return false; 
      String str = paramQueryCacheTrackRequest.getEntityName();
      long l3 = paramQueryCacheTrackRequest.getStartTime();
      l1 = paramQueryCacheTrackRequest.getEndTime();
      StringBuffer stringBuffer = new StringBuffer("select entity_name, loc_time, location_data from trace_location");
      boolean bool = g.a(str);
      Context context = null;
      if (bool) {
        stringBuffer.append(" where entity_name like ? ");
        String[] arrayOfString = new String[1];
        arrayOfString[0] = str;
      } else {
        stringBuffer.append(" group by loc_time");
        paramContext = null;
      } 
      stringBuffer.append(" order by loc_time asc ");
      Cursor cursor = b.rawQuery(stringBuffer.toString(), (String[])paramContext);
      if (cursor == null) {
        paramContext = context;
      } else {
        ArrayList<az.a> arrayList1 = new ArrayList();
        while (cursor.moveToNext()) {
          l2 = cursor.getLong(cursor.getColumnIndex("loc_time"));
          if (l2 >= l3 && l2 <= l1)
            arrayList1.add(new az.a(cursor.getString(cursor.getColumnIndex("entity_name")), cursor.getBlob(cursor.getColumnIndex("location_data")), l2)); 
        } 
        arrayList = arrayList1;
        if (cursor != null) {
          cursor.close();
          arrayList = arrayList1;
        } 
      } 
      if (arrayList == null)
        return false; 
      e.a(arrayList, paramQueryCacheTrackRequest.getRadiusThreshold(), paramList);
      return true;
    } 
    return a((Context)arrayList, paramQueryCacheTrackRequest.getEntityName(), paramList);
  }
  
  protected static boolean a(Context paramContext, String paramString) {
    a(paramContext);
    null = b;
    if (null == null)
      return false; 
    null.beginTransaction();
    try {
      if (g.a(paramString)) {
        String[] arrayOfString2 = new String[1];
        arrayOfString2[0] = paramString;
        String str = "monitored_person like ? ";
        String[] arrayOfString1 = arrayOfString2;
      } else {
        paramString = null;
        null = null;
      } 
      b.delete("trace_fence", (String)null, (String[])paramString);
      b.setTransactionSuccessful();
      return true;
    } catch (Exception exception) {
      return false;
    } finally {
      b.endTransaction();
    } 
  }
  
  private static boolean a(Context paramContext, String paramString, List<CacheTrackInfo> paramList) {
    a(paramContext);
    if (b == null)
      return false; 
    StringBuffer stringBuffer = new StringBuffer("select entity_name, count(*), min(loc_time), max(loc_time) from trace_location");
    if (g.a(paramString)) {
      stringBuffer.append(" where entity_name like ? ");
      String[] arrayOfString = new String[1];
      arrayOfString[0] = paramString;
    } else {
      stringBuffer.append(" group by entity_name");
      paramContext = null;
    } 
    Cursor cursor = b.rawQuery(stringBuffer.toString(), (String[])paramContext);
    if (cursor == null)
      return false; 
    while (cursor.moveToNext()) {
      CacheTrackInfo cacheTrackInfo = new CacheTrackInfo();
      if (g.a(cursor.getString(0))) {
        cacheTrackInfo.setEntityName(cursor.getString(0));
      } else if (g.a(paramString)) {
        cacheTrackInfo.setEntityName(paramString);
      } else {
        continue;
      } 
      cacheTrackInfo.setTotal(cursor.getInt(1));
      cacheTrackInfo.setStartTime(cursor.getLong(2));
      cacheTrackInfo.setEndTime(cursor.getLong(3));
      paramList.add(cacheTrackInfo);
    } 
    if (cursor != null)
      cursor.close(); 
    return true;
  }
  
  protected static boolean a(Context paramContext, List<String> paramList, List<CacheTrackInfo> paramList1) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic a : (Landroid/content/Context;)V
    //   4: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   7: astore_0
    //   8: aload_0
    //   9: ifnonnull -> 14
    //   12: iconst_0
    //   13: ireturn
    //   14: aload_0
    //   15: invokevirtual beginTransaction : ()V
    //   18: aload_2
    //   19: ifnull -> 243
    //   22: aload_2
    //   23: invokeinterface isEmpty : ()Z
    //   28: ifne -> 243
    //   31: aload_2
    //   32: invokeinterface iterator : ()Ljava/util/Iterator;
    //   37: astore_0
    //   38: aload_0
    //   39: invokeinterface hasNext : ()Z
    //   44: ifeq -> 363
    //   47: aload_0
    //   48: invokeinterface next : ()Ljava/lang/Object;
    //   53: checkcast com/baidu/trace/api/track/CacheTrackInfo
    //   56: astore_1
    //   57: new java/lang/StringBuffer
    //   60: astore_2
    //   61: aload_2
    //   62: invokespecial <init> : ()V
    //   65: aload_1
    //   66: invokevirtual getEntityName : ()Ljava/lang/String;
    //   69: astore #9
    //   71: aload_1
    //   72: invokevirtual getStartTime : ()J
    //   75: lstore #5
    //   77: aload_1
    //   78: invokevirtual getEndTime : ()J
    //   81: lstore #7
    //   83: new java/util/ArrayList
    //   86: astore_1
    //   87: aload_1
    //   88: invokespecial <init> : ()V
    //   91: aload #9
    //   93: invokestatic a : (Ljava/lang/String;)Z
    //   96: ifeq -> 38
    //   99: aload_2
    //   100: ldc_w 'entity_name like ? '
    //   103: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   106: pop
    //   107: aload_1
    //   108: aload #9
    //   110: invokeinterface add : (Ljava/lang/Object;)Z
    //   115: pop
    //   116: lload #5
    //   118: lconst_0
    //   119: lcmp
    //   120: ifle -> 154
    //   123: aload_2
    //   124: ldc_w ' and loc_time'
    //   127: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   130: ldc_w ' >= ? '
    //   133: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   136: pop
    //   137: aload_1
    //   138: lload #5
    //   140: invokestatic valueOf : (J)Ljava/lang/String;
    //   143: invokeinterface add : (Ljava/lang/Object;)Z
    //   148: pop
    //   149: iconst_2
    //   150: istore_3
    //   151: goto -> 156
    //   154: iconst_1
    //   155: istore_3
    //   156: iload_3
    //   157: istore #4
    //   159: lload #7
    //   161: lconst_0
    //   162: lcmp
    //   163: ifle -> 197
    //   166: iload_3
    //   167: iconst_1
    //   168: iadd
    //   169: istore #4
    //   171: aload_2
    //   172: ldc_w ' and loc_time'
    //   175: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   178: ldc_w ' <= ? '
    //   181: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   184: pop
    //   185: aload_1
    //   186: lload #7
    //   188: invokestatic valueOf : (J)Ljava/lang/String;
    //   191: invokeinterface add : (Ljava/lang/Object;)Z
    //   196: pop
    //   197: aload_2
    //   198: invokevirtual toString : ()Ljava/lang/String;
    //   201: astore #9
    //   203: iload #4
    //   205: anewarray java/lang/String
    //   208: astore_2
    //   209: aload_1
    //   210: aload_2
    //   211: invokeinterface toArray : ([Ljava/lang/Object;)[Ljava/lang/Object;
    //   216: pop
    //   217: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   220: ldc_w 'trace_location'
    //   223: aload #9
    //   225: aload_2
    //   226: invokevirtual delete : (Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    //   229: pop
    //   230: aload_1
    //   231: invokeinterface clear : ()V
    //   236: goto -> 38
    //   239: astore_0
    //   240: goto -> 377
    //   243: aload_1
    //   244: ifnull -> 351
    //   247: aload_1
    //   248: invokeinterface isEmpty : ()Z
    //   253: ifne -> 351
    //   256: new java/lang/StringBuffer
    //   259: astore_0
    //   260: aload_0
    //   261: invokespecial <init> : ()V
    //   264: aload_1
    //   265: invokeinterface size : ()I
    //   270: istore #4
    //   272: iconst_0
    //   273: istore_3
    //   274: iload_3
    //   275: iload #4
    //   277: if_icmpge -> 313
    //   280: iload_3
    //   281: iload #4
    //   283: iconst_1
    //   284: isub
    //   285: if_icmpge -> 299
    //   288: aload_0
    //   289: ldc_w 'entity_name like ? or '
    //   292: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   295: pop
    //   296: goto -> 307
    //   299: aload_0
    //   300: ldc_w 'entity_name like ? '
    //   303: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   306: pop
    //   307: iinc #3, 1
    //   310: goto -> 274
    //   313: aload_0
    //   314: invokevirtual toString : ()Ljava/lang/String;
    //   317: astore_2
    //   318: aload_1
    //   319: invokeinterface size : ()I
    //   324: anewarray java/lang/String
    //   327: astore_0
    //   328: aload_1
    //   329: aload_0
    //   330: invokeinterface toArray : ([Ljava/lang/Object;)[Ljava/lang/Object;
    //   335: pop
    //   336: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   339: ldc_w 'trace_location'
    //   342: aload_2
    //   343: aload_0
    //   344: invokevirtual delete : (Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    //   347: pop
    //   348: goto -> 363
    //   351: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   354: ldc_w 'trace_location'
    //   357: aconst_null
    //   358: aconst_null
    //   359: invokevirtual delete : (Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    //   362: pop
    //   363: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   366: invokevirtual setTransactionSuccessful : ()V
    //   369: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   372: invokevirtual endTransaction : ()V
    //   375: iconst_1
    //   376: ireturn
    //   377: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   380: invokevirtual endTransaction : ()V
    //   383: aload_0
    //   384: athrow
    //   385: astore_0
    //   386: getstatic com/baidu/trace/as.b : Landroid/database/sqlite/SQLiteDatabase;
    //   389: invokevirtual endTransaction : ()V
    //   392: iconst_0
    //   393: ireturn
    // Exception table:
    //   from	to	target	type
    //   22	38	385	java/lang/Exception
    //   22	38	239	finally
    //   38	116	385	java/lang/Exception
    //   38	116	239	finally
    //   123	149	385	java/lang/Exception
    //   123	149	239	finally
    //   171	197	385	java/lang/Exception
    //   171	197	239	finally
    //   197	236	385	java/lang/Exception
    //   197	236	239	finally
    //   247	272	385	java/lang/Exception
    //   247	272	239	finally
    //   288	296	385	java/lang/Exception
    //   288	296	239	finally
    //   299	307	385	java/lang/Exception
    //   299	307	239	finally
    //   313	348	385	java/lang/Exception
    //   313	348	239	finally
    //   351	363	385	java/lang/Exception
    //   351	363	239	finally
    //   363	369	385	java/lang/Exception
    //   363	369	239	finally
  }
  
  private static void b() {
    null = b;
    if (null == null)
      return; 
    null.beginTransaction();
    try {
      w.a(b, "delete from trace_location where rowid in(select rowid from trace_location limit 0,?);", new String[] { "1000" });
    } catch (Exception exception) {
    
    } finally {
      b.endTransaction();
    } 
    b.endTransaction();
  }
  
  private static void c() {
    if (b != null && e >= 50) {
      if (d == null)
        d = new File(b.getPath()); 
      long l = d();
      if (l <= 0L)
        return; 
      if (l / 1048576L > e)
        b(); 
    } 
  }
  
  private static long d() {
    if (b == null)
      return 0L; 
    try {
      if (d == null) {
        File file = new File();
        this(b.getPath());
        d = file;
      } 
      return d.length();
    } catch (Exception exception) {
      return 0L;
    } 
  }
  
  public void run() {
    int i = this.f;
    if (i != 0) {
      if (i == 1)
        a((Context)null, (String)null, (String[])null); 
    } else {
      String str = this.g;
      SQLiteDatabase sQLiteDatabase2 = b;
      if (sQLiteDatabase2 != null) {
        sQLiteDatabase2.beginTransaction();
        try {
          ContentValues contentValues = new ContentValues();
          this();
          contentValues.put("entity_name", str);
          String[] arrayOfString = new String[1];
          arrayOfString[0] = "";
          b.update("trace_location", contentValues, "entity_name like ? ", arrayOfString);
          contentValues = new ContentValues();
          this();
          contentValues.put("monitored_person", str);
          b.update("trace_fence", contentValues, "monitored_person like ? ", arrayOfString);
        } catch (Exception exception) {
        
        } finally {
          b.endTransaction();
        } 
        b.endTransaction();
      } 
      a(this.g);
      SQLiteDatabase sQLiteDatabase1 = b;
      if (sQLiteDatabase1 != null) {
        sQLiteDatabase1.beginTransaction();
        try {
          long l = g.b();
          b.delete("trace_fence_alarm", "create_time < ? ", new String[] { String.valueOf(l - 604800L) });
          b.setTransactionSuccessful();
        } catch (Exception exception) {
        
        } finally {
          b.endTransaction();
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\as.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */