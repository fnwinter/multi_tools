package com.baidubce.util;

import com.baidubce.Protocol;
import java.io.UnsupportedEncodingException;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.Collections;
import java.util.Map;
import okhttp3.Headers;
import okhttp3.Request;
import okhttp3.Response;

public class HttpUtils {
  private static boolean HTTP_VERBOSE;
  
  private static String[] PERCENT_ENCODED_STRINGS;
  
  private static BitSet URI_UNRESERVED_CHARACTERS = new BitSet();
  
  static {
    PERCENT_ENCODED_STRINGS = new String[256];
    HTTP_VERBOSE = Boolean.parseBoolean(System.getProperty("bce.sdk.http", "false"));
    byte b;
    for (b = 97; b <= 122; b++)
      URI_UNRESERVED_CHARACTERS.set(b); 
    for (b = 65; b <= 90; b++)
      URI_UNRESERVED_CHARACTERS.set(b); 
    for (b = 48; b <= 57; b++)
      URI_UNRESERVED_CHARACTERS.set(b); 
    URI_UNRESERVED_CHARACTERS.set(45);
    URI_UNRESERVED_CHARACTERS.set(46);
    URI_UNRESERVED_CHARACTERS.set(95);
    URI_UNRESERVED_CHARACTERS.set(126);
    b = 0;
    while (true) {
      String[] arrayOfString = PERCENT_ENCODED_STRINGS;
      if (b < arrayOfString.length) {
        arrayOfString[b] = String.format("%%%02X", new Object[] { Integer.valueOf(b) });
        b++;
        continue;
      } 
      break;
    } 
  }
  
  public static URI appendUri(URI paramURI, String... paramVarArgs) {
    StringBuilder stringBuilder = new StringBuilder(paramURI.toASCIIString());
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      String str = paramVarArgs[b];
      if (str != null && str.length() > 0) {
        str = normalizePath(str);
        if (str.startsWith("/")) {
          if (stringBuilder.charAt(stringBuilder.length() - 1) == '/')
            stringBuilder.setLength(stringBuilder.length() - 1); 
        } else if (stringBuilder.charAt(stringBuilder.length() - 1) != '/') {
          stringBuilder.append('/');
        } 
        stringBuilder.append(str);
      } 
    } 
    try {
      return new URI(stringBuilder.toString());
    } catch (URISyntaxException uRISyntaxException) {
      throw new RuntimeException("Unexpected error", uRISyntaxException);
    } 
  }
  
  public static String generateHostHeader(URI paramURI) {
    String str2 = paramURI.getHost();
    String str1 = str2;
    if (isUsingNonDefaultPort(paramURI))
      str1 = str2 + ":" + paramURI.getPort(); 
    return str1;
  }
  
  public static String getCanonicalQueryString(Map<String, String> paramMap, boolean paramBoolean) {
    if (paramMap.isEmpty())
      return ""; 
    ArrayList<String> arrayList = new ArrayList();
    for (Map.Entry<String, String> entry : paramMap.entrySet()) {
      if (paramBoolean && "Authorization".equalsIgnoreCase((String)entry.getKey()))
        continue; 
      String str1 = (String)entry.getKey();
      CheckUtils.isNotNull(str1, "parameter key should not be null");
      String str2 = (String)entry.getValue();
      if (str2 == null) {
        if (paramBoolean) {
          arrayList.add(normalize(str1) + '=');
          continue;
        } 
        arrayList.add(normalize(str1));
        continue;
      } 
      arrayList.add(normalize(str1) + '=' + normalize(str2));
    } 
    Collections.sort(arrayList);
    return JoinerUtils.on("&", arrayList);
  }
  
  public static boolean isUsingNonDefaultPort(URI paramURI) {
    String str = paramURI.getScheme().toLowerCase();
    int i = paramURI.getPort();
    boolean bool2 = false;
    boolean bool1 = false;
    if (i <= 0)
      return false; 
    if (str.equals(Protocol.HTTP.toString())) {
      if (i != Protocol.HTTP.getDefaultPort())
        bool1 = true; 
      return bool1;
    } 
    bool1 = bool2;
    if (str.equals(Protocol.HTTPS.toString())) {
      bool1 = bool2;
      if (i != Protocol.HTTPS.getDefaultPort())
        bool1 = true; 
    } 
    return bool1;
  }
  
  public static String normalize(String paramString) {
    if (StringUtils.isEmpty(paramString))
      return ""; 
    try {
      StringBuilder stringBuilder = new StringBuilder();
      this();
      for (byte b : paramString.getBytes("UTF-8")) {
        BitSet bitSet = URI_UNRESERVED_CHARACTERS;
        int i = b & 0xFF;
        if (bitSet.get(i)) {
          stringBuilder.append((char)b);
        } else {
          stringBuilder.append(PERCENT_ENCODED_STRINGS[i]);
        } 
      } 
      return stringBuilder.toString();
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new RuntimeException(unsupportedEncodingException);
    } 
  }
  
  public static String normalizePath(String paramString) {
    return normalize(paramString).replace("%2F", "/");
  }
  
  public static void printRequest(Request paramRequest) {
    if (!HTTP_VERBOSE)
      return; 
    BLog.info("\n-------------> ");
    BLog.info(paramRequest.method() + " " + paramRequest.url() + "");
    Headers headers = paramRequest.headers();
    for (byte b = 0; b < headers.size(); b++)
      BLog.info(headers.name(b) + ":" + headers.value(b)); 
  }
  
  public static void printResponse(Response paramResponse) {
    if (!HTTP_VERBOSE)
      return; 
    BLog.info("\n<------------- ");
    BLog.info(paramResponse.code() + " - " + paramResponse.message());
    Headers headers = paramResponse.headers();
    for (byte b = 0; b < headers.size(); b++)
      BLog.info(headers.name(b) + ":" + headers.value(b)); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\HttpUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */