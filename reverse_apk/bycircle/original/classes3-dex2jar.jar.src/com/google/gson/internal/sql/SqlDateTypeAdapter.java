package com.google.gson.internal.sql;

import com.google.gson.Gson;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.sql.Date;
import java.text.DateFormat;
import java.text.SimpleDateFormat;

final class SqlDateTypeAdapter extends TypeAdapter<Date> {
  static final TypeAdapterFactory FACTORY = new TypeAdapterFactory() {
      public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
        SqlDateTypeAdapter sqlDateTypeAdapter;
        Class<Date> clazz = param1TypeToken.getRawType();
        param1Gson = null;
        if (clazz == Date.class)
          sqlDateTypeAdapter = new SqlDateTypeAdapter(); 
        return sqlDateTypeAdapter;
      }
    };
  
  private final DateFormat format = new SimpleDateFormat("MMM d, yyyy");
  
  private SqlDateTypeAdapter() {}
  
  public Date read(JsonReader paramJsonReader) throws IOException {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual peek : ()Lcom/google/gson/stream/JsonToken;
    //   4: getstatic com/google/gson/stream/JsonToken.NULL : Lcom/google/gson/stream/JsonToken;
    //   7: if_acmpne -> 16
    //   10: aload_1
    //   11: invokevirtual nextNull : ()V
    //   14: aconst_null
    //   15: areturn
    //   16: aload_1
    //   17: invokevirtual nextString : ()Ljava/lang/String;
    //   20: astore_3
    //   21: aload_0
    //   22: monitorenter
    //   23: aload_0
    //   24: getfield format : Ljava/text/DateFormat;
    //   27: invokevirtual getTimeZone : ()Ljava/util/TimeZone;
    //   30: astore_2
    //   31: aload_0
    //   32: getfield format : Ljava/text/DateFormat;
    //   35: aload_3
    //   36: invokevirtual parse : (Ljava/lang/String;)Ljava/util/Date;
    //   39: astore #4
    //   41: new java/sql/Date
    //   44: astore #5
    //   46: aload #5
    //   48: aload #4
    //   50: invokevirtual getTime : ()J
    //   53: invokespecial <init> : (J)V
    //   56: aload_0
    //   57: getfield format : Ljava/text/DateFormat;
    //   60: aload_2
    //   61: invokevirtual setTimeZone : (Ljava/util/TimeZone;)V
    //   64: aload_0
    //   65: monitorexit
    //   66: aload #5
    //   68: areturn
    //   69: astore_1
    //   70: goto -> 123
    //   73: astore #5
    //   75: new com/google/gson/JsonSyntaxException
    //   78: astore #4
    //   80: new java/lang/StringBuilder
    //   83: astore #6
    //   85: aload #6
    //   87: ldc 'Failed parsing ''
    //   89: invokespecial <init> : (Ljava/lang/String;)V
    //   92: aload #4
    //   94: aload #6
    //   96: aload_3
    //   97: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   100: ldc '' as SQL Date; at path '
    //   102: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   105: aload_1
    //   106: invokevirtual getPreviousPath : ()Ljava/lang/String;
    //   109: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   112: invokevirtual toString : ()Ljava/lang/String;
    //   115: aload #5
    //   117: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   120: aload #4
    //   122: athrow
    //   123: aload_0
    //   124: getfield format : Ljava/text/DateFormat;
    //   127: aload_2
    //   128: invokevirtual setTimeZone : (Ljava/util/TimeZone;)V
    //   131: aload_1
    //   132: athrow
    //   133: astore_1
    //   134: aload_0
    //   135: monitorexit
    //   136: aload_1
    //   137: athrow
    // Exception table:
    //   from	to	target	type
    //   23	31	133	finally
    //   31	56	73	java/text/ParseException
    //   31	56	69	finally
    //   56	66	133	finally
    //   75	123	69	finally
    //   123	133	133	finally
    //   134	136	133	finally
  }
  
  public void write(JsonWriter paramJsonWriter, Date paramDate) throws IOException {
    // Byte code:
    //   0: aload_2
    //   1: ifnonnull -> 10
    //   4: aload_1
    //   5: invokevirtual nullValue : ()Lcom/google/gson/stream/JsonWriter;
    //   8: pop
    //   9: return
    //   10: aload_0
    //   11: monitorenter
    //   12: aload_0
    //   13: getfield format : Ljava/text/DateFormat;
    //   16: aload_2
    //   17: invokevirtual format : (Ljava/util/Date;)Ljava/lang/String;
    //   20: astore_2
    //   21: aload_0
    //   22: monitorexit
    //   23: aload_1
    //   24: aload_2
    //   25: invokevirtual value : (Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    //   28: pop
    //   29: return
    //   30: astore_1
    //   31: aload_0
    //   32: monitorexit
    //   33: aload_1
    //   34: athrow
    // Exception table:
    //   from	to	target	type
    //   12	23	30	finally
    //   31	33	30	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\sql\SqlDateTypeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */