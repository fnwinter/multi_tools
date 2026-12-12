package com.google.gson.internal.sql;

import com.google.gson.Gson;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.Date;

class SqlTimestampTypeAdapter extends TypeAdapter<Timestamp> {
  static final TypeAdapterFactory FACTORY = new TypeAdapterFactory() {
      public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
        return (param1TypeToken.getRawType() == Timestamp.class) ? new SqlTimestampTypeAdapter(param1Gson.getAdapter(Date.class)) : null;
      }
    };
  
  private final TypeAdapter<Date> dateTypeAdapter;
  
  private SqlTimestampTypeAdapter(TypeAdapter<Date> paramTypeAdapter) {
    this.dateTypeAdapter = paramTypeAdapter;
  }
  
  public Timestamp read(JsonReader paramJsonReader) throws IOException {
    Date date = (Date)this.dateTypeAdapter.read(paramJsonReader);
    if (date != null) {
      date = new Timestamp(date.getTime());
    } else {
      date = null;
    } 
    return (Timestamp)date;
  }
  
  public void write(JsonWriter paramJsonWriter, Timestamp paramTimestamp) throws IOException {
    this.dateTypeAdapter.write(paramJsonWriter, paramTimestamp);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\sql\SqlTimestampTypeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */