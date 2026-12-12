package com.google.gson.internal.bind;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.internal.JavaVersion;
import com.google.gson.internal.PreJava9DateFormatProvider;
import com.google.gson.internal.bind.util.ISO8601Utils;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.TimeZone;

public final class DefaultDateTypeAdapter<T extends Date> extends TypeAdapter<T> {
  public static final TypeAdapterFactory DEFAULT_STYLE_FACTORY = new TypeAdapterFactory() {
      public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
        DefaultDateTypeAdapter<Date> defaultDateTypeAdapter;
        Class<Date> clazz = param1TypeToken.getRawType();
        param1Gson = null;
        if (clazz == Date.class)
          defaultDateTypeAdapter = new DefaultDateTypeAdapter<>(DefaultDateTypeAdapter.DateType.DATE, 2, 2); 
        return (TypeAdapter)defaultDateTypeAdapter;
      }
      
      public String toString() {
        return "DefaultDateTypeAdapter#DEFAULT_STYLE_FACTORY";
      }
    };
  
  private static final String SIMPLE_NAME = "DefaultDateTypeAdapter";
  
  private final List<DateFormat> dateFormats;
  
  private final DateType<T> dateType;
  
  private DefaultDateTypeAdapter(DateType<T> paramDateType, int paramInt1, int paramInt2) {
    ArrayList<DateFormat> arrayList = new ArrayList();
    this.dateFormats = arrayList;
    this.dateType = Objects.<DateType<T>>requireNonNull(paramDateType);
    arrayList.add(DateFormat.getDateTimeInstance(paramInt1, paramInt2, Locale.US));
    if (!Locale.getDefault().equals(Locale.US))
      arrayList.add(DateFormat.getDateTimeInstance(paramInt1, paramInt2)); 
    if (JavaVersion.isJava9OrLater())
      arrayList.add(PreJava9DateFormatProvider.getUsDateTimeFormat(paramInt1, paramInt2)); 
  }
  
  private DefaultDateTypeAdapter(DateType<T> paramDateType, String paramString) {
    ArrayList<DateFormat> arrayList = new ArrayList();
    this.dateFormats = arrayList;
    this.dateType = Objects.<DateType<T>>requireNonNull(paramDateType);
    arrayList.add(new SimpleDateFormat(paramString, Locale.US));
    if (!Locale.getDefault().equals(Locale.US))
      arrayList.add(new SimpleDateFormat(paramString)); 
  }
  
  private Date deserializeToDate(JsonReader paramJsonReader) throws IOException {
    List<DateFormat> list;
    String str = paramJsonReader.nextString();
    synchronized (this.dateFormats) {
      for (DateFormat dateFormat : this.dateFormats) {
        TimeZone timeZone = dateFormat.getTimeZone();
        try {
          return dateFormat.parse(str);
        } catch (ParseException parseException1) {
        
        } finally {
          dateFormat.setTimeZone(timeZone);
        } 
      } 
      try {
        ParsePosition parsePosition = new ParsePosition();
        this(0);
        return ISO8601Utils.parse(str, parsePosition);
      } catch (ParseException parseException) {
        throw new JsonSyntaxException("Failed parsing '" + str + "' as Date; at path " + paramJsonReader.getPreviousPath(), parseException);
      } 
    } 
  }
  
  public T read(JsonReader paramJsonReader) throws IOException {
    if (paramJsonReader.peek() == JsonToken.NULL) {
      paramJsonReader.nextNull();
      return null;
    } 
    Date date = deserializeToDate(paramJsonReader);
    return this.dateType.deserialize(date);
  }
  
  public String toString() {
    DateFormat dateFormat = this.dateFormats.get(0);
    return (dateFormat instanceof SimpleDateFormat) ? ("DefaultDateTypeAdapter(" + ((SimpleDateFormat)dateFormat).toPattern() + ')') : ("DefaultDateTypeAdapter(" + dateFormat.getClass().getSimpleName() + ')');
  }
  
  public void write(JsonWriter paramJsonWriter, Date paramDate) throws IOException {
    if (paramDate == null) {
      paramJsonWriter.nullValue();
      return;
    } 
    DateFormat dateFormat = this.dateFormats.get(0);
    synchronized (this.dateFormats) {
      String str = dateFormat.format(paramDate);
      paramJsonWriter.value(str);
      return;
    } 
  }
  
  public static abstract class DateType<T extends Date> {
    public static final DateType<Date> DATE = new DateType<Date>(Date.class) {
        protected Date deserialize(Date param2Date) {
          return param2Date;
        }
      };
    
    private final Class<T> dateClass;
    
    protected DateType(Class<T> param1Class) {
      this.dateClass = param1Class;
    }
    
    private TypeAdapterFactory createFactory(DefaultDateTypeAdapter<T> param1DefaultDateTypeAdapter) {
      return TypeAdapters.newFactory(this.dateClass, param1DefaultDateTypeAdapter);
    }
    
    public final TypeAdapterFactory createAdapterFactory(int param1Int1, int param1Int2) {
      return createFactory(new DefaultDateTypeAdapter<>(this, param1Int1, param1Int2));
    }
    
    public final TypeAdapterFactory createAdapterFactory(String param1String) {
      return createFactory(new DefaultDateTypeAdapter<>(this, param1String));
    }
    
    protected abstract T deserialize(Date param1Date);
  }
  
  class null extends DateType<Date> {
    null(DefaultDateTypeAdapter this$0) {
      super((Class<Date>)this$0);
    }
    
    protected Date deserialize(Date param1Date) {
      return param1Date;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\DefaultDateTypeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */