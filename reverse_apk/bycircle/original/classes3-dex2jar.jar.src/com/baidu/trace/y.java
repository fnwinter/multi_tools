package com.baidu.trace;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.FenceShape;
import com.baidu.trace.b.f;
import com.baidu.trace.b.g;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;

final class y implements Runnable {
  private int a;
  
  private int b;
  
  private SQLiteDatabase c;
  
  y(w paramw, int paramInt1, int paramInt2, SQLiteDatabase paramSQLiteDatabase) {}
  
  public final void run() {
    StringBuffer stringBuffer2;
    StringBuffer stringBuffer3;
    String str3 = "select * from ";
    String str2 = "ALTER TABLE ";
    String str6 = "trace_fence_TEMP;";
    String str1 = "trace_location_TEMP;";
    StringBuffer stringBuffer4 = new StringBuffer("CREATE TABLE if not exists trace_location (loc_time INTEGER, entity_name VARCHAR(128), location_data BLOB);");
    StringBuffer stringBuffer1 = new StringBuffer("CREATE TABLE if not exists trace_fence (fence_id INTEGER PRIMARY KEY AUTOINCREMENT, fence_name VARCHAR(128), monitored_person VARCHAR(128), coord_type VARCHAR(16), denoise INTEGER, fence_shape VARCHAR(16), create_time VARCHAR(32), modify_time VARCHAR(32), monitored_status VARCHAR(16), fence_extern_info TEXT);");
    null = new StringBuffer("CREATE TABLE if not exists trace_fence_alarm (fence_id INTEGER, fence_name VARCHAR(128), monitored_person VARCHAR(128), monitored_action VARCHAR(16), create_time INTEGER, cur_point TEXT, pre_point TEXT);");
    String str4 = null;
    String str5 = null;
    StringBuffer stringBuffer5 = null;
    try {
      int i = this.a;
      String str = null;
      label128: while (true) {
        str4 = str;
        str5 = str;
        try {
          String str7;
          if (i < this.b) {
            String str8;
            StringBuffer stringBuffer6;
            String str9;
            StringBuffer stringBuffer8;
            StringBuffer stringBuffer9;
            str4 = str;
            str5 = str;
            if (this.a != 2) {
              str4 = str1;
              StringBuffer stringBuffer = stringBuffer4;
              stringBuffer4 = null;
              null = stringBuffer5;
              str5 = str;
              stringBuffer8 = stringBuffer;
              str8 = str3;
              stringBuffer6 = stringBuffer1;
              stringBuffer1 = stringBuffer4;
              continue;
            } 
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            this.c.execSQL(null.toString());
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            StringBuffer stringBuffer10 = new StringBuffer();
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            this(str2);
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            stringBuffer10.append("trace_location RENAME TO ").append(str8);
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            this.c.execSQL(stringBuffer10.toString());
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            this.c.execSQL(stringBuffer4.toString());
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            stringBuffer10 = new StringBuffer();
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            this((String)stringBuffer6);
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            stringBuffer10.append(str8);
            stringBuffer2 = stringBuffer8;
            stringBuffer3 = stringBuffer8;
            Cursor cursor = this.c.rawQuery(stringBuffer10.toString(), (String[])stringBuffer5);
            if (cursor != null) {
              while (true) {
                String str10;
                StringBuffer stringBuffer12;
                String str12;
                StringBuffer stringBuffer14;
                Cursor cursor1 = cursor;
                Cursor cursor2 = cursor;
                if (cursor.moveToNext()) {
                  cursor1 = cursor;
                  cursor2 = cursor;
                  String str13 = cursor.getString(cursor.getColumnIndex("location_data"));
                  cursor1 = cursor;
                  cursor2 = cursor;
                  if (!TextUtils.isEmpty(str13)) {
                    cursor1 = cursor;
                    cursor2 = cursor;
                    if (str13.length() >= 8) {
                      cursor1 = cursor;
                      cursor2 = cursor;
                      byte[] arrayOfByte = f.a(str13);
                      cursor1 = cursor;
                      cursor2 = cursor;
                      long l = Long.parseLong(str13.substring(str13.length() - 8, str13.length()), 16);
                      cursor1 = cursor;
                      cursor2 = cursor;
                      StringBuffer stringBuffer = new StringBuffer();
                      cursor1 = cursor;
                      cursor2 = cursor;
                      this("insert into ");
                      cursor1 = cursor;
                      cursor2 = cursor;
                      stringBuffer.append("trace_location(").append("loc_time, ").append("entity_name, ").append("location_data) values(?,?,?);");
                      cursor1 = cursor;
                      cursor2 = cursor;
                      String str14 = Trace.e;
                      cursor1 = cursor;
                      cursor2 = cursor;
                      this.c.execSQL(stringBuffer.toString(), new Object[] { Long.valueOf(l), str14, arrayOfByte });
                    } 
                  } 
                  continue;
                } 
                stringBuffer8 = stringBuffer4;
                cursor1 = cursor;
                cursor2 = cursor;
                cursor.close();
                stringBuffer4 = null;
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                stringBuffer9 = new StringBuffer();
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                this("drop table ");
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                stringBuffer9.append(str8);
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                this.c.execSQL(stringBuffer9.toString());
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                stringBuffer9 = new StringBuffer();
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                this(str2);
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                stringBuffer9.append("trace_fence RENAME TO ").append(str6);
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                this.c.execSQL(stringBuffer9.toString());
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                this.c.execSQL(stringBuffer1.toString());
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                stringBuffer9 = new StringBuffer();
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                this((String)stringBuffer6);
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                stringBuffer9.append(str6);
                stringBuffer2 = stringBuffer4;
                stringBuffer3 = stringBuffer4;
                Cursor cursor3 = this.c.rawQuery(stringBuffer9.toString(), null);
                if (cursor3 != null)
                  while (true) {
                    String str13;
                    StringBuffer stringBuffer;
                    String str15;
                    try {
                      if (cursor3.moveToNext()) {
                        long l = cursor3.getLong(0);
                        String str17 = cursor3.getString(1);
                        int j = str17.indexOf("[");
                        int k = str17.indexOf("]");
                        if (j <= 0 || k <= 0)
                          continue; 
                        String[] arrayOfString = str17.substring(j + 1, k).split(";");
                        ContentValues contentValues = new ContentValues();
                        this();
                        contentValues.put("monitored_person", Trace.e);
                        contentValues.put("fence_shape", FenceShape.circle.name());
                        contentValues.put("coord_type", CoordType.bd09ll.name());
                        contentValues.put("create_time", g.d());
                        contentValues.put("modify_time", g.d());
                        CircleFence circleFence = CircleFence.buildLocalFence(l, null, null, null, 0.0D, 0, null);
                        k = arrayOfString.length;
                        for (j = 0; j < k; j++) {
                          String[] arrayOfString1 = arrayOfString[j].split("=");
                          if (arrayOfString1.length == 2) {
                            String str18 = arrayOfString1[0].trim();
                            String str19 = arrayOfString1[1].trim();
                            if ("name".equals(str18)) {
                              contentValues.put("fence_name", str19);
                            } else {
                              String[] arrayOfString2;
                              LatLng latLng;
                              if ("center".equals(str18)) {
                                arrayOfString2 = str19.split(",");
                                if (arrayOfString2.length == 2) {
                                  latLng = new LatLng();
                                  this(Double.parseDouble(arrayOfString2[0]), Double.parseDouble(arrayOfString2[1]));
                                  circleFence.setCenter(latLng);
                                } 
                              } else if ("radius".equals(arrayOfString2)) {
                                circleFence.setRadius(Double.parseDouble((String)latLng));
                              } else if ("precision".equals(arrayOfString2)) {
                                contentValues.put("denoise", (String)latLng);
                              } 
                            } 
                          } 
                        } 
                        StringBuffer stringBuffer15 = new StringBuffer();
                        this();
                        am.a(circleFence, (StringBuffer)null, stringBuffer15);
                        contentValues.put("fence_extern_info", stringBuffer15.toString());
                        if (l > 0L)
                          try {
                            ContentValues contentValues1 = new ContentValues();
                            this();
                            contentValues1.put("seq", Long.valueOf(l - 1L));
                            stringBuffer15 = new StringBuffer();
                            this("name");
                            stringBuffer15.append(" like ? ");
                            this.c.update("sqlite_sequence", contentValues1, stringBuffer15.toString(), new String[] { "trace_fence" });
                          } catch (Exception exception) {} 
                        this.c.insert("trace_fence", null, contentValues);
                        continue;
                      } 
                      String str16 = str8;
                      stringBuffer3 = null;
                      cursor3.close();
                      null = null;
                      stringBuffer = stringBuffer6;
                      str15 = str16;
                      stringBuffer6 = stringBuffer1;
                    } catch (Exception exception) {
                    
                    } finally {
                      null = null;
                    } 
                    stringBuffer9 = null;
                    stringBuffer2 = null;
                    stringBuffer3 = null;
                    stringBuffer10 = new StringBuffer();
                    stringBuffer2 = null;
                    stringBuffer3 = null;
                    this("drop table ");
                    stringBuffer2 = null;
                    stringBuffer3 = null;
                    stringBuffer10.append(str6);
                    stringBuffer2 = null;
                    stringBuffer3 = null;
                    this.c.execSQL(stringBuffer10.toString());
                    String str14 = str15;
                    stringBuffer3 = null;
                    null = stringBuffer9;
                    i++;
                    stringBuffer9 = null;
                    stringBuffer14 = stringBuffer8;
                    stringBuffer8 = stringBuffer;
                    str12 = str14;
                    null = stringBuffer6;
                    str14 = str13;
                    stringBuffer6 = stringBuffer8;
                    stringBuffer12 = null;
                    str10 = str14;
                    stringBuffer8 = stringBuffer3;
                    continue label128;
                  }  
                stringBuffer2 = stringBuffer6;
                stringBuffer6 = stringBuffer12;
                String str11 = str10;
                StringBuffer stringBuffer11 = stringBuffer14;
                str9 = str12;
                StringBuffer stringBuffer13 = stringBuffer2;
                continue;
              } 
              continue;
            } 
            str7 = str9;
            StringBuffer stringBuffer7 = stringBuffer9;
            continue;
          } 
        } catch (Exception exception) {
        
        } finally {
          null = null;
          stringBuffer1 = stringBuffer2;
        } 
      } 
    } catch (Exception exception) {
      return;
    } finally {
      stringBuffer1 = stringBuffer2;
      if (stringBuffer1 != null)
        stringBuffer1.close(); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\y.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */