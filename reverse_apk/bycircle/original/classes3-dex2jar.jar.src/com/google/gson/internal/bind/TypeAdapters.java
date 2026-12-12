package com.google.gson.internal.bind;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonIOException;
import com.google.gson.JsonNull;
import com.google.gson.JsonObject;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSyntaxException;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.annotations.SerializedName;
import com.google.gson.internal.LazilyParsedNumber;
import com.google.gson.internal.NumberLimits;
import com.google.gson.internal.TroubleshootingGuide;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Field;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.net.InetAddress;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.security.AccessController;
import java.security.PrivilegedAction;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.Calendar;
import java.util.Currency;
import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.StringTokenizer;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicIntegerArray;

public final class TypeAdapters {
  public static final TypeAdapter<AtomicBoolean> ATOMIC_BOOLEAN;
  
  public static final TypeAdapterFactory ATOMIC_BOOLEAN_FACTORY;
  
  public static final TypeAdapter<AtomicInteger> ATOMIC_INTEGER;
  
  public static final TypeAdapter<AtomicIntegerArray> ATOMIC_INTEGER_ARRAY;
  
  public static final TypeAdapterFactory ATOMIC_INTEGER_ARRAY_FACTORY;
  
  public static final TypeAdapterFactory ATOMIC_INTEGER_FACTORY;
  
  public static final TypeAdapter<BigDecimal> BIG_DECIMAL;
  
  public static final TypeAdapter<BigInteger> BIG_INTEGER;
  
  public static final TypeAdapter<BitSet> BIT_SET;
  
  public static final TypeAdapterFactory BIT_SET_FACTORY;
  
  public static final TypeAdapter<Boolean> BOOLEAN;
  
  public static final TypeAdapter<Boolean> BOOLEAN_AS_STRING;
  
  public static final TypeAdapterFactory BOOLEAN_FACTORY;
  
  public static final TypeAdapter<Number> BYTE;
  
  public static final TypeAdapterFactory BYTE_FACTORY;
  
  public static final TypeAdapter<Calendar> CALENDAR;
  
  public static final TypeAdapterFactory CALENDAR_FACTORY;
  
  public static final TypeAdapter<Character> CHARACTER;
  
  public static final TypeAdapterFactory CHARACTER_FACTORY;
  
  public static final TypeAdapter<Class> CLASS;
  
  public static final TypeAdapterFactory CLASS_FACTORY;
  
  public static final TypeAdapter<Currency> CURRENCY;
  
  public static final TypeAdapterFactory CURRENCY_FACTORY;
  
  public static final TypeAdapter<Number> DOUBLE;
  
  public static final TypeAdapterFactory ENUM_FACTORY;
  
  public static final TypeAdapter<Number> FLOAT;
  
  public static final TypeAdapter<InetAddress> INET_ADDRESS;
  
  public static final TypeAdapterFactory INET_ADDRESS_FACTORY;
  
  public static final TypeAdapter<Number> INTEGER;
  
  public static final TypeAdapterFactory INTEGER_FACTORY;
  
  public static final TypeAdapter<JsonElement> JSON_ELEMENT;
  
  public static final TypeAdapterFactory JSON_ELEMENT_FACTORY;
  
  public static final TypeAdapter<LazilyParsedNumber> LAZILY_PARSED_NUMBER;
  
  public static final TypeAdapter<Locale> LOCALE;
  
  public static final TypeAdapterFactory LOCALE_FACTORY;
  
  public static final TypeAdapter<Number> LONG;
  
  public static final TypeAdapter<Number> SHORT;
  
  public static final TypeAdapterFactory SHORT_FACTORY;
  
  public static final TypeAdapter<String> STRING;
  
  public static final TypeAdapter<StringBuffer> STRING_BUFFER;
  
  public static final TypeAdapterFactory STRING_BUFFER_FACTORY;
  
  public static final TypeAdapter<StringBuilder> STRING_BUILDER;
  
  public static final TypeAdapterFactory STRING_BUILDER_FACTORY;
  
  public static final TypeAdapterFactory STRING_FACTORY;
  
  public static final TypeAdapter<URI> URI;
  
  public static final TypeAdapterFactory URI_FACTORY;
  
  public static final TypeAdapter<URL> URL;
  
  public static final TypeAdapterFactory URL_FACTORY;
  
  public static final TypeAdapter<UUID> UUID;
  
  public static final TypeAdapterFactory UUID_FACTORY;
  
  static {
    TypeAdapter<Class> typeAdapter13 = (new TypeAdapter<Class>() {
        public Class read(JsonReader param1JsonReader) throws IOException {
          throw new UnsupportedOperationException("Attempted to deserialize a java.lang.Class. Forgot to register a type adapter?\nSee " + TroubleshootingGuide.createUrl("java-lang-class-unsupported"));
        }
        
        public void write(JsonWriter param1JsonWriter, Class param1Class) throws IOException {
          throw new UnsupportedOperationException("Attempted to serialize java.lang.Class: " + param1Class.getName() + ". Forgot to register a type adapter?\nSee " + TroubleshootingGuide.createUrl("java-lang-class-unsupported"));
        }
      }).nullSafe();
    CLASS = typeAdapter13;
    CLASS_FACTORY = newFactory(Class.class, typeAdapter13);
    typeAdapter13 = (new TypeAdapter<BitSet>() {
        public BitSet read(JsonReader param1JsonReader) throws IOException {
          BitSet bitSet = new BitSet();
          param1JsonReader.beginArray();
          JsonToken jsonToken = param1JsonReader.peek();
          byte b = 0;
          while (jsonToken != JsonToken.END_ARRAY) {
            int i = TypeAdapters.null.$SwitchMap$com$google$gson$stream$JsonToken[jsonToken.ordinal()];
            boolean bool = true;
            if (i != 1 && i != 2) {
              if (i == 3) {
                bool = param1JsonReader.nextBoolean();
              } else {
                throw new JsonSyntaxException("Invalid bitset value type: " + jsonToken + "; at path " + param1JsonReader.getPath());
              } 
            } else {
              i = param1JsonReader.nextInt();
              if (i == 0) {
                bool = false;
              } else if (i != 1) {
                throw new JsonSyntaxException("Invalid bitset value " + i + ", expected 0 or 1; at path " + param1JsonReader.getPreviousPath());
              } 
            } 
            if (bool)
              bitSet.set(b); 
            b++;
            jsonToken = param1JsonReader.peek();
          } 
          param1JsonReader.endArray();
          return bitSet;
        }
        
        public void write(JsonWriter param1JsonWriter, BitSet param1BitSet) throws IOException {
          param1JsonWriter.beginArray();
          int i = param1BitSet.length();
          for (byte b = 0; b < i; b++)
            param1JsonWriter.value(param1BitSet.get(b)); 
          param1JsonWriter.endArray();
        }
      }).nullSafe();
    BIT_SET = (TypeAdapter)typeAdapter13;
    BIT_SET_FACTORY = newFactory(BitSet.class, typeAdapter13);
    TypeAdapter<Boolean> typeAdapter12 = new TypeAdapter<Boolean>() {
        public Boolean read(JsonReader param1JsonReader) throws IOException {
          JsonToken jsonToken = param1JsonReader.peek();
          if (jsonToken == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return (jsonToken == JsonToken.STRING) ? Boolean.valueOf(Boolean.parseBoolean(param1JsonReader.nextString())) : Boolean.valueOf(param1JsonReader.nextBoolean());
        }
        
        public void write(JsonWriter param1JsonWriter, Boolean param1Boolean) throws IOException {
          param1JsonWriter.value(param1Boolean);
        }
      };
    BOOLEAN = typeAdapter12;
    BOOLEAN_AS_STRING = new TypeAdapter<Boolean>() {
        public Boolean read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return Boolean.valueOf(param1JsonReader.nextString());
        }
        
        public void write(JsonWriter param1JsonWriter, Boolean param1Boolean) throws IOException {
          String str;
          if (param1Boolean == null) {
            str = "null";
          } else {
            str = str.toString();
          } 
          param1JsonWriter.value(str);
        }
      };
    BOOLEAN_FACTORY = newFactory(boolean.class, (Class)Boolean.class, (TypeAdapter)typeAdapter12);
    TypeAdapter<Number> typeAdapter11 = new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          try {
            int i = param1JsonReader.nextInt();
            if (i <= 255 && i >= -128)
              return Byte.valueOf((byte)i); 
            throw new JsonSyntaxException("Lossy conversion from " + i + " to byte; at path " + param1JsonReader.getPreviousPath());
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException(numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
          } else {
            param1JsonWriter.value(param1Number.byteValue());
          } 
        }
      };
    BYTE = typeAdapter11;
    BYTE_FACTORY = newFactory(byte.class, (Class)Byte.class, (TypeAdapter)typeAdapter11);
    typeAdapter11 = new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          try {
            int i = param1JsonReader.nextInt();
            if (i <= 65535 && i >= -32768)
              return Short.valueOf((short)i); 
            throw new JsonSyntaxException("Lossy conversion from " + i + " to short; at path " + param1JsonReader.getPreviousPath());
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException(numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
          } else {
            param1JsonWriter.value(param1Number.shortValue());
          } 
        }
      };
    SHORT = typeAdapter11;
    SHORT_FACTORY = newFactory(short.class, (Class)Short.class, (TypeAdapter)typeAdapter11);
    typeAdapter11 = new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          try {
            int i = param1JsonReader.nextInt();
            return Integer.valueOf(i);
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException(numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
          } else {
            param1JsonWriter.value(param1Number.intValue());
          } 
        }
      };
    INTEGER = typeAdapter11;
    INTEGER_FACTORY = newFactory(int.class, (Class)Integer.class, (TypeAdapter)typeAdapter11);
    typeAdapter11 = (new TypeAdapter<AtomicInteger>() {
        public AtomicInteger read(JsonReader param1JsonReader) throws IOException {
          try {
            return new AtomicInteger(param1JsonReader.nextInt());
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException(numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, AtomicInteger param1AtomicInteger) throws IOException {
          param1JsonWriter.value(param1AtomicInteger.get());
        }
      }).nullSafe();
    ATOMIC_INTEGER = (TypeAdapter)typeAdapter11;
    ATOMIC_INTEGER_FACTORY = newFactory((Class)AtomicInteger.class, typeAdapter11);
    typeAdapter11 = (new TypeAdapter<AtomicBoolean>() {
        public AtomicBoolean read(JsonReader param1JsonReader) throws IOException {
          return new AtomicBoolean(param1JsonReader.nextBoolean());
        }
        
        public void write(JsonWriter param1JsonWriter, AtomicBoolean param1AtomicBoolean) throws IOException {
          param1JsonWriter.value(param1AtomicBoolean.get());
        }
      }).nullSafe();
    ATOMIC_BOOLEAN = (TypeAdapter)typeAdapter11;
    ATOMIC_BOOLEAN_FACTORY = newFactory(AtomicBoolean.class, typeAdapter11);
    typeAdapter11 = (new TypeAdapter<AtomicIntegerArray>() {
        public AtomicIntegerArray read(JsonReader param1JsonReader) throws IOException {
          ArrayList<Integer> arrayList = new ArrayList();
          param1JsonReader.beginArray();
          while (param1JsonReader.hasNext()) {
            try {
              arrayList.add(Integer.valueOf(param1JsonReader.nextInt()));
            } catch (NumberFormatException numberFormatException) {
              throw new JsonSyntaxException(numberFormatException);
            } 
          } 
          numberFormatException.endArray();
          int i = arrayList.size();
          AtomicIntegerArray atomicIntegerArray = new AtomicIntegerArray(i);
          for (byte b = 0; b < i; b++)
            atomicIntegerArray.set(b, ((Integer)arrayList.get(b)).intValue()); 
          return atomicIntegerArray;
        }
        
        public void write(JsonWriter param1JsonWriter, AtomicIntegerArray param1AtomicIntegerArray) throws IOException {
          param1JsonWriter.beginArray();
          int i = param1AtomicIntegerArray.length();
          for (byte b = 0; b < i; b++)
            param1JsonWriter.value(param1AtomicIntegerArray.get(b)); 
          param1JsonWriter.endArray();
        }
      }).nullSafe();
    ATOMIC_INTEGER_ARRAY = (TypeAdapter)typeAdapter11;
    ATOMIC_INTEGER_ARRAY_FACTORY = newFactory(AtomicIntegerArray.class, typeAdapter11);
    LONG = new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          try {
            long l = param1JsonReader.nextLong();
            return Long.valueOf(l);
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException(numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
          } else {
            param1JsonWriter.value(param1Number.longValue());
          } 
        }
      };
    FLOAT = new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return Float.valueOf((float)param1JsonReader.nextDouble());
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
          } else {
            if (!(param1Number instanceof Float))
              param1Number = Float.valueOf(param1Number.floatValue()); 
            param1JsonWriter.value(param1Number);
          } 
        }
      };
    DOUBLE = new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return Double.valueOf(param1JsonReader.nextDouble());
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
          } else {
            param1JsonWriter.value(param1Number.doubleValue());
          } 
        }
      };
    TypeAdapter<Character> typeAdapter10 = new TypeAdapter<Character>() {
        public Character read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          String str = param1JsonReader.nextString();
          if (str.length() == 1)
            return Character.valueOf(str.charAt(0)); 
          throw new JsonSyntaxException("Expecting character, got: " + str + "; at " + param1JsonReader.getPreviousPath());
        }
        
        public void write(JsonWriter param1JsonWriter, Character param1Character) throws IOException {
          String str;
          if (param1Character == null) {
            param1Character = null;
          } else {
            str = String.valueOf(param1Character);
          } 
          param1JsonWriter.value(str);
        }
      };
    CHARACTER = typeAdapter10;
    CHARACTER_FACTORY = newFactory(char.class, (Class)Character.class, (TypeAdapter)typeAdapter10);
    TypeAdapter<String> typeAdapter9 = new TypeAdapter<String>() {
        public String read(JsonReader param1JsonReader) throws IOException {
          JsonToken jsonToken = param1JsonReader.peek();
          if (jsonToken == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return (jsonToken == JsonToken.BOOLEAN) ? Boolean.toString(param1JsonReader.nextBoolean()) : param1JsonReader.nextString();
        }
        
        public void write(JsonWriter param1JsonWriter, String param1String) throws IOException {
          param1JsonWriter.value(param1String);
        }
      };
    STRING = typeAdapter9;
    BIG_DECIMAL = new TypeAdapter<BigDecimal>() {
        public BigDecimal read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          String str = param1JsonReader.nextString();
          try {
            return NumberLimits.parseBigDecimal(str);
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException("Failed parsing '" + str + "' as BigDecimal; at path " + param1JsonReader.getPreviousPath(), numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, BigDecimal param1BigDecimal) throws IOException {
          param1JsonWriter.value(param1BigDecimal);
        }
      };
    BIG_INTEGER = new TypeAdapter<BigInteger>() {
        public BigInteger read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          String str = param1JsonReader.nextString();
          try {
            return NumberLimits.parseBigInteger(str);
          } catch (NumberFormatException numberFormatException) {
            throw new JsonSyntaxException("Failed parsing '" + str + "' as BigInteger; at path " + param1JsonReader.getPreviousPath(), numberFormatException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, BigInteger param1BigInteger) throws IOException {
          param1JsonWriter.value(param1BigInteger);
        }
      };
    LAZILY_PARSED_NUMBER = new TypeAdapter<LazilyParsedNumber>() {
        public LazilyParsedNumber read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return new LazilyParsedNumber(param1JsonReader.nextString());
        }
        
        public void write(JsonWriter param1JsonWriter, LazilyParsedNumber param1LazilyParsedNumber) throws IOException {
          param1JsonWriter.value((Number)param1LazilyParsedNumber);
        }
      };
    STRING_FACTORY = newFactory(String.class, typeAdapter9);
    TypeAdapter<StringBuilder> typeAdapter8 = new TypeAdapter<StringBuilder>() {
        public StringBuilder read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return new StringBuilder(param1JsonReader.nextString());
        }
        
        public void write(JsonWriter param1JsonWriter, StringBuilder param1StringBuilder) throws IOException {
          String str;
          if (param1StringBuilder == null) {
            param1StringBuilder = null;
          } else {
            str = param1StringBuilder.toString();
          } 
          param1JsonWriter.value(str);
        }
      };
    STRING_BUILDER = typeAdapter8;
    STRING_BUILDER_FACTORY = newFactory(StringBuilder.class, typeAdapter8);
    TypeAdapter<StringBuffer> typeAdapter7 = new TypeAdapter<StringBuffer>() {
        public StringBuffer read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return new StringBuffer(param1JsonReader.nextString());
        }
        
        public void write(JsonWriter param1JsonWriter, StringBuffer param1StringBuffer) throws IOException {
          String str;
          if (param1StringBuffer == null) {
            param1StringBuffer = null;
          } else {
            str = param1StringBuffer.toString();
          } 
          param1JsonWriter.value(str);
        }
      };
    STRING_BUFFER = typeAdapter7;
    STRING_BUFFER_FACTORY = newFactory(StringBuffer.class, typeAdapter7);
    TypeAdapter<URL> typeAdapter6 = new TypeAdapter<URL>() {
        public URL read(JsonReader param1JsonReader) throws IOException {
          URL uRL;
          JsonToken jsonToken1 = param1JsonReader.peek();
          JsonToken jsonToken2 = JsonToken.NULL;
          String str2 = null;
          if (jsonToken1 == jsonToken2) {
            param1JsonReader.nextNull();
            return null;
          } 
          String str1 = param1JsonReader.nextString();
          if (str1.equals("null")) {
            str1 = str2;
          } else {
            uRL = new URL(str1);
          } 
          return uRL;
        }
        
        public void write(JsonWriter param1JsonWriter, URL param1URL) throws IOException {
          String str;
          if (param1URL == null) {
            param1URL = null;
          } else {
            str = param1URL.toExternalForm();
          } 
          param1JsonWriter.value(str);
        }
      };
    URL = typeAdapter6;
    URL_FACTORY = newFactory(URL.class, typeAdapter6);
    TypeAdapter<URI> typeAdapter5 = new TypeAdapter<URI>() {
        public URI read(JsonReader param1JsonReader) throws IOException {
          JsonToken jsonToken1 = param1JsonReader.peek();
          JsonToken jsonToken2 = JsonToken.NULL;
          String str = null;
          if (jsonToken1 == jsonToken2) {
            param1JsonReader.nextNull();
            return null;
          } 
          try {
            URI uRI;
            String str1 = param1JsonReader.nextString();
            if (str1.equals("null")) {
              str1 = str;
            } else {
              uRI = new URI(str1);
            } 
            return uRI;
          } catch (URISyntaxException uRISyntaxException) {
            throw new JsonIOException(uRISyntaxException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, URI param1URI) throws IOException {
          String str;
          if (param1URI == null) {
            param1URI = null;
          } else {
            str = param1URI.toASCIIString();
          } 
          param1JsonWriter.value(str);
        }
      };
    URI = typeAdapter5;
    URI_FACTORY = newFactory(URI.class, typeAdapter5);
    TypeAdapter<InetAddress> typeAdapter4 = new TypeAdapter<InetAddress>() {
        public InetAddress read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return InetAddress.getByName(param1JsonReader.nextString());
        }
        
        public void write(JsonWriter param1JsonWriter, InetAddress param1InetAddress) throws IOException {
          String str;
          if (param1InetAddress == null) {
            param1InetAddress = null;
          } else {
            str = param1InetAddress.getHostAddress();
          } 
          param1JsonWriter.value(str);
        }
      };
    INET_ADDRESS = typeAdapter4;
    INET_ADDRESS_FACTORY = newTypeHierarchyFactory(InetAddress.class, typeAdapter4);
    TypeAdapter<UUID> typeAdapter3 = new TypeAdapter<UUID>() {
        public UUID read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          String str = param1JsonReader.nextString();
          try {
            return UUID.fromString(str);
          } catch (IllegalArgumentException illegalArgumentException) {
            throw new JsonSyntaxException("Failed parsing '" + str + "' as UUID; at path " + param1JsonReader.getPreviousPath(), illegalArgumentException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, UUID param1UUID) throws IOException {
          String str;
          if (param1UUID == null) {
            param1UUID = null;
          } else {
            str = param1UUID.toString();
          } 
          param1JsonWriter.value(str);
        }
      };
    UUID = typeAdapter3;
    UUID_FACTORY = newFactory(UUID.class, typeAdapter3);
    typeAdapter3 = (new TypeAdapter<Currency>() {
        public Currency read(JsonReader param1JsonReader) throws IOException {
          String str = param1JsonReader.nextString();
          try {
            return Currency.getInstance(str);
          } catch (IllegalArgumentException illegalArgumentException) {
            throw new JsonSyntaxException("Failed parsing '" + str + "' as Currency; at path " + param1JsonReader.getPreviousPath(), illegalArgumentException);
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, Currency param1Currency) throws IOException {
          param1JsonWriter.value(param1Currency.getCurrencyCode());
        }
      }).nullSafe();
    CURRENCY = (TypeAdapter)typeAdapter3;
    CURRENCY_FACTORY = newFactory(Currency.class, typeAdapter3);
    TypeAdapter<Calendar> typeAdapter2 = new TypeAdapter<Calendar>() {
        private static final String DAY_OF_MONTH = "dayOfMonth";
        
        private static final String HOUR_OF_DAY = "hourOfDay";
        
        private static final String MINUTE = "minute";
        
        private static final String MONTH = "month";
        
        private static final String SECOND = "second";
        
        private static final String YEAR = "year";
        
        public Calendar read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          param1JsonReader.beginObject();
          int i3 = 0;
          int i2 = 0;
          int i = i2;
          int j = i;
          int k = j;
          int m = k;
          int n = j;
          int i1;
          for (i1 = i; param1JsonReader.peek() != JsonToken.END_OBJECT; i1 = j) {
            String str = param1JsonReader.nextName();
            j = param1JsonReader.nextInt();
            str.hashCode();
            int i4 = str.hashCode();
            i = -1;
            switch (i4) {
              case 985252545:
                if (!str.equals("hourOfDay"))
                  break; 
                i = 5;
                break;
              case 104080000:
                if (!str.equals("month"))
                  break; 
                i = 4;
                break;
              case 3704893:
                if (!str.equals("year"))
                  break; 
                i = 3;
                break;
              case -906279820:
                if (!str.equals("second"))
                  break; 
                i = 2;
                break;
              case -1074026988:
                if (!str.equals("minute"))
                  break; 
                i = 1;
                break;
              case -1181204563:
                if (!str.equals("dayOfMonth"))
                  break; 
                i = 0;
                break;
            } 
            switch (i) {
              default:
                continue;
              case 5:
                n = j;
                continue;
              case 4:
                i2 = j;
                continue;
              case 3:
                i3 = j;
                continue;
              case 2:
                m = j;
                continue;
              case 1:
                k = j;
                continue;
              case 0:
                break;
            } 
          } 
          param1JsonReader.endObject();
          return new GregorianCalendar(i3, i2, i1, n, k, m);
        }
        
        public void write(JsonWriter param1JsonWriter, Calendar param1Calendar) throws IOException {
          if (param1Calendar == null) {
            param1JsonWriter.nullValue();
            return;
          } 
          param1JsonWriter.beginObject();
          param1JsonWriter.name("year");
          param1JsonWriter.value(param1Calendar.get(1));
          param1JsonWriter.name("month");
          param1JsonWriter.value(param1Calendar.get(2));
          param1JsonWriter.name("dayOfMonth");
          param1JsonWriter.value(param1Calendar.get(5));
          param1JsonWriter.name("hourOfDay");
          param1JsonWriter.value(param1Calendar.get(11));
          param1JsonWriter.name("minute");
          param1JsonWriter.value(param1Calendar.get(12));
          param1JsonWriter.name("second");
          param1JsonWriter.value(param1Calendar.get(13));
          param1JsonWriter.endObject();
        }
      };
    CALENDAR = typeAdapter2;
    CALENDAR_FACTORY = newFactoryForMultipleTypes(Calendar.class, (Class)GregorianCalendar.class, typeAdapter2);
    TypeAdapter<Locale> typeAdapter1 = new TypeAdapter<Locale>() {
        public Locale read(JsonReader param1JsonReader) throws IOException {
          JsonToken jsonToken2 = param1JsonReader.peek();
          JsonToken jsonToken1 = JsonToken.NULL;
          String str = null;
          if (jsonToken2 == jsonToken1) {
            param1JsonReader.nextNull();
            return null;
          } 
          StringTokenizer stringTokenizer = new StringTokenizer(param1JsonReader.nextString(), "_");
          if (stringTokenizer.hasMoreElements()) {
            String str1 = stringTokenizer.nextToken();
          } else {
            param1JsonReader = null;
          } 
          if (stringTokenizer.hasMoreElements()) {
            String str1 = stringTokenizer.nextToken();
          } else {
            jsonToken1 = null;
          } 
          if (stringTokenizer.hasMoreElements())
            str = stringTokenizer.nextToken(); 
          return (jsonToken1 == null && str == null) ? new Locale((String)param1JsonReader) : ((str == null) ? new Locale((String)param1JsonReader, (String)jsonToken1) : new Locale((String)param1JsonReader, (String)jsonToken1, str));
        }
        
        public void write(JsonWriter param1JsonWriter, Locale param1Locale) throws IOException {
          String str;
          if (param1Locale == null) {
            param1Locale = null;
          } else {
            str = param1Locale.toString();
          } 
          param1JsonWriter.value(str);
        }
      };
    LOCALE = typeAdapter1;
    LOCALE_FACTORY = newFactory(Locale.class, typeAdapter1);
    TypeAdapter<JsonElement> typeAdapter = new TypeAdapter<JsonElement>() {
        private JsonElement readTerminal(JsonReader param1JsonReader, JsonToken param1JsonToken) throws IOException {
          int i = TypeAdapters.null.$SwitchMap$com$google$gson$stream$JsonToken[param1JsonToken.ordinal()];
          if (i != 1) {
            if (i != 2) {
              if (i != 3) {
                if (i == 6) {
                  param1JsonReader.nextNull();
                  return (JsonElement)JsonNull.INSTANCE;
                } 
                throw new IllegalStateException("Unexpected token: " + param1JsonToken);
              } 
              return (JsonElement)new JsonPrimitive(Boolean.valueOf(param1JsonReader.nextBoolean()));
            } 
            return (JsonElement)new JsonPrimitive(param1JsonReader.nextString());
          } 
          return (JsonElement)new JsonPrimitive((Number)new LazilyParsedNumber(param1JsonReader.nextString()));
        }
        
        private JsonElement tryBeginNesting(JsonReader param1JsonReader, JsonToken param1JsonToken) throws IOException {
          int i = TypeAdapters.null.$SwitchMap$com$google$gson$stream$JsonToken[param1JsonToken.ordinal()];
          if (i != 4) {
            if (i != 5)
              return null; 
            param1JsonReader.beginObject();
            return (JsonElement)new JsonObject();
          } 
          param1JsonReader.beginArray();
          return (JsonElement)new JsonArray();
        }
        
        public JsonElement read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader instanceof JsonTreeReader)
            return ((JsonTreeReader)param1JsonReader).nextJsonElement(); 
          JsonToken jsonToken = param1JsonReader.peek();
          JsonElement jsonElement = tryBeginNesting(param1JsonReader, jsonToken);
          if (jsonElement == null)
            return readTerminal(param1JsonReader, jsonToken); 
          ArrayDeque<JsonElement> arrayDeque = new ArrayDeque();
          while (true) {
            while (param1JsonReader.hasNext()) {
              boolean bool;
              String str;
              if (jsonElement instanceof JsonObject) {
                str = param1JsonReader.nextName();
              } else {
                str = null;
              } 
              JsonToken jsonToken1 = param1JsonReader.peek();
              JsonElement jsonElement2 = tryBeginNesting(param1JsonReader, jsonToken1);
              if (jsonElement2 != null) {
                bool = true;
              } else {
                bool = false;
              } 
              JsonElement jsonElement1 = jsonElement2;
              if (jsonElement2 == null)
                jsonElement1 = readTerminal(param1JsonReader, jsonToken1); 
              if (jsonElement instanceof JsonArray) {
                ((JsonArray)jsonElement).add(jsonElement1);
              } else {
                ((JsonObject)jsonElement).add(str, jsonElement1);
              } 
              if (bool) {
                arrayDeque.addLast(jsonElement);
                jsonElement = jsonElement1;
              } 
            } 
            if (jsonElement instanceof JsonArray) {
              param1JsonReader.endArray();
            } else {
              param1JsonReader.endObject();
            } 
            if (arrayDeque.isEmpty())
              return jsonElement; 
            jsonElement = arrayDeque.removeLast();
          } 
        }
        
        public void write(JsonWriter param1JsonWriter, JsonElement param1JsonElement) throws IOException {
          JsonPrimitive jsonPrimitive;
          if (param1JsonElement == null || param1JsonElement.isJsonNull()) {
            param1JsonWriter.nullValue();
            return;
          } 
          if (param1JsonElement.isJsonPrimitive()) {
            jsonPrimitive = param1JsonElement.getAsJsonPrimitive();
            if (jsonPrimitive.isNumber()) {
              param1JsonWriter.value(jsonPrimitive.getAsNumber());
            } else if (jsonPrimitive.isBoolean()) {
              param1JsonWriter.value(jsonPrimitive.getAsBoolean());
            } else {
              param1JsonWriter.value(jsonPrimitive.getAsString());
            } 
          } else {
            Iterator<JsonElement> iterator;
            if (jsonPrimitive.isJsonArray()) {
              param1JsonWriter.beginArray();
              iterator = jsonPrimitive.getAsJsonArray().iterator();
              while (iterator.hasNext())
                write(param1JsonWriter, iterator.next()); 
              param1JsonWriter.endArray();
            } else if (iterator.isJsonObject()) {
              param1JsonWriter.beginObject();
              for (Map.Entry entry : iterator.getAsJsonObject().entrySet()) {
                param1JsonWriter.name((String)entry.getKey());
                write(param1JsonWriter, (JsonElement)entry.getValue());
              } 
              param1JsonWriter.endObject();
            } else {
              throw new IllegalArgumentException("Couldn't write " + entry.getClass());
            } 
          } 
        }
      };
    JSON_ELEMENT = typeAdapter;
    JSON_ELEMENT_FACTORY = newTypeHierarchyFactory(JsonElement.class, typeAdapter);
    ENUM_FACTORY = new TypeAdapterFactory() {
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          Class<?> clazz2 = param1TypeToken.getRawType();
          if (!Enum.class.isAssignableFrom(clazz2) || clazz2 == Enum.class)
            return null; 
          Class<?> clazz1 = clazz2;
          if (!clazz2.isEnum())
            clazz1 = clazz2.getSuperclass(); 
          return new TypeAdapters.EnumTypeAdapter(clazz1);
        }
      };
  }
  
  private TypeAdapters() {
    throw new UnsupportedOperationException();
  }
  
  public static <TT> TypeAdapterFactory newFactory(final TypeToken<TT> type, final TypeAdapter<TT> typeAdapter) {
    return new TypeAdapterFactory() {
        final TypeToken val$type;
        
        final TypeAdapter val$typeAdapter;
        
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          if (param1TypeToken.equals(type)) {
            TypeAdapter typeAdapter = typeAdapter;
          } else {
            param1Gson = null;
          } 
          return (TypeAdapter<T>)param1Gson;
        }
      };
  }
  
  public static <TT> TypeAdapterFactory newFactory(final Class<TT> type, final TypeAdapter<TT> typeAdapter) {
    return new TypeAdapterFactory() {
        final Class val$type;
        
        final TypeAdapter val$typeAdapter;
        
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          if (param1TypeToken.getRawType() == type) {
            TypeAdapter typeAdapter = typeAdapter;
          } else {
            param1Gson = null;
          } 
          return (TypeAdapter<T>)param1Gson;
        }
        
        public String toString() {
          return "Factory[type=" + type.getName() + ",adapter=" + typeAdapter + "]";
        }
      };
  }
  
  public static <TT> TypeAdapterFactory newFactory(final Class<TT> unboxed, final Class<TT> boxed, final TypeAdapter<? super TT> typeAdapter) {
    return new TypeAdapterFactory() {
        final Class val$boxed;
        
        final TypeAdapter val$typeAdapter;
        
        final Class val$unboxed;
        
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          null = param1TypeToken.getRawType();
          return (null == unboxed || null == boxed) ? typeAdapter : null;
        }
        
        public String toString() {
          return "Factory[type=" + boxed.getName() + "+" + unboxed.getName() + ",adapter=" + typeAdapter + "]";
        }
      };
  }
  
  public static <TT> TypeAdapterFactory newFactoryForMultipleTypes(final Class<TT> base, final Class<? extends TT> sub, final TypeAdapter<? super TT> typeAdapter) {
    return new TypeAdapterFactory() {
        final Class val$base;
        
        final Class val$sub;
        
        final TypeAdapter val$typeAdapter;
        
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          null = param1TypeToken.getRawType();
          return (null == base || null == sub) ? typeAdapter : null;
        }
        
        public String toString() {
          return "Factory[type=" + base.getName() + "+" + sub.getName() + ",adapter=" + typeAdapter + "]";
        }
      };
  }
  
  public static <T1> TypeAdapterFactory newTypeHierarchyFactory(final Class<T1> clazz, final TypeAdapter<T1> typeAdapter) {
    return new TypeAdapterFactory() {
        final Class val$clazz;
        
        final TypeAdapter val$typeAdapter;
        
        public <T2> TypeAdapter<T2> create(Gson param1Gson, TypeToken<T2> param1TypeToken) {
          final Class<?> requestedType = param1TypeToken.getRawType();
          return !clazz.isAssignableFrom(clazz) ? null : new TypeAdapter<T1>() {
              final TypeAdapters.null this$0;
              
              final Class val$requestedType;
              
              public T1 read(JsonReader param2JsonReader) throws IOException {
                Object object = typeAdapter.read(param2JsonReader);
                if (object == null || requestedType.isInstance(object))
                  return (T1)object; 
                throw new JsonSyntaxException("Expected a " + requestedType.getName() + " but was " + object.getClass().getName() + "; at path " + param2JsonReader.getPreviousPath());
              }
              
              public void write(JsonWriter param2JsonWriter, T1 param2T1) throws IOException {
                typeAdapter.write(param2JsonWriter, param2T1);
              }
            };
        }
        
        public String toString() {
          return "Factory[typeHierarchy=" + clazz.getName() + ",adapter=" + typeAdapter + "]";
        }
      };
  }
  
  private static final class EnumTypeAdapter<T extends Enum<T>> extends TypeAdapter<T> {
    private final Map<T, String> constantToName = new HashMap<>();
    
    private final Map<String, T> nameToConstant = new HashMap<>();
    
    private final Map<String, T> stringToConstant = new HashMap<>();
    
    public EnumTypeAdapter(Class<T> param1Class) {
      try {
        PrivilegedAction<Field[]> privilegedAction = new PrivilegedAction<Field[]>() {
            final TypeAdapters.EnumTypeAdapter this$0;
            
            final Class val$classOfT;
            
            public Field[] run() {
              Field[] arrayOfField2 = classOfT.getDeclaredFields();
              ArrayList<Field> arrayList = new ArrayList(arrayOfField2.length);
              int i = arrayOfField2.length;
              for (byte b = 0; b < i; b++) {
                Field field = arrayOfField2[b];
                if (field.isEnumConstant())
                  arrayList.add(field); 
              } 
              Field[] arrayOfField1 = arrayList.<Field>toArray(new Field[0]);
              AccessibleObject.setAccessible((AccessibleObject[])arrayOfField1, true);
              return arrayOfField1;
            }
          };
        super(this, param1Class);
        for (Field field : (Field[])AccessController.<Field[]>doPrivileged((PrivilegedAction)privilegedAction)) {
          Enum enum_ = (Enum)field.get(null);
          String str1 = enum_.name();
          String str2 = enum_.toString();
          SerializedName serializedName = field.<SerializedName>getAnnotation(SerializedName.class);
          if (serializedName != null) {
            String str = serializedName.value();
            String[] arrayOfString = serializedName.alternate();
            int i = arrayOfString.length;
            byte b = 0;
            while (true) {
              str1 = str;
              if (b < i) {
                str1 = arrayOfString[b];
                this.nameToConstant.put(str1, (T)enum_);
                b++;
                continue;
              } 
              break;
            } 
          } 
          this.nameToConstant.put(str1, (T)enum_);
          this.stringToConstant.put(str2, (T)enum_);
          this.constantToName.put((T)enum_, str1);
        } 
        return;
      } catch (IllegalAccessException illegalAccessException) {
        throw new AssertionError(illegalAccessException);
      } 
    }
    
    public T read(JsonReader param1JsonReader) throws IOException {
      if (param1JsonReader.peek() == JsonToken.NULL) {
        param1JsonReader.nextNull();
        return null;
      } 
      String str = param1JsonReader.nextString();
      Enum enum_2 = (Enum)this.nameToConstant.get(str);
      Enum enum_1 = enum_2;
      if (enum_2 == null)
        enum_1 = (Enum)this.stringToConstant.get(str); 
      return (T)enum_1;
    }
    
    public void write(JsonWriter param1JsonWriter, T param1T) throws IOException {
      String str;
      if (param1T == null) {
        param1T = null;
      } else {
        str = this.constantToName.get(param1T);
      } 
      param1JsonWriter.value(str);
    }
  }
  
  class null implements PrivilegedAction<Field[]> {
    final TypeAdapters.EnumTypeAdapter this$0;
    
    final Class val$classOfT;
    
    public Field[] run() {
      Field[] arrayOfField2 = classOfT.getDeclaredFields();
      ArrayList<Field> arrayList = new ArrayList(arrayOfField2.length);
      int i = arrayOfField2.length;
      for (byte b = 0; b < i; b++) {
        Field field = arrayOfField2[b];
        if (field.isEnumConstant())
          arrayList.add(field); 
      } 
      Field[] arrayOfField1 = arrayList.<Field>toArray(new Field[0]);
      AccessibleObject.setAccessible((AccessibleObject[])arrayOfField1, true);
      return arrayOfField1;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\TypeAdapters.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */