package com.king.logx.util;

import com.king.logx.LogX;
import java.io.StringReader;
import java.io.StringWriter;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.io.CloseableKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

@Metadata(d1 = {"\000*\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\000\n\002\020\f\n\002\b\002\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\013\bÆ\002\030\0002\0020\001B\007\b\002¢\006\002\020\002J\032\020\022\032\0020\t2\006\020\023\032\0020\t2\b\b\002\020\024\032\0020\004H\007J\032\020\025\032\0020\t2\006\020\026\032\0020\t2\b\b\002\020\024\032\0020\004H\007R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\006XT¢\006\002\n\000R\016\020\007\032\0020\006XT¢\006\002\n\000R\016\020\b\032\0020\tXT¢\006\002\n\000R\016\020\n\032\0020\tXT¢\006\002\n\000R#\020\013\032\n \r*\004\030\0010\f0\f8BX\002¢\006\f\n\004\b\020\020\021\032\004\b\016\020\017¨\006\027"}, d2 = {"Lcom/king/logx/util/FormatUtils;", "", "()V", "DEFAULT_INDENT_SPACES", "", "JSON_ARRAY_PREFIX", "", "JSON_OBJECT_PREFIX", "XSLT_INDENT_AMOUNT", "", "YES", "transformerFactory", "Ljavax/xml/transform/TransformerFactory;", "kotlin.jvm.PlatformType", "getTransformerFactory", "()Ljavax/xml/transform/TransformerFactory;", "transformerFactory$delegate", "Lkotlin/Lazy;", "formatJson", "json", "indentSpaces", "formatXml", "xml", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class FormatUtils {
  private static final int DEFAULT_INDENT_SPACES = 4;
  
  public static final FormatUtils INSTANCE = new FormatUtils();
  
  private static final char JSON_ARRAY_PREFIX = '[';
  
  private static final char JSON_OBJECT_PREFIX = '{';
  
  private static final String XSLT_INDENT_AMOUNT = "{http://xml.apache.org/xslt}indent-amount";
  
  private static final String YES = "yes";
  
  private static final Lazy transformerFactory$delegate = LazyKt.lazy(FormatUtils$transformerFactory$2.INSTANCE);
  
  @JvmStatic
  public static final String formatJson(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "json");
    return formatJson$default(paramString, 0, 2, null);
  }
  
  @JvmStatic
  public static final String formatJson(String paramString, int paramInt) {
    JSONException jSONException;
    Intrinsics.checkNotNullParameter(paramString, "json");
    if (StringsKt.isBlank(paramString))
      return paramString; 
    try {
      JSONException jSONException1;
      String str = StringsKt.trim(paramString).toString();
      char c = StringsKt.first(str);
      if (c == '{') {
        JSONObject jSONObject = new JSONObject();
        this(str);
        str = jSONObject.toString(paramInt);
      } else if (c == '[') {
        JSONArray jSONArray = new JSONArray();
        this(str);
        str = jSONArray.toString(paramInt);
      } else {
        jSONException1 = new JSONException();
        this("Invalid JSON.");
        throw jSONException1;
      } 
      Intrinsics.checkNotNullExpressionValue(jSONException1, "{\n            json.trim(…}\n            }\n        }");
      jSONException = jSONException1;
    } catch (JSONException jSONException1) {
      LogX.Companion.w((Throwable)jSONException1, "JSON formatting failed.", new Object[0]);
    } 
    return (String)jSONException;
  }
  
  @JvmStatic
  public static final String formatXml(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "xml");
    return formatXml$default(paramString, 0, 2, null);
  }
  
  @JvmStatic
  public static final String formatXml(String paramString, int paramInt) {
    Intrinsics.checkNotNullParameter(paramString, "xml");
    if (StringsKt.isBlank(paramString))
      return paramString; 
    try {
      StringWriter stringWriter1 = new StringWriter();
      this();
      StringWriter stringWriter2 = stringWriter1;
      try {
        stringWriter1 = stringWriter2;
        Transformer transformer = INSTANCE.getTransformerFactory().newTransformer();
        transformer.setOutputProperty("omit-xml-declaration", "yes");
        transformer.setOutputProperty("indent", "yes");
        transformer.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", String.valueOf(paramInt));
        StreamSource streamSource1 = new StreamSource();
        StringReader stringReader = new StringReader();
        this(paramString);
        this(stringReader);
        StreamSource streamSource2 = streamSource1;
        StreamResult streamResult = new StreamResult();
        this(stringWriter1);
        transformer.transform(streamSource2, streamResult);
        String str = stringWriter1.toString();
        Intrinsics.checkNotNullExpressionValue(str, "writer.toString()");
        str = StringsKt.trim(str).toString();
        CloseableKt.closeFinally(stringWriter2, null);
      } finally {
        stringWriter1 = null;
      } 
    } catch (TransformerException transformerException) {
      LogX.Companion.w(transformerException, "XML transformation failed.", new Object[0]);
    } 
    return paramString;
  }
  
  private final TransformerFactory getTransformerFactory() {
    return (TransformerFactory)transformerFactory$delegate.getValue();
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\030\002\n\002\b\002\020\000\032\n \002*\004\030\0010\0010\001H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "Ljavax/xml/transform/TransformerFactory;", "kotlin.jvm.PlatformType", "invoke"}, k = 3, mv = {1, 8, 0}, xi = 48)
  static final class FormatUtils$transformerFactory$2 extends Lambda implements Function0<TransformerFactory> {
    public static final FormatUtils$transformerFactory$2 INSTANCE = new FormatUtils$transformerFactory$2();
    
    FormatUtils$transformerFactory$2() {
      super(0);
    }
    
    public final TransformerFactory invoke() {
      return TransformerFactory.newInstance();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\log\\util\FormatUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */