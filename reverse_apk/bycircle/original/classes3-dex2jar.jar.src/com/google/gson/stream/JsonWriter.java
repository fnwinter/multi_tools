package com.google.gson.stream;

import com.google.gson.FormattingStyle;
import com.google.gson.Strictness;
import java.io.Closeable;
import java.io.Flushable;
import java.io.IOException;
import java.io.Writer;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.regex.Pattern;

public class JsonWriter implements Closeable, Flushable {
  private static final String[] HTML_SAFE_REPLACEMENT_CHARS;
  
  private static final String[] REPLACEMENT_CHARS;
  
  private static final Pattern VALID_JSON_NUMBER_PATTERN = Pattern.compile("-?(?:0|[1-9][0-9]*)(?:\\.[0-9]+)?(?:[eE][-+]?[0-9]+)?");
  
  private String deferredName;
  
  private String formattedColon;
  
  private String formattedComma;
  
  private FormattingStyle formattingStyle;
  
  private boolean htmlSafe;
  
  private final Writer out;
  
  private boolean serializeNulls;
  
  private int[] stack = new int[32];
  
  private int stackSize = 0;
  
  private Strictness strictness;
  
  private boolean usesEmptyNewlineAndIndent;
  
  static {
    REPLACEMENT_CHARS = new String[128];
    for (byte b = 0; b <= 31; b++) {
      REPLACEMENT_CHARS[b] = String.format("\\u%04x", new Object[] { Integer.valueOf(b) });
    } 
    String[] arrayOfString = REPLACEMENT_CHARS;
    arrayOfString[34] = "\\\"";
    arrayOfString[92] = "\\\\";
    arrayOfString[9] = "\\t";
    arrayOfString[8] = "\\b";
    arrayOfString[10] = "\\n";
    arrayOfString[13] = "\\r";
    arrayOfString[12] = "\\f";
    arrayOfString = (String[])arrayOfString.clone();
    HTML_SAFE_REPLACEMENT_CHARS = arrayOfString;
    arrayOfString[60] = "\\u003c";
    arrayOfString[62] = "\\u003e";
    arrayOfString[38] = "\\u0026";
    arrayOfString[61] = "\\u003d";
    arrayOfString[39] = "\\u0027";
  }
  
  public JsonWriter(Writer paramWriter) {
    push(6);
    this.strictness = Strictness.LEGACY_STRICT;
    this.serializeNulls = true;
    this.out = Objects.<Writer>requireNonNull(paramWriter, "out == null");
    setFormattingStyle(FormattingStyle.COMPACT);
  }
  
  private void beforeName() throws IOException {
    int i = peek();
    if (i == 5) {
      this.out.write(this.formattedComma);
    } else if (i != 3) {
      throw new IllegalStateException("Nesting problem.");
    } 
    newline();
    replaceTop(4);
  }
  
  private void beforeValue() throws IOException {
    int i = peek();
    if (i != 1) {
      if (i != 2) {
        if (i != 4) {
          if (i != 6)
            if (i == 7) {
              if (this.strictness != Strictness.LENIENT)
                throw new IllegalStateException("JSON must have only one top-level value."); 
            } else {
              throw new IllegalStateException("Nesting problem.");
            }  
          replaceTop(7);
        } else {
          this.out.append(this.formattedColon);
          replaceTop(5);
        } 
      } else {
        this.out.append(this.formattedComma);
        newline();
      } 
    } else {
      replaceTop(2);
      newline();
    } 
  }
  
  private JsonWriter closeScope(int paramInt1, int paramInt2, char paramChar) throws IOException {
    int i = peek();
    if (i == paramInt2 || i == paramInt1) {
      if (this.deferredName == null) {
        this.stackSize--;
        if (i == paramInt2)
          newline(); 
        this.out.write(paramChar);
        return this;
      } 
      throw new IllegalStateException("Dangling name: " + this.deferredName);
    } 
    throw new IllegalStateException("Nesting problem.");
  }
  
  private static boolean isTrustedNumberType(Class<? extends Number> paramClass) {
    return (paramClass == Integer.class || paramClass == Long.class || paramClass == Double.class || paramClass == Float.class || paramClass == Byte.class || paramClass == Short.class || paramClass == BigDecimal.class || paramClass == BigInteger.class || paramClass == AtomicInteger.class || paramClass == AtomicLong.class);
  }
  
  private void newline() throws IOException {
    if (this.usesEmptyNewlineAndIndent)
      return; 
    this.out.write(this.formattingStyle.getNewline());
    int i = this.stackSize;
    for (byte b = 1; b < i; b++)
      this.out.write(this.formattingStyle.getIndent()); 
  }
  
  private JsonWriter openScope(int paramInt, char paramChar) throws IOException {
    beforeValue();
    push(paramInt);
    this.out.write(paramChar);
    return this;
  }
  
  private int peek() {
    int i = this.stackSize;
    if (i != 0)
      return this.stack[i - 1]; 
    throw new IllegalStateException("JsonWriter is closed.");
  }
  
  private void push(int paramInt) {
    int i = this.stackSize;
    int[] arrayOfInt = this.stack;
    if (i == arrayOfInt.length)
      this.stack = Arrays.copyOf(arrayOfInt, i * 2); 
    arrayOfInt = this.stack;
    i = this.stackSize;
    this.stackSize = i + 1;
    arrayOfInt[i] = paramInt;
  }
  
  private void replaceTop(int paramInt) {
    this.stack[this.stackSize - 1] = paramInt;
  }
  
  private void string(String paramString) throws IOException {
    Object object;
    String[] arrayOfString;
    if (this.htmlSafe) {
      arrayOfString = HTML_SAFE_REPLACEMENT_CHARS;
    } else {
      arrayOfString = REPLACEMENT_CHARS;
    } 
    this.out.write(34);
    int i = paramString.length();
    byte b = 0;
    boolean bool = false;
    while (b < i) {
      String str;
      char c = paramString.charAt(b);
      if (c < '') {
        String str1 = arrayOfString[c];
        str = str1;
        if (str1 == null) {
          Object object1 = object;
          continue;
        } 
      } else if (c == ' ') {
        str = "\\u2028";
      } else {
        Object object1 = object;
        if (c == ' ') {
          str = "\\u2029";
        } else {
          continue;
        } 
      } 
      if (object < b)
        this.out.write(paramString, object, b - object); 
      this.out.write(str);
      int j = b + 1;
      continue;
      b++;
      object = SYNTHETIC_LOCAL_VARIABLE_3;
    } 
    if (object < i)
      this.out.write(paramString, object, i - object); 
    this.out.write(34);
  }
  
  private void writeDeferredName() throws IOException {
    if (this.deferredName != null) {
      beforeName();
      string(this.deferredName);
      this.deferredName = null;
    } 
  }
  
  public JsonWriter beginArray() throws IOException {
    writeDeferredName();
    return openScope(1, '[');
  }
  
  public JsonWriter beginObject() throws IOException {
    writeDeferredName();
    return openScope(3, '{');
  }
  
  public void close() throws IOException {
    this.out.close();
    int i = this.stackSize;
    if (i <= 1 && (i != 1 || this.stack[i - 1] == 7)) {
      this.stackSize = 0;
      return;
    } 
    throw new IOException("Incomplete document");
  }
  
  public JsonWriter endArray() throws IOException {
    return closeScope(1, 2, ']');
  }
  
  public JsonWriter endObject() throws IOException {
    return closeScope(3, 5, '}');
  }
  
  public void flush() throws IOException {
    if (this.stackSize != 0) {
      this.out.flush();
      return;
    } 
    throw new IllegalStateException("JsonWriter is closed.");
  }
  
  public final FormattingStyle getFormattingStyle() {
    return this.formattingStyle;
  }
  
  public final boolean getSerializeNulls() {
    return this.serializeNulls;
  }
  
  public final Strictness getStrictness() {
    return this.strictness;
  }
  
  public final boolean isHtmlSafe() {
    return this.htmlSafe;
  }
  
  public boolean isLenient() {
    boolean bool;
    if (this.strictness == Strictness.LENIENT) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public JsonWriter jsonValue(String paramString) throws IOException {
    if (paramString == null)
      return nullValue(); 
    writeDeferredName();
    beforeValue();
    this.out.append(paramString);
    return this;
  }
  
  public JsonWriter name(String paramString) throws IOException {
    Objects.requireNonNull(paramString, "name == null");
    if (this.deferredName == null) {
      int i = peek();
      if (i == 3 || i == 5) {
        this.deferredName = paramString;
        return this;
      } 
      throw new IllegalStateException("Please begin an object before writing a name.");
    } 
    throw new IllegalStateException("Already wrote a name, expecting a value.");
  }
  
  public JsonWriter nullValue() throws IOException {
    if (this.deferredName != null)
      if (this.serializeNulls) {
        writeDeferredName();
      } else {
        this.deferredName = null;
        return this;
      }  
    beforeValue();
    this.out.write("null");
    return this;
  }
  
  public final void setFormattingStyle(FormattingStyle paramFormattingStyle) {
    boolean bool;
    paramFormattingStyle = Objects.<FormattingStyle>requireNonNull(paramFormattingStyle);
    this.formattingStyle = paramFormattingStyle;
    this.formattedComma = ",";
    if (paramFormattingStyle.usesSpaceAfterSeparators()) {
      this.formattedColon = ": ";
      if (this.formattingStyle.getNewline().isEmpty())
        this.formattedComma = ", "; 
    } else {
      this.formattedColon = ":";
    } 
    if (this.formattingStyle.getNewline().isEmpty() && this.formattingStyle.getIndent().isEmpty()) {
      bool = true;
    } else {
      bool = false;
    } 
    this.usesEmptyNewlineAndIndent = bool;
  }
  
  public final void setHtmlSafe(boolean paramBoolean) {
    this.htmlSafe = paramBoolean;
  }
  
  public final void setIndent(String paramString) {
    if (paramString.isEmpty()) {
      setFormattingStyle(FormattingStyle.COMPACT);
    } else {
      setFormattingStyle(FormattingStyle.PRETTY.withIndent(paramString));
    } 
  }
  
  @Deprecated
  public final void setLenient(boolean paramBoolean) {
    Strictness strictness;
    if (paramBoolean) {
      strictness = Strictness.LENIENT;
    } else {
      strictness = Strictness.LEGACY_STRICT;
    } 
    setStrictness(strictness);
  }
  
  public final void setSerializeNulls(boolean paramBoolean) {
    this.serializeNulls = paramBoolean;
  }
  
  public final void setStrictness(Strictness paramStrictness) {
    this.strictness = Objects.<Strictness>requireNonNull(paramStrictness);
  }
  
  public JsonWriter value(double paramDouble) throws IOException {
    writeDeferredName();
    if (this.strictness == Strictness.LENIENT || (!Double.isNaN(paramDouble) && !Double.isInfinite(paramDouble))) {
      beforeValue();
      this.out.append(Double.toString(paramDouble));
      return this;
    } 
    throw new IllegalArgumentException("Numeric values must be finite, but was " + paramDouble);
  }
  
  public JsonWriter value(float paramFloat) throws IOException {
    writeDeferredName();
    if (this.strictness == Strictness.LENIENT || (!Float.isNaN(paramFloat) && !Float.isInfinite(paramFloat))) {
      beforeValue();
      this.out.append(Float.toString(paramFloat));
      return this;
    } 
    throw new IllegalArgumentException("Numeric values must be finite, but was " + paramFloat);
  }
  
  public JsonWriter value(long paramLong) throws IOException {
    writeDeferredName();
    beforeValue();
    this.out.write(Long.toString(paramLong));
    return this;
  }
  
  public JsonWriter value(Boolean paramBoolean) throws IOException {
    String str;
    if (paramBoolean == null)
      return nullValue(); 
    writeDeferredName();
    beforeValue();
    Writer writer = this.out;
    if (paramBoolean.booleanValue()) {
      str = "true";
    } else {
      str = "false";
    } 
    writer.write(str);
    return this;
  }
  
  public JsonWriter value(Number paramNumber) throws IOException {
    if (paramNumber == null)
      return nullValue(); 
    writeDeferredName();
    String str = paramNumber.toString();
    if (str.equals("-Infinity") || str.equals("Infinity") || str.equals("NaN")) {
      if (this.strictness != Strictness.LENIENT)
        throw new IllegalArgumentException("Numeric values must be finite, but was " + str); 
      beforeValue();
      this.out.append(str);
      return this;
    } 
    Class<?> clazz = paramNumber.getClass();
    if (!isTrustedNumberType((Class)clazz) && !VALID_JSON_NUMBER_PATTERN.matcher(str).matches())
      throw new IllegalArgumentException("String created by " + clazz + " is not a valid JSON number: " + str); 
    beforeValue();
    this.out.append(str);
    return this;
  }
  
  public JsonWriter value(String paramString) throws IOException {
    if (paramString == null)
      return nullValue(); 
    writeDeferredName();
    beforeValue();
    string(paramString);
    return this;
  }
  
  public JsonWriter value(boolean paramBoolean) throws IOException {
    String str;
    writeDeferredName();
    beforeValue();
    Writer writer = this.out;
    if (paramBoolean) {
      str = "true";
    } else {
      str = "false";
    } 
    writer.write(str);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\stream\JsonWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */