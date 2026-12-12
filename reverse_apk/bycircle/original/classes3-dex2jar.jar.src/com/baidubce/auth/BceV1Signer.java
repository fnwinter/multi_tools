package com.baidubce.auth;

import com.baidubce.internal.InternalRequest;
import com.baidubce.util.BLog;
import com.baidubce.util.CheckUtils;
import com.baidubce.util.DateUtils;
import com.baidubce.util.HashUtils;
import com.baidubce.util.HttpUtils;
import com.baidubce.util.JoinerUtils;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.SortedMap;
import java.util.TreeMap;
import okhttp3.internal.http.HttpMethod;

public class BceV1Signer implements Signer {
  private static final Set<String> defaultHeadersToSign;
  
  static {
    HashSet<String> hashSet = new HashSet();
    defaultHeadersToSign = hashSet;
    hashSet.add("Host".toLowerCase());
    hashSet.add("Content-Length".toLowerCase());
    hashSet.add("Content-Type".toLowerCase());
    hashSet.add("Content-MD5".toLowerCase());
  }
  
  private String getCanonicalHeaders(SortedMap<String, String> paramSortedMap) {
    if (paramSortedMap.isEmpty())
      return ""; 
    ArrayList<String> arrayList = new ArrayList();
    for (Map.Entry<String, String> entry : paramSortedMap.entrySet()) {
      String str3 = (String)entry.getKey();
      if (str3 == null)
        continue; 
      String str2 = (String)entry.getValue();
      String str1 = str2;
      if (str2 == null)
        str1 = ""; 
      arrayList.add(HttpUtils.normalize(str3.trim().toLowerCase()) + ':' + HttpUtils.normalize(str1.trim()));
    } 
    Collections.sort(arrayList);
    return JoinerUtils.on("\n", arrayList);
  }
  
  private String getCanonicalURIPath(String paramString) {
    return (paramString == null) ? "/" : (paramString.startsWith("/") ? HttpUtils.normalizePath(paramString) : ("/" + HttpUtils.normalizePath(paramString)));
  }
  
  private SortedMap<String, String> getHeadersToSign(Map<String, String> paramMap, Set<String> paramSet) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    Set<String> set = paramSet;
    if (paramSet != null) {
      set = new HashSet<>();
      Iterator<String> iterator = paramSet.iterator();
      while (iterator.hasNext())
        set.add(((String)iterator.next()).trim().toLowerCase()); 
    } 
    for (Map.Entry<String, String> entry : paramMap.entrySet()) {
      String str = (String)entry.getKey();
      if (entry.getValue() != null && !((String)entry.getValue()).isEmpty() && ((set == null && isDefaultHeaderToSign(str)) || (set != null && set.contains(str.toLowerCase()) && !"Authorization".equalsIgnoreCase(str))))
        treeMap.put(str, entry.getValue()); 
    } 
    return (SortedMap)treeMap;
  }
  
  private boolean isDefaultHeaderToSign(String paramString) {
    paramString = paramString.trim().toLowerCase();
    return (paramString.startsWith("x-bce-") || defaultHeadersToSign.contains(paramString));
  }
  
  public void sign(InternalRequest paramInternalRequest, BceCredentials paramBceCredentials) {
    sign(paramInternalRequest, paramBceCredentials, null);
  }
  
  public void sign(InternalRequest paramInternalRequest, BceCredentials paramBceCredentials, SignOptions paramSignOptions) {
    boolean bool;
    CheckUtils.isNotNull(paramInternalRequest, "request should not be null.");
    if (paramBceCredentials == null)
      return; 
    SignOptions signOptions = paramSignOptions;
    if (paramSignOptions == null)
      if (paramInternalRequest.getSignOptions() != null) {
        signOptions = paramInternalRequest.getSignOptions();
      } else {
        signOptions = SignOptions.DEFAULT;
      }  
    String str6 = paramBceCredentials.getAccessKeyId();
    String str5 = paramBceCredentials.getSecretKey();
    paramInternalRequest.addHeader("Host", HttpUtils.generateHostHeader(paramInternalRequest.getUri()));
    String str3 = paramInternalRequest.getHttpMethod().name();
    if (HttpMethod.requiresRequestBody(str3) || HttpMethod.permitsRequestBody(str3)) {
      bool = true;
    } else {
      bool = false;
    } 
    if (paramInternalRequest.getHeaders().get("Content-Length") == null && paramInternalRequest.getContent() == null && bool)
      paramInternalRequest.addHeader("Content-Length", "0"); 
    if (paramBceCredentials instanceof BceSessionCredentials)
      paramInternalRequest.addHeader("x-bce-security-token", ((BceSessionCredentials)paramBceCredentials).getSessionToken()); 
    Date date2 = signOptions.getTimestamp();
    Date date1 = date2;
    if (date2 == null)
      date1 = new Date(); 
    String str2 = JoinerUtils.on("/", new Object[] { "bce-auth-v1", str6, DateUtils.alternateIso8601DateFormat(date1), Integer.valueOf(signOptions.getExpirationInSeconds()) });
    str5 = HashUtils.sha256Hex(str5, str2);
    String str7 = getCanonicalURIPath(paramInternalRequest.getUri().getPath());
    String str8 = HttpUtils.getCanonicalQueryString(paramInternalRequest.getParameters(), true);
    SortedMap<String, String> sortedMap = getHeadersToSign(paramInternalRequest.getHeaders(), signOptions.getHeadersToSign());
    str6 = getCanonicalHeaders(sortedMap);
    if (signOptions.getHeadersToSign() != null) {
      str1 = JoinerUtils.on(";", new Object[] { sortedMap.keySet() }).trim().toLowerCase();
    } else {
      str1 = "";
    } 
    String str4 = JoinerUtils.on("\n", new Object[] { paramInternalRequest.getHttpMethod(), str7, str8, str6 });
    String str1 = JoinerUtils.on("/", new Object[] { str2, str1, HashUtils.sha256Hex(str5, str4) });
    BLog.debug("CanonicalRequest:{}\tAuthorization:{}", str4.replace("\n", "[\\n]"), str1);
    paramInternalRequest.addHeader("Authorization", str1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\auth\BceV1Signer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */