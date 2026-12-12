package com.baidubce.http;

import com.baidubce.BceClientConfiguration;
import com.baidubce.BceClientException;
import com.baidubce.auth.Signer;
import com.baidubce.callback.BceProgressCallback;
import com.baidubce.http.handler.HttpResponseHandler;
import com.baidubce.internal.InternalRequest;
import com.baidubce.util.CheckUtils;
import com.baidubce.util.HttpUtils;
import java.io.IOException;
import java.io.InputStream;
import java.util.Map;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okio.BufferedSink;
import okio.Okio;
import okio.Source;

public class BceHttpClient {
  private static final HttpClientFactory httpClientFactory = new HttpClientFactory();
  
  private final BceClientConfiguration config;
  
  private final OkHttpClient httpClient;
  
  private final Signer signer;
  
  public BceHttpClient(BceClientConfiguration paramBceClientConfiguration, Signer paramSigner) {
    this(paramBceClientConfiguration, httpClientFactory.createHttpClient(paramBceClientConfiguration), paramSigner);
  }
  
  public BceHttpClient(BceClientConfiguration paramBceClientConfiguration, OkHttpClient paramOkHttpClient, Signer paramSigner) {
    CheckUtils.isNotNull(paramBceClientConfiguration, "config should not be null.");
    CheckUtils.isNotNull(paramSigner, "signer should not be null.");
    this.config = paramBceClientConfiguration;
    this.httpClient = paramOkHttpClient;
    this.signer = paramSigner;
  }
  
  protected Request createHttpRequest(InternalRequest paramInternalRequest, BceProgressCallback paramBceProgressCallback) {
    String str2 = paramInternalRequest.getUri().toASCIIString();
    String str3 = HttpUtils.getCanonicalQueryString(paramInternalRequest.getParameters(), false);
    String str1 = str2;
    if (str3.length() > 0)
      str1 = str2 + "?" + str3; 
    Request.Builder builder = (new Request.Builder()).url(str1);
    if (paramInternalRequest.getHttpMethod() == HttpMethodName.GET) {
      builder.get();
    } else if (paramInternalRequest.getHttpMethod() == HttpMethodName.PUT) {
      if (paramInternalRequest.getContent() != null) {
        builder.put(new BceServiceRequestBody(paramInternalRequest, paramBceProgressCallback));
      } else {
        builder.put(RequestBody.create(null, new byte[0]));
      } 
    } else if (paramInternalRequest.getHttpMethod() == HttpMethodName.POST) {
      if (paramInternalRequest.getContent() != null) {
        builder.post(new BceServiceRequestBody(paramInternalRequest, paramBceProgressCallback));
      } else {
        builder.post(RequestBody.create(null, new byte[0]));
      } 
    } else if (paramInternalRequest.getHttpMethod() == HttpMethodName.DELETE) {
      builder.delete();
    } else if (paramInternalRequest.getHttpMethod() == HttpMethodName.HEAD) {
      builder.head();
    } else {
      throw new BceClientException("Unknown HTTP method name: " + paramInternalRequest.getHttpMethod());
    } 
    for (Map.Entry entry : paramInternalRequest.getHeaders().entrySet()) {
      if (((String)entry.getKey()).equalsIgnoreCase("Content-Length") || ((String)entry.getKey()).equalsIgnoreCase("Host"))
        continue; 
      builder.addHeader((String)entry.getKey(), (String)entry.getValue());
    } 
    return builder.build();
  }
  
  public <T extends com.baidubce.model.AbstractBceResponse> T execute(InternalRequest paramInternalRequest, Class<T> paramClass, HttpResponseHandler[] paramArrayOfHttpResponseHandler) {
    return execute(paramInternalRequest, paramClass, paramArrayOfHttpResponseHandler, null);
  }
  
  public <T extends com.baidubce.model.AbstractBceResponse> T execute(InternalRequest paramInternalRequest, Class<T> paramClass, HttpResponseHandler[] paramArrayOfHttpResponseHandler, BceProgressCallback paramBceProgressCallback) {
    // Byte code:
    //   0: aload_1
    //   1: ldc 'User-Agent'
    //   3: aload_0
    //   4: getfield config : Lcom/baidubce/BceClientConfiguration;
    //   7: invokevirtual getUserAgent : ()Ljava/lang/String;
    //   10: invokevirtual addHeader : (Ljava/lang/String;Ljava/lang/String;)V
    //   13: aload_1
    //   14: ldc 'Accept-Encoding'
    //   16: aload_0
    //   17: getfield config : Lcom/baidubce/BceClientConfiguration;
    //   20: invokevirtual getAcceptEncoding : ()Ljava/lang/String;
    //   23: invokevirtual addHeader : (Ljava/lang/String;Ljava/lang/String;)V
    //   26: aload_0
    //   27: getfield config : Lcom/baidubce/BceClientConfiguration;
    //   30: invokevirtual getCredentials : ()Lcom/baidubce/auth/BceCredentials;
    //   33: astore #19
    //   35: aload_1
    //   36: invokevirtual getCredentials : ()Lcom/baidubce/auth/BceCredentials;
    //   39: ifnull -> 48
    //   42: aload_1
    //   43: invokevirtual getCredentials : ()Lcom/baidubce/auth/BceCredentials;
    //   46: astore #19
    //   48: aconst_null
    //   49: astore #14
    //   51: iconst_0
    //   52: istore #6
    //   54: iconst_1
    //   55: istore #10
    //   57: iload #6
    //   59: istore #5
    //   61: iload #6
    //   63: ifeq -> 98
    //   66: iload #6
    //   68: istore #5
    //   70: aload #14
    //   72: ifnull -> 98
    //   75: iload #6
    //   77: istore #8
    //   79: iload #6
    //   81: istore #9
    //   83: iload #6
    //   85: istore #7
    //   87: aload_1
    //   88: ldc 'Date'
    //   90: aload #14
    //   92: invokevirtual addHeader : (Ljava/lang/String;Ljava/lang/String;)V
    //   95: iconst_0
    //   96: istore #5
    //   98: aload #19
    //   100: ifnull -> 174
    //   103: iload #5
    //   105: istore #8
    //   107: iload #5
    //   109: istore #9
    //   111: iload #5
    //   113: istore #7
    //   115: iload #5
    //   117: istore #6
    //   119: aload_0
    //   120: getfield signer : Lcom/baidubce/auth/Signer;
    //   123: aload_1
    //   124: aload #19
    //   126: invokeinterface sign : (Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/auth/BceCredentials;)V
    //   131: goto -> 174
    //   134: astore #15
    //   136: iload #8
    //   138: istore #5
    //   140: goto -> 409
    //   143: astore #15
    //   145: iload #9
    //   147: istore #5
    //   149: goto -> 440
    //   152: astore #15
    //   154: aload #14
    //   156: astore #17
    //   158: iload #7
    //   160: istore #5
    //   162: goto -> 449
    //   165: astore #15
    //   167: iload #6
    //   169: istore #5
    //   171: goto -> 499
    //   174: aload #14
    //   176: astore #18
    //   178: aload #14
    //   180: astore #15
    //   182: aload #14
    //   184: astore #17
    //   186: aload #14
    //   188: astore #16
    //   190: aload_0
    //   191: aload_1
    //   192: aload #4
    //   194: invokevirtual createHttpRequest : (Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)Lokhttp3/Request;
    //   197: astore #20
    //   199: aload #14
    //   201: astore #18
    //   203: aload #14
    //   205: astore #15
    //   207: aload #14
    //   209: astore #17
    //   211: aload #14
    //   213: astore #16
    //   215: aload_0
    //   216: getfield httpClient : Lokhttp3/OkHttpClient;
    //   219: aload #20
    //   221: invokevirtual newCall : (Lokhttp3/Request;)Lokhttp3/Call;
    //   224: invokeinterface execute : ()Lokhttp3/Response;
    //   229: astore #21
    //   231: aload #14
    //   233: astore #18
    //   235: aload #14
    //   237: astore #15
    //   239: aload #14
    //   241: astore #17
    //   243: aload #14
    //   245: astore #16
    //   247: new com/baidubce/http/BceHttpResponse
    //   250: astore #20
    //   252: aload #14
    //   254: astore #18
    //   256: aload #14
    //   258: astore #15
    //   260: aload #14
    //   262: astore #17
    //   264: aload #14
    //   266: astore #16
    //   268: aload #20
    //   270: aload #21
    //   272: invokespecial <init> : (Lokhttp3/Response;)V
    //   275: aload #14
    //   277: astore #18
    //   279: aload #14
    //   281: astore #15
    //   283: aload #14
    //   285: astore #17
    //   287: aload #14
    //   289: astore #16
    //   291: aload #20
    //   293: ldc 'Date'
    //   295: invokevirtual getHeader : (Ljava/lang/String;)Ljava/lang/String;
    //   298: astore #14
    //   300: aload #14
    //   302: astore #18
    //   304: aload #14
    //   306: astore #15
    //   308: aload #14
    //   310: astore #17
    //   312: aload #14
    //   314: astore #16
    //   316: aload_2
    //   317: invokevirtual newInstance : ()Ljava/lang/Object;
    //   320: checkcast com/baidubce/model/AbstractBceResponse
    //   323: astore #21
    //   325: aload #14
    //   327: astore #18
    //   329: aload #14
    //   331: astore #15
    //   333: aload #14
    //   335: astore #17
    //   337: aload #14
    //   339: astore #16
    //   341: aload_3
    //   342: arraylength
    //   343: istore #7
    //   345: iconst_0
    //   346: istore #6
    //   348: iload #6
    //   350: iload #7
    //   352: if_icmpge -> 400
    //   355: aload #14
    //   357: astore #18
    //   359: aload #14
    //   361: astore #15
    //   363: aload #14
    //   365: astore #17
    //   367: aload #14
    //   369: astore #16
    //   371: aload_3
    //   372: iload #6
    //   374: aaload
    //   375: aload #20
    //   377: aload #21
    //   379: invokeinterface handle : (Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
    //   384: istore #11
    //   386: iload #11
    //   388: ifeq -> 394
    //   391: goto -> 400
    //   394: iinc #6, 1
    //   397: goto -> 348
    //   400: aload #21
    //   402: areturn
    //   403: astore #15
    //   405: aload #18
    //   407: astore #14
    //   409: new com/baidubce/BceClientException
    //   412: dup
    //   413: ldc_w 'Unable to execute HTTP request'
    //   416: aload #15
    //   418: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   421: astore #15
    //   423: iload #5
    //   425: istore #6
    //   427: goto -> 537
    //   430: astore #16
    //   432: aload #15
    //   434: astore #14
    //   436: aload #16
    //   438: astore #15
    //   440: iload #5
    //   442: istore #6
    //   444: goto -> 537
    //   447: astore #15
    //   449: aload #15
    //   451: astore #16
    //   453: aload #17
    //   455: astore #14
    //   457: iload #5
    //   459: istore #6
    //   461: aload #16
    //   463: astore #15
    //   465: getstatic com/baidubce/ErrorCode.REQUEST_TIME_TOO_SKEWED : Lcom/baidubce/ErrorCode;
    //   468: aload #16
    //   470: invokevirtual getErrorCode : ()Ljava/lang/String;
    //   473: invokevirtual equals : (Ljava/lang/String;)Z
    //   476: ifeq -> 537
    //   479: iconst_1
    //   480: istore #6
    //   482: aload #17
    //   484: astore #14
    //   486: aload #16
    //   488: astore #15
    //   490: goto -> 537
    //   493: astore #15
    //   495: aload #16
    //   497: astore #14
    //   499: aload_0
    //   500: getfield httpClient : Lokhttp3/OkHttpClient;
    //   503: invokevirtual dispatcher : ()Lokhttp3/Dispatcher;
    //   506: invokevirtual cancelAll : ()V
    //   509: aload_0
    //   510: getfield httpClient : Lokhttp3/OkHttpClient;
    //   513: invokevirtual connectionPool : ()Lokhttp3/ConnectionPool;
    //   516: invokevirtual evictAll : ()V
    //   519: new com/baidubce/BceClientException
    //   522: dup
    //   523: ldc_w 'Unable to execute HTTP request'
    //   526: aload #15
    //   528: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   531: astore #15
    //   533: iload #5
    //   535: istore #6
    //   537: ldc_w 'Unable to execute HTTP request'
    //   540: invokestatic warn : (Ljava/lang/String;)V
    //   543: aload_0
    //   544: aload_1
    //   545: aload #15
    //   547: iload #10
    //   549: aload_0
    //   550: getfield config : Lcom/baidubce/BceClientConfiguration;
    //   553: invokevirtual getRetryPolicy : ()Lcom/baidubce/http/RetryPolicy;
    //   556: invokevirtual getDelayBeforeNextRetryInMillis : (Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/BceClientException;ILcom/baidubce/http/RetryPolicy;)J
    //   559: lstore #12
    //   561: lload #12
    //   563: lconst_0
    //   564: lcmp
    //   565: iflt -> 638
    //   568: new java/lang/StringBuilder
    //   571: dup
    //   572: ldc_w 'Retriable error detected, will retry in '
    //   575: invokespecial <init> : (Ljava/lang/String;)V
    //   578: lload #12
    //   580: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   583: ldc_w ' ms, attempt number: '
    //   586: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   589: iload #10
    //   591: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   594: invokevirtual toString : ()Ljava/lang/String;
    //   597: invokestatic warn : (Ljava/lang/String;)V
    //   600: lload #12
    //   602: invokestatic sleep : (J)V
    //   605: aload_1
    //   606: invokevirtual getContent : ()Lcom/baidubce/internal/RestartableInputStream;
    //   609: ifnull -> 619
    //   612: aload_1
    //   613: invokevirtual getContent : ()Lcom/baidubce/internal/RestartableInputStream;
    //   616: invokevirtual restart : ()V
    //   619: iinc #10, 1
    //   622: goto -> 57
    //   625: astore_1
    //   626: new com/baidubce/BceClientException
    //   629: dup
    //   630: ldc_w 'Delay interrupted'
    //   633: aload_1
    //   634: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   637: athrow
    //   638: aload #15
    //   640: athrow
    // Exception table:
    //   from	to	target	type
    //   87	95	165	java/net/SocketTimeoutException
    //   87	95	152	com/baidubce/BceServiceException
    //   87	95	143	com/baidubce/BceClientException
    //   87	95	134	java/lang/Exception
    //   119	131	165	java/net/SocketTimeoutException
    //   119	131	152	com/baidubce/BceServiceException
    //   119	131	143	com/baidubce/BceClientException
    //   119	131	134	java/lang/Exception
    //   190	199	493	java/net/SocketTimeoutException
    //   190	199	447	com/baidubce/BceServiceException
    //   190	199	430	com/baidubce/BceClientException
    //   190	199	403	java/lang/Exception
    //   215	231	493	java/net/SocketTimeoutException
    //   215	231	447	com/baidubce/BceServiceException
    //   215	231	430	com/baidubce/BceClientException
    //   215	231	403	java/lang/Exception
    //   247	252	493	java/net/SocketTimeoutException
    //   247	252	447	com/baidubce/BceServiceException
    //   247	252	430	com/baidubce/BceClientException
    //   247	252	403	java/lang/Exception
    //   268	275	493	java/net/SocketTimeoutException
    //   268	275	447	com/baidubce/BceServiceException
    //   268	275	430	com/baidubce/BceClientException
    //   268	275	403	java/lang/Exception
    //   291	300	493	java/net/SocketTimeoutException
    //   291	300	447	com/baidubce/BceServiceException
    //   291	300	430	com/baidubce/BceClientException
    //   291	300	403	java/lang/Exception
    //   316	325	493	java/net/SocketTimeoutException
    //   316	325	447	com/baidubce/BceServiceException
    //   316	325	430	com/baidubce/BceClientException
    //   316	325	403	java/lang/Exception
    //   341	345	493	java/net/SocketTimeoutException
    //   341	345	447	com/baidubce/BceServiceException
    //   341	345	430	com/baidubce/BceClientException
    //   341	345	403	java/lang/Exception
    //   371	386	493	java/net/SocketTimeoutException
    //   371	386	447	com/baidubce/BceServiceException
    //   371	386	430	com/baidubce/BceClientException
    //   371	386	403	java/lang/Exception
    //   600	605	625	java/lang/InterruptedException
  }
  
  protected long getDelayBeforeNextRetryInMillis(InternalRequest paramInternalRequest, BceClientException paramBceClientException, int paramInt, RetryPolicy paramRetryPolicy) {
    return (--paramInt >= paramRetryPolicy.getMaxErrorRetry()) ? -1L : Math.min(paramRetryPolicy.getMaxDelayInMillis(), paramRetryPolicy.getDelayBeforeNextRetryInMillis(paramBceClientException, paramInt));
  }
  
  private class BceServiceRequestBody extends RequestBody {
    private BceProgressCallback callback;
    
    private long length;
    
    private MediaType mediaType;
    
    private InputStream restartableInputStream;
    
    final BceHttpClient this$0;
    
    BceServiceRequestBody(InternalRequest param1InternalRequest) {
      if (param1InternalRequest.getContent() != null) {
        this.mediaType = MediaType.parse((String)param1InternalRequest.getHeaders().get("Content-Type"));
        this.restartableInputStream = (InputStream)param1InternalRequest.getContent();
        this.length = getContentLength(param1InternalRequest);
        this.callback = null;
      } 
    }
    
    BceServiceRequestBody(InternalRequest param1InternalRequest, BceProgressCallback param1BceProgressCallback) {
      if (param1InternalRequest.getContent() != null) {
        this.mediaType = MediaType.parse((String)param1InternalRequest.getHeaders().get("Content-Type"));
        this.restartableInputStream = (InputStream)param1InternalRequest.getContent();
        this.length = getContentLength(param1InternalRequest);
        this.callback = param1BceProgressCallback;
      } 
    }
    
    private long getContentLength(InternalRequest param1InternalRequest) {
      long l;
      String str = (String)param1InternalRequest.getHeaders().get("Content-Length");
      if (str != null) {
        l = Long.parseLong(str);
      } else {
        l = 0L;
      } 
      return l;
    }
    
    public long contentLength() throws IOException {
      return this.length;
    }
    
    public MediaType contentType() {
      return this.mediaType;
    }
    
    public void writeTo(BufferedSink param1BufferedSink) throws IOException {
      long l2 = contentLength();
      Source source = Okio.source(this.restartableInputStream);
      long l1 = 0L;
      while (l1 < l2) {
        long l = Math.min(l2 - l1, BceHttpClient.this.config.getUploadSegmentPart());
        l = source.read(param1BufferedSink.buffer(), l);
        if (l == -1L)
          break; 
        l = l1 + l;
        param1BufferedSink.flush();
        BceProgressCallback bceProgressCallback = this.callback;
        l1 = l;
        if (bceProgressCallback != null) {
          bceProgressCallback.onProgress(l, l2);
          l1 = l;
        } 
      } 
      if (source != null)
        source.close(); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\BceHttpClient.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */