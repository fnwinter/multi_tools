package com.baidubce.services.bos;

import com.baidubce.AbstractBceClient;
import com.baidubce.BceClientException;
import com.baidubce.BceServiceException;
import com.baidubce.auth.BceV1Signer;
import com.baidubce.auth.SignOptions;
import com.baidubce.callback.BceProgressCallback;
import com.baidubce.http.HttpMethodName;
import com.baidubce.http.handler.BceErrorResponseHandler;
import com.baidubce.http.handler.BceJsonResponseHandler;
import com.baidubce.http.handler.BceMetadataResponseHandler;
import com.baidubce.http.handler.BosMetadataResponseHandler;
import com.baidubce.http.handler.HttpResponseHandler;
import com.baidubce.internal.InternalRequest;
import com.baidubce.internal.RestartableInputStream;
import com.baidubce.internal.RestartableNonResettableInputStream;
import com.baidubce.internal.RestartableResettableInputStream;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.model.User;
import com.baidubce.services.bos.model.AbortMultipartUploadRequest;
import com.baidubce.services.bos.model.AppendObjectRequest;
import com.baidubce.services.bos.model.AppendObjectResponse;
import com.baidubce.services.bos.model.BosObject;
import com.baidubce.services.bos.model.BosObjectSummary;
import com.baidubce.services.bos.model.BosResponse;
import com.baidubce.services.bos.model.CannedAccessControlList;
import com.baidubce.services.bos.model.CompleteMultipartUploadRequest;
import com.baidubce.services.bos.model.CompleteMultipartUploadResponse;
import com.baidubce.services.bos.model.CopyObjectRequest;
import com.baidubce.services.bos.model.CopyObjectResponse;
import com.baidubce.services.bos.model.CopyObjectResponseWithExceptionInfo;
import com.baidubce.services.bos.model.CreateBucketRequest;
import com.baidubce.services.bos.model.CreateBucketResponse;
import com.baidubce.services.bos.model.DeleteBucketRequest;
import com.baidubce.services.bos.model.DeleteObjectRequest;
import com.baidubce.services.bos.model.DoesBucketExistRequest;
import com.baidubce.services.bos.model.GeneratePresignedUrlRequest;
import com.baidubce.services.bos.model.GenericBucketRequest;
import com.baidubce.services.bos.model.GenericObjectRequest;
import com.baidubce.services.bos.model.GetBosAccountOwnerRequest;
import com.baidubce.services.bos.model.GetBucketAclRequest;
import com.baidubce.services.bos.model.GetBucketAclResponse;
import com.baidubce.services.bos.model.GetBucketLocationRequest;
import com.baidubce.services.bos.model.GetBucketLocationResponse;
import com.baidubce.services.bos.model.GetObjectMetadataRequest;
import com.baidubce.services.bos.model.GetObjectRequest;
import com.baidubce.services.bos.model.GetObjectResponse;
import com.baidubce.services.bos.model.InitiateMultipartUploadRequest;
import com.baidubce.services.bos.model.InitiateMultipartUploadResponse;
import com.baidubce.services.bos.model.ListBucketsRequest;
import com.baidubce.services.bos.model.ListBucketsResponse;
import com.baidubce.services.bos.model.ListMultipartUploadsRequest;
import com.baidubce.services.bos.model.ListMultipartUploadsResponse;
import com.baidubce.services.bos.model.ListObjectsRequest;
import com.baidubce.services.bos.model.ListObjectsResponse;
import com.baidubce.services.bos.model.ListPartsRequest;
import com.baidubce.services.bos.model.ListPartsResponse;
import com.baidubce.services.bos.model.ObjectMetadata;
import com.baidubce.services.bos.model.PartETag;
import com.baidubce.services.bos.model.PutObjectRequest;
import com.baidubce.services.bos.model.PutObjectResponse;
import com.baidubce.services.bos.model.ResponseHeaderOverrides;
import com.baidubce.services.bos.model.SetBucketAclRequest;
import com.baidubce.services.bos.model.UploadPartRequest;
import com.baidubce.services.bos.model.UploadPartResponse;
import com.baidubce.util.CheckUtils;
import com.baidubce.util.ConvertUtils;
import com.baidubce.util.DateUtils;
import com.baidubce.util.HttpUtils;
import com.baidubce.util.JsonUtils;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONException;

public class BosClient extends AbstractBceClient {
  public static final String STORAGE_CLASS_COLD = "COLD";
  
  public static final String STORAGE_CLASS_STANDARD = "STANDARD";
  
  public static final String STORAGE_CLASS_STANDARD_IA = "STANDARD_IA";
  
  private static final HttpResponseHandler[] bos_handlers = new HttpResponseHandler[] { (HttpResponseHandler)new BceMetadataResponseHandler(), (HttpResponseHandler)new BosMetadataResponseHandler(), (HttpResponseHandler)new BceErrorResponseHandler(), new BosObjectResponseHandler(), (HttpResponseHandler)new BceJsonResponseHandler() };
  
  public BosClient() {
    this(new BosClientConfiguration());
  }
  
  public BosClient(BosClientConfiguration paramBosClientConfiguration) {
    super(paramBosClientConfiguration, bos_handlers);
  }
  
  private void addResponseHeaderParameters(InternalRequest paramInternalRequest, ResponseHeaderOverrides paramResponseHeaderOverrides) {
    if (paramResponseHeaderOverrides != null) {
      if (paramResponseHeaderOverrides.getCacheControl() != null)
        paramInternalRequest.addParameter("responseCacheControl", paramResponseHeaderOverrides.getCacheControl()); 
      if (paramResponseHeaderOverrides.getContentDisposition() != null)
        paramInternalRequest.addParameter("responseContentDisposition", paramResponseHeaderOverrides.getContentDisposition()); 
      if (paramResponseHeaderOverrides.getContentEncoding() != null)
        paramInternalRequest.addParameter("responseContentEncoding", paramResponseHeaderOverrides.getContentEncoding()); 
      if (paramResponseHeaderOverrides.getContentLanguage() != null)
        paramInternalRequest.addParameter("responseContentLanguage", paramResponseHeaderOverrides.getContentLanguage()); 
      if (paramResponseHeaderOverrides.getContentType() != null)
        paramInternalRequest.addParameter("responseContentType", paramResponseHeaderOverrides.getContentType()); 
      if (paramResponseHeaderOverrides.getExpires() != null)
        paramInternalRequest.addParameter("responseExpires", paramResponseHeaderOverrides.getExpires()); 
    } 
  }
  
  private void assertStringNotNullOrEmpty(String paramString1, String paramString2) {
    if (paramString1 != null) {
      if (!paramString1.isEmpty())
        return; 
      throw new IllegalArgumentException(paramString2);
    } 
    throw new IllegalArgumentException(paramString2);
  }
  
  private URL convertRequestToUrl(InternalRequest paramInternalRequest) {
    String str3 = HttpUtils.normalizePath(paramInternalRequest.getUri().getPath());
    boolean bool1 = str3.startsWith("/");
    boolean bool = true;
    String str2 = str3;
    if (bool1)
      str2 = str3.substring(1); 
    str2 = ("/" + str2).replaceAll("(?<=/)/", "%2F");
    str2 = this.config.getEndpoint() + str2;
    for (String str4 : paramInternalRequest.getParameters().keySet()) {
      if (bool) {
        str2 = str2 + "?";
        bool = false;
      } else {
        str2 = str2 + "&";
      } 
      String str5 = (String)paramInternalRequest.getParameters().get(str4);
      str2 = str2 + str4 + "=" + HttpUtils.normalize(str5);
    } 
    str3 = (String)paramInternalRequest.getHeaders().get("Authorization");
    String str1 = str2;
    if (str3 != null) {
      if (bool) {
        str1 = str2 + "?";
      } else {
        str1 = str2 + "&";
      } 
      str1 = str1 + "authorization=" + HttpUtils.normalize(str3);
    } 
    try {
      return new URL(str1);
    } catch (MalformedURLException malformedURLException) {
      throw new BceClientException("Unable to convert request to well formed URL: " + malformedURLException.getMessage(), malformedURLException);
    } 
  }
  
  private InternalRequest createRequest(AbstractBceRequest paramAbstractBceRequest, HttpMethodName paramHttpMethodName) {
    String str1;
    boolean bool = paramAbstractBceRequest instanceof GenericBucketRequest;
    String str2 = null;
    if (bool) {
      str1 = ((GenericBucketRequest)paramAbstractBceRequest).getBucketName();
    } else {
      str1 = null;
    } 
    if (paramAbstractBceRequest instanceof GenericObjectRequest)
      str2 = ((GenericObjectRequest)paramAbstractBceRequest).getKey(); 
    InternalRequest internalRequest = new InternalRequest(paramHttpMethodName, HttpUtils.appendUri(getEndpoint(), new String[] { "v1", str1, str2 }));
    internalRequest.setCredentials(paramAbstractBceRequest.getRequestCredentials());
    return internalRequest;
  }
  
  private void downloadObjectToFile(BosObject paramBosObject, File paramFile, boolean paramBoolean) {
    // Byte code:
    //   0: aload_2
    //   1: invokevirtual getParentFile : ()Ljava/io/File;
    //   4: astore #5
    //   6: aload #5
    //   8: ifnull -> 25
    //   11: aload #5
    //   13: invokevirtual exists : ()Z
    //   16: ifne -> 25
    //   19: aload #5
    //   21: invokevirtual mkdirs : ()Z
    //   24: pop
    //   25: aconst_null
    //   26: astore #9
    //   28: aconst_null
    //   29: astore #8
    //   31: aconst_null
    //   32: astore #7
    //   34: aload #9
    //   36: astore #5
    //   38: new java/io/BufferedOutputStream
    //   41: astore #6
    //   43: aload #9
    //   45: astore #5
    //   47: new java/io/FileOutputStream
    //   50: astore #10
    //   52: aload #9
    //   54: astore #5
    //   56: aload #10
    //   58: aload_2
    //   59: invokespecial <init> : (Ljava/io/File;)V
    //   62: aload #9
    //   64: astore #5
    //   66: aload #6
    //   68: aload #10
    //   70: invokespecial <init> : (Ljava/io/OutputStream;)V
    //   73: aload_0
    //   74: invokespecial getStreamBufferSize : ()I
    //   77: newarray byte
    //   79: astore #5
    //   81: aload_1
    //   82: invokevirtual getObjectContent : ()Lcom/baidubce/services/bos/BosObjectInputStream;
    //   85: aload #5
    //   87: invokevirtual read : ([B)I
    //   90: istore #4
    //   92: iload #4
    //   94: iconst_m1
    //   95: if_icmple -> 111
    //   98: aload #6
    //   100: aload #5
    //   102: iconst_0
    //   103: iload #4
    //   105: invokevirtual write : ([BII)V
    //   108: goto -> 81
    //   111: aload #6
    //   113: invokevirtual close : ()V
    //   116: aload_1
    //   117: invokevirtual getObjectContent : ()Lcom/baidubce/services/bos/BosObjectInputStream;
    //   120: invokevirtual close : ()V
    //   123: iload_3
    //   124: ifeq -> 327
    //   127: aload_1
    //   128: invokevirtual getObjectMetadata : ()Lcom/baidubce/services/bos/model/ObjectMetadata;
    //   131: astore_1
    //   132: aload_1
    //   133: invokevirtual getBceContentSha256 : ()Ljava/lang/String;
    //   136: ifnull -> 192
    //   139: aload_1
    //   140: invokevirtual getBceContentSha256 : ()Ljava/lang/String;
    //   143: invokevirtual toCharArray : ()[C
    //   146: invokestatic decodeHex : ([C)[B
    //   149: astore #5
    //   151: aload #5
    //   153: astore_1
    //   154: new java/io/FileInputStream
    //   157: astore #6
    //   159: aload #5
    //   161: astore_1
    //   162: aload #6
    //   164: aload_2
    //   165: invokespecial <init> : (Ljava/io/File;)V
    //   168: aload #5
    //   170: astore_1
    //   171: aload #6
    //   173: invokestatic computeSha256Hash : (Ljava/io/InputStream;)[B
    //   176: astore #6
    //   178: aload #6
    //   180: astore_1
    //   181: goto -> 272
    //   184: astore #6
    //   186: aload_1
    //   187: astore #5
    //   189: goto -> 262
    //   192: aload_1
    //   193: invokevirtual getContentMd5 : ()Ljava/lang/String;
    //   196: ifnull -> 248
    //   199: aload_1
    //   200: invokevirtual getContentMd5 : ()Ljava/lang/String;
    //   203: ldc_w 'UTF-8'
    //   206: invokevirtual getBytes : (Ljava/lang/String;)[B
    //   209: iconst_0
    //   210: invokestatic decode : ([BI)[B
    //   213: astore #5
    //   215: aload #5
    //   217: astore_1
    //   218: new java/io/FileInputStream
    //   221: astore #6
    //   223: aload #5
    //   225: astore_1
    //   226: aload #6
    //   228: aload_2
    //   229: invokespecial <init> : (Ljava/io/File;)V
    //   232: aload #5
    //   234: astore_1
    //   235: aload #6
    //   237: invokestatic computeMd5Hash : (Ljava/io/InputStream;)[B
    //   240: astore #6
    //   242: aload #6
    //   244: astore_1
    //   245: goto -> 272
    //   248: aconst_null
    //   249: astore_1
    //   250: aload #7
    //   252: astore #5
    //   254: goto -> 272
    //   257: astore #6
    //   259: aconst_null
    //   260: astore #5
    //   262: ldc_w 'Unable to verify the integrity of the downloaded file'
    //   265: aload #6
    //   267: invokestatic error : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   270: aconst_null
    //   271: astore_1
    //   272: aload #5
    //   274: ifnull -> 327
    //   277: aload_1
    //   278: ifnull -> 327
    //   281: aload_1
    //   282: aload #5
    //   284: invokestatic equals : ([B[B)Z
    //   287: ifeq -> 293
    //   290: goto -> 327
    //   293: new com/baidubce/BceClientException
    //   296: dup
    //   297: new java/lang/StringBuilder
    //   300: dup
    //   301: ldc_w 'Integrity verification failed! Client calculated content hash didn't match hash from server. The data stored in ''
    //   304: invokespecial <init> : (Ljava/lang/String;)V
    //   307: aload_2
    //   308: invokevirtual getAbsolutePath : ()Ljava/lang/String;
    //   311: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   314: ldc_w '' may be corrupt.'
    //   317: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   320: invokevirtual toString : ()Ljava/lang/String;
    //   323: invokespecial <init> : (Ljava/lang/String;)V
    //   326: athrow
    //   327: return
    //   328: astore_2
    //   329: aload #6
    //   331: astore #5
    //   333: goto -> 442
    //   336: astore #5
    //   338: aload #6
    //   340: astore_2
    //   341: aload #5
    //   343: astore #6
    //   345: goto -> 357
    //   348: astore_2
    //   349: goto -> 442
    //   352: astore #6
    //   354: aload #8
    //   356: astore_2
    //   357: aload_2
    //   358: astore #5
    //   360: aload_1
    //   361: invokevirtual getObjectContent : ()Lcom/baidubce/services/bos/BosObjectInputStream;
    //   364: invokevirtual close : ()V
    //   367: goto -> 383
    //   370: astore #7
    //   372: aload_2
    //   373: astore #5
    //   375: ldc_w 'Couldn't abort stream'
    //   378: aload #7
    //   380: invokestatic error : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   383: aload_2
    //   384: astore #5
    //   386: new com/baidubce/BceClientException
    //   389: astore #8
    //   391: aload_2
    //   392: astore #5
    //   394: new java/lang/StringBuilder
    //   397: astore #7
    //   399: aload_2
    //   400: astore #5
    //   402: aload #7
    //   404: invokespecial <init> : ()V
    //   407: aload_2
    //   408: astore #5
    //   410: aload #8
    //   412: aload #7
    //   414: ldc_w 'Unable to write to disk:'
    //   417: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   420: aload #6
    //   422: invokevirtual getMessage : ()Ljava/lang/String;
    //   425: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   428: invokevirtual toString : ()Ljava/lang/String;
    //   431: aload #6
    //   433: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   436: aload_2
    //   437: astore #5
    //   439: aload #8
    //   441: athrow
    //   442: aload #5
    //   444: ifnull -> 452
    //   447: aload #5
    //   449: invokevirtual close : ()V
    //   452: aload_1
    //   453: invokevirtual getObjectContent : ()Lcom/baidubce/services/bos/BosObjectInputStream;
    //   456: invokevirtual close : ()V
    //   459: aload_2
    //   460: athrow
    //   461: astore #5
    //   463: goto -> 116
    //   466: astore #5
    //   468: goto -> 123
    //   471: astore #5
    //   473: goto -> 452
    //   476: astore_1
    //   477: goto -> 459
    // Exception table:
    //   from	to	target	type
    //   38	43	352	java/io/IOException
    //   38	43	348	finally
    //   47	52	352	java/io/IOException
    //   47	52	348	finally
    //   56	62	352	java/io/IOException
    //   56	62	348	finally
    //   66	73	352	java/io/IOException
    //   66	73	348	finally
    //   73	81	336	java/io/IOException
    //   73	81	328	finally
    //   81	92	336	java/io/IOException
    //   81	92	328	finally
    //   98	108	336	java/io/IOException
    //   98	108	328	finally
    //   111	116	461	java/lang/Exception
    //   116	123	466	java/lang/Exception
    //   132	151	257	java/lang/Exception
    //   154	159	184	java/lang/Exception
    //   162	168	184	java/lang/Exception
    //   171	178	184	java/lang/Exception
    //   192	215	257	java/lang/Exception
    //   218	223	184	java/lang/Exception
    //   226	232	184	java/lang/Exception
    //   235	242	184	java/lang/Exception
    //   360	367	370	java/io/IOException
    //   360	367	348	finally
    //   375	383	348	finally
    //   386	391	348	finally
    //   394	399	348	finally
    //   402	407	348	finally
    //   410	436	348	finally
    //   439	442	348	finally
    //   447	452	471	java/lang/Exception
    //   452	459	476	java/lang/Exception
  }
  
  private int getStreamBufferSize() {
    return ((BosClientConfiguration)this.config).getStreamBufferSize();
  }
  
  private static void populateRequestMetadata(InternalRequest paramInternalRequest, ObjectMetadata paramObjectMetadata) {
    if (paramObjectMetadata.getContentType() != null)
      paramInternalRequest.addHeader("Content-Type", paramObjectMetadata.getContentType()); 
    if (paramObjectMetadata.getContentMd5() != null)
      paramInternalRequest.addHeader("Content-MD5", paramObjectMetadata.getContentMd5()); 
    if (paramObjectMetadata.getContentEncoding() != null)
      paramInternalRequest.addHeader("Content-Encoding", HttpUtils.normalize(paramObjectMetadata.getContentEncoding())); 
    if (paramObjectMetadata.getBceContentSha256() != null)
      paramInternalRequest.addHeader("x-bce-content-sha256", paramObjectMetadata.getBceContentSha256()); 
    if (paramObjectMetadata.getContentDisposition() != null)
      paramInternalRequest.addHeader("Content-Disposition", HttpUtils.normalize(paramObjectMetadata.getContentDisposition())); 
    if (paramObjectMetadata.getETag() != null)
      paramInternalRequest.addHeader("ETag", paramObjectMetadata.getETag()); 
    if (paramObjectMetadata.getExpires() != null)
      paramInternalRequest.addHeader("Expires", paramObjectMetadata.getExpires()); 
    if (paramObjectMetadata.getCacheControl() != null)
      paramInternalRequest.addHeader("Cache-Control", paramObjectMetadata.getCacheControl()); 
    if (paramObjectMetadata.getStorageClass() != null)
      paramInternalRequest.addHeader("x-bce-storage-class", paramObjectMetadata.getStorageClass()); 
    Map map = paramObjectMetadata.getUserMetadata();
    if (map != null)
      for (Map.Entry entry : map.entrySet()) {
        String str3 = (String)entry.getKey();
        if (str3 == null)
          continue; 
        String str2 = (String)entry.getValue();
        String str1 = str2;
        if (str2 == null)
          str1 = ""; 
        if (str3.length() + str1.length() <= 32768) {
          paramInternalRequest.addHeader("x-bce-meta-" + HttpUtils.normalize(str3.trim()), HttpUtils.normalize(str1));
          continue;
        } 
        throw new BceClientException("MetadataTooLarge");
      }  
  }
  
  private List<byte[]> readAll(InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    ArrayList<byte[]> arrayList = new ArrayList();
    int i = getStreamBufferSize();
    long l = 0L;
    label14: while (true) {
      byte[] arrayOfByte = new byte[i];
      arrayList.add(arrayOfByte);
      int j = 0;
      long l1 = l;
      while (true) {
        l = l1;
        if (j < i) {
          try {
            int k = paramInputStream.read(arrayOfByte, j, i - j);
            if (k < 0) {
              paramObjectMetadata.setContentLength(l1);
              return (List<byte[]>)arrayList;
            } 
            l1 += k;
            j += k;
          } catch (IOException iOException) {
            throw new BceClientException("Fail to read data:" + iOException.getMessage(), iOException);
          } 
          continue;
        } 
        continue label14;
      } 
      break;
    } 
  }
  
  private void setZeroContentLength(InternalRequest paramInternalRequest) {
    paramInternalRequest.addHeader("Content-Length", String.valueOf(0));
  }
  
  private BosResponse uploadObject(PutObjectRequest paramPutObjectRequest, InternalRequest paramInternalRequest) {
    return uploadObject(paramPutObjectRequest, paramInternalRequest, (BceProgressCallback)null);
  }
  
  private BosResponse uploadObject(PutObjectRequest paramPutObjectRequest, InternalRequest paramInternalRequest, BceProgressCallback paramBceProgressCallback) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getObjectMetadata : ()Lcom/baidubce/services/bos/model/ObjectMetadata;
    //   4: astore #8
    //   6: aload_1
    //   7: invokevirtual getInputStream : ()Ljava/io/InputStream;
    //   10: astore #4
    //   12: aload_1
    //   13: invokevirtual getFile : ()Ljava/io/File;
    //   16: ifnull -> 298
    //   19: aload_1
    //   20: invokevirtual getFile : ()Ljava/io/File;
    //   23: astore #9
    //   25: aload #9
    //   27: invokevirtual length : ()J
    //   30: ldc2_w 5368709120
    //   33: lcmp
    //   34: ifgt -> 264
    //   37: aload #8
    //   39: invokevirtual getContentLength : ()J
    //   42: lconst_0
    //   43: lcmp
    //   44: ifge -> 57
    //   47: aload #8
    //   49: aload #9
    //   51: invokevirtual length : ()J
    //   54: invokevirtual setContentLength : (J)V
    //   57: aload #8
    //   59: invokevirtual getContentType : ()Ljava/lang/String;
    //   62: ifnonnull -> 78
    //   65: aload #8
    //   67: invokestatic getInstance : ()Lcom/baidubce/util/Mimetypes;
    //   70: aload #9
    //   72: invokevirtual getMimetype : (Ljava/io/File;)Ljava/lang/String;
    //   75: invokevirtual setContentType : (Ljava/lang/String;)V
    //   78: aload #8
    //   80: invokevirtual getContentLength : ()J
    //   83: aload #9
    //   85: invokevirtual length : ()J
    //   88: lcmp
    //   89: ifne -> 230
    //   92: aconst_null
    //   93: astore #6
    //   95: aconst_null
    //   96: astore #7
    //   98: aload #7
    //   100: astore #4
    //   102: new java/io/FileInputStream
    //   105: astore #5
    //   107: aload #7
    //   109: astore #4
    //   111: aload #5
    //   113: aload #9
    //   115: invokespecial <init> : (Ljava/io/File;)V
    //   118: new java/lang/String
    //   121: astore #4
    //   123: aload #4
    //   125: aload #5
    //   127: invokestatic computeSha256Hash : (Ljava/io/InputStream;)[B
    //   130: invokestatic encodeHex : ([B)[C
    //   133: invokespecial <init> : ([C)V
    //   136: aload #8
    //   138: aload #4
    //   140: invokevirtual setBceContentSha256 : (Ljava/lang/String;)V
    //   143: aload #5
    //   145: invokevirtual close : ()V
    //   148: goto -> 230
    //   151: astore #4
    //   153: ldc_w 'The inputStream accured error'
    //   156: invokestatic error : (Ljava/lang/String;)V
    //   159: goto -> 230
    //   162: astore_1
    //   163: aload #5
    //   165: astore #4
    //   167: goto -> 208
    //   170: astore_2
    //   171: aload #5
    //   173: astore_1
    //   174: goto -> 185
    //   177: astore_1
    //   178: goto -> 208
    //   181: astore_2
    //   182: aload #6
    //   184: astore_1
    //   185: aload_1
    //   186: astore #4
    //   188: new com/baidubce/BceClientException
    //   191: astore_3
    //   192: aload_1
    //   193: astore #4
    //   195: aload_3
    //   196: ldc_w 'Unable to calculate SHA-256 hash'
    //   199: aload_2
    //   200: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   203: aload_1
    //   204: astore #4
    //   206: aload_3
    //   207: athrow
    //   208: aload #4
    //   210: ifnull -> 228
    //   213: aload #4
    //   215: invokevirtual close : ()V
    //   218: goto -> 228
    //   221: astore_2
    //   222: ldc_w 'The inputStream accured error'
    //   225: invokestatic error : (Ljava/lang/String;)V
    //   228: aload_1
    //   229: athrow
    //   230: new com/baidubce/internal/RestartableFileInputStream
    //   233: astore #4
    //   235: aload #4
    //   237: aload #9
    //   239: invokespecial <init> : (Ljava/io/File;)V
    //   242: aload_2
    //   243: aload #4
    //   245: invokevirtual setContent : (Lcom/baidubce/internal/RestartableInputStream;)V
    //   248: goto -> 402
    //   251: astore_1
    //   252: new com/baidubce/BceClientException
    //   255: dup
    //   256: ldc_w 'Unable to find file to upload'
    //   259: aload_1
    //   260: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   263: athrow
    //   264: new com/baidubce/BceServiceException
    //   267: dup
    //   268: ldc_w 'Your proposed upload exceeds the maximum allowed object size.'
    //   271: invokespecial <init> : (Ljava/lang/String;)V
    //   274: astore_1
    //   275: aload_1
    //   276: sipush #400
    //   279: invokevirtual setStatusCode : (I)V
    //   282: aload_1
    //   283: ldc_w 'EntityTooLarge'
    //   286: invokevirtual setErrorCode : (Ljava/lang/String;)V
    //   289: aload_1
    //   290: getstatic com/baidubce/BceServiceException$ErrorType.Client : Lcom/baidubce/BceServiceException$ErrorType;
    //   293: invokevirtual setErrorType : (Lcom/baidubce/BceServiceException$ErrorType;)V
    //   296: aload_1
    //   297: athrow
    //   298: aload #4
    //   300: ldc_w 'Either file or inputStream should be set.'
    //   303: invokestatic isNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   306: aload #8
    //   308: invokevirtual getContentLength : ()J
    //   311: lconst_0
    //   312: lcmp
    //   313: ifge -> 349
    //   316: ldc_w 'No content length specified for stream data. Trying to read them all into memory.'
    //   319: invokestatic warn : (Ljava/lang/String;)V
    //   322: aload_2
    //   323: new com/baidubce/internal/RestartableMultiByteArrayInputStream
    //   326: dup
    //   327: aload_0
    //   328: aload #4
    //   330: aload #8
    //   332: invokespecial readAll : (Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)Ljava/util/List;
    //   335: aload #8
    //   337: invokevirtual getContentLength : ()J
    //   340: invokespecial <init> : (Ljava/util/List;J)V
    //   343: invokevirtual setContent : (Lcom/baidubce/internal/RestartableInputStream;)V
    //   346: goto -> 379
    //   349: aload #4
    //   351: instanceof com/baidubce/internal/RestartableInputStream
    //   354: ifeq -> 369
    //   357: aload_2
    //   358: aload #4
    //   360: checkcast com/baidubce/internal/RestartableInputStream
    //   363: invokevirtual setContent : (Lcom/baidubce/internal/RestartableInputStream;)V
    //   366: goto -> 379
    //   369: aload_2
    //   370: aload_0
    //   371: aload #4
    //   373: invokespecial wrapRestartableInputStream : (Ljava/io/InputStream;)Lcom/baidubce/internal/RestartableInputStream;
    //   376: invokevirtual setContent : (Lcom/baidubce/internal/RestartableInputStream;)V
    //   379: aload #8
    //   381: invokevirtual getContentType : ()Ljava/lang/String;
    //   384: ifnonnull -> 402
    //   387: aload #8
    //   389: invokestatic getInstance : ()Lcom/baidubce/util/Mimetypes;
    //   392: aload_1
    //   393: invokevirtual getKey : ()Ljava/lang/String;
    //   396: invokevirtual getMimetype : (Ljava/lang/String;)Ljava/lang/String;
    //   399: invokevirtual setContentType : (Ljava/lang/String;)V
    //   402: aload_1
    //   403: invokevirtual getStorageClass : ()Ljava/lang/String;
    //   406: ifnull -> 418
    //   409: aload #8
    //   411: aload_1
    //   412: invokevirtual getStorageClass : ()Ljava/lang/String;
    //   415: invokevirtual setStorageClass : (Ljava/lang/String;)V
    //   418: aload_2
    //   419: ldc_w 'Content-Length'
    //   422: aload #8
    //   424: invokevirtual getContentLength : ()J
    //   427: invokestatic valueOf : (J)Ljava/lang/String;
    //   430: invokevirtual addHeader : (Ljava/lang/String;Ljava/lang/String;)V
    //   433: aload_2
    //   434: aload #8
    //   436: invokestatic populateRequestMetadata : (Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    //   439: aload_0
    //   440: aload_2
    //   441: ldc_w com/baidubce/services/bos/model/BosResponse
    //   444: aload_3
    //   445: invokevirtual invokeHttpClient : (Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    //   448: checkcast com/baidubce/services/bos/model/BosResponse
    //   451: astore_1
    //   452: aload_2
    //   453: invokevirtual getContent : ()Lcom/baidubce/internal/RestartableInputStream;
    //   456: invokevirtual close : ()V
    //   459: goto -> 470
    //   462: astore_2
    //   463: ldc_w 'Fail to close input stream'
    //   466: aload_2
    //   467: invokestatic error : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   470: aload_1
    //   471: areturn
    //   472: astore_1
    //   473: aload_2
    //   474: invokevirtual getContent : ()Lcom/baidubce/internal/RestartableInputStream;
    //   477: invokevirtual close : ()V
    //   480: goto -> 491
    //   483: astore_2
    //   484: ldc_w 'Fail to close input stream'
    //   487: aload_2
    //   488: invokestatic error : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   491: aload_1
    //   492: athrow
    // Exception table:
    //   from	to	target	type
    //   102	107	181	java/lang/Exception
    //   102	107	177	finally
    //   111	118	181	java/lang/Exception
    //   111	118	177	finally
    //   118	143	170	java/lang/Exception
    //   118	143	162	finally
    //   143	148	151	java/lang/Exception
    //   188	192	177	finally
    //   195	203	177	finally
    //   206	208	177	finally
    //   213	218	221	java/lang/Exception
    //   230	248	251	java/io/FileNotFoundException
    //   439	452	472	finally
    //   452	459	462	java/lang/Exception
    //   473	480	483	java/lang/Exception
  }
  
  private RestartableInputStream wrapRestartableInputStream(InputStream paramInputStream) {
    return (RestartableInputStream)(paramInputStream.markSupported() ? new RestartableResettableInputStream(paramInputStream) : new RestartableNonResettableInputStream(paramInputStream, getStreamBufferSize()));
  }
  
  private RestartableInputStream wrapRestartableInputStream(InputStream paramInputStream, Long paramLong) {
    int i;
    if (paramInputStream.markSupported())
      return (RestartableInputStream)new RestartableResettableInputStream(paramInputStream); 
    if (paramLong.longValue() > getStreamBufferSize()) {
      i = getStreamBufferSize();
    } else {
      i = paramLong.intValue();
    } 
    return (RestartableInputStream)new RestartableNonResettableInputStream(paramInputStream, i);
  }
  
  public void abortMultipartUpload(AbortMultipartUploadRequest paramAbortMultipartUploadRequest) {
    CheckUtils.isNotNull(paramAbortMultipartUploadRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramAbortMultipartUploadRequest, HttpMethodName.DELETE);
    internalRequest.addParameter("uploadId", paramAbortMultipartUploadRequest.getUploadId());
    invokeHttpClient(internalRequest, BosResponse.class);
  }
  
  public void abortMultipartUpload(String paramString1, String paramString2, String paramString3) {
    abortMultipartUpload(new AbortMultipartUploadRequest(paramString1, paramString2, paramString3));
  }
  
  public AppendObjectResponse appendObject(AppendObjectRequest paramAppendObjectRequest) {
    CheckUtils.isNotNull(paramAppendObjectRequest, "request should not be null.");
    assertStringNotNullOrEmpty(paramAppendObjectRequest.getKey(), "object key should not be null or empty");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramAppendObjectRequest, HttpMethodName.POST);
    internalRequest.addParameter("append", null);
    if (paramAppendObjectRequest.getOffset() != null)
      internalRequest.addParameter("offset", paramAppendObjectRequest.getOffset().toString()); 
    BosResponse bosResponse = uploadObject((PutObjectRequest)paramAppendObjectRequest, internalRequest);
    AppendObjectResponse appendObjectResponse = new AppendObjectResponse();
    appendObjectResponse.setNextAppendOffset(bosResponse.getMetadata().getNextAppendOffset());
    appendObjectResponse.setContentMd5(bosResponse.getMetadata().getContentMd5());
    appendObjectResponse.setETag(bosResponse.getMetadata().getETag());
    appendObjectResponse.setNextAppendOffset(bosResponse.getMetadata().getNextAppendOffset());
    return appendObjectResponse;
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, File paramFile) {
    return appendObject(new AppendObjectRequest(paramString1, paramString2, paramFile));
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, File paramFile, ObjectMetadata paramObjectMetadata) {
    return appendObject(new AppendObjectRequest(paramString1, paramString2, paramFile, paramObjectMetadata));
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, InputStream paramInputStream) {
    return appendObject(new AppendObjectRequest(paramString1, paramString2, paramInputStream));
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    return appendObject(new AppendObjectRequest(paramString1, paramString2, paramInputStream, paramObjectMetadata));
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, String paramString3) {
    try {
      byte[] arrayOfByte = paramString3.getBytes("UTF-8");
      ObjectMetadata objectMetadata = new ObjectMetadata();
      this();
      return appendObject(paramString1, paramString2, arrayOfByte, objectMetadata);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new BceClientException("Fail to get bytes.", unsupportedEncodingException);
    } 
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, String paramString3, ObjectMetadata paramObjectMetadata) {
    try {
      return appendObject(paramString1, paramString2, paramString3.getBytes("UTF-8"), paramObjectMetadata);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new BceClientException("Fail to get bytes.", unsupportedEncodingException);
    } 
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, byte[] paramArrayOfbyte) {
    return appendObject(paramString1, paramString2, paramArrayOfbyte, new ObjectMetadata());
  }
  
  public AppendObjectResponse appendObject(String paramString1, String paramString2, byte[] paramArrayOfbyte, ObjectMetadata paramObjectMetadata) {
    CheckUtils.isNotNull(paramObjectMetadata, "metadata should not be null.");
    if (paramObjectMetadata.getContentLength() == -1L)
      paramObjectMetadata.setContentLength(paramArrayOfbyte.length); 
    return appendObject(new AppendObjectRequest(paramString1, paramString2, (InputStream)RestartableInputStream.wrap(paramArrayOfbyte), paramObjectMetadata));
  }
  
  public CompleteMultipartUploadResponse completeMultipartUpload(CompleteMultipartUploadRequest paramCompleteMultipartUploadRequest) throws JSONException {
    CheckUtils.isNotNull(paramCompleteMultipartUploadRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramCompleteMultipartUploadRequest, HttpMethodName.POST);
    internalRequest.addParameter("uploadId", paramCompleteMultipartUploadRequest.getUploadId());
    ObjectMetadata objectMetadata = paramCompleteMultipartUploadRequest.getObjectMetadata();
    if (objectMetadata != null)
      populateRequestMetadata(internalRequest, objectMetadata); 
    List list = paramCompleteMultipartUploadRequest.getPartETags();
    try {
      byte[] arrayOfByte = JsonUtils.setPartETag(list).getBytes("UTF-8");
      internalRequest.addHeader("Content-Length", String.valueOf(arrayOfByte.length));
      internalRequest.addHeader("Content-Type", "application/json");
      internalRequest.setContent(RestartableInputStream.wrap(arrayOfByte));
      CompleteMultipartUploadResponse completeMultipartUploadResponse = (CompleteMultipartUploadResponse)invokeHttpClient(internalRequest, CompleteMultipartUploadResponse.class);
      completeMultipartUploadResponse.setBucketName(paramCompleteMultipartUploadRequest.getBucketName());
      return completeMultipartUploadResponse;
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new BceClientException("Fail to get UTF-8 bytes:" + unsupportedEncodingException.getMessage(), unsupportedEncodingException);
    } 
  }
  
  public CompleteMultipartUploadResponse completeMultipartUpload(String paramString1, String paramString2, String paramString3, List<PartETag> paramList) throws JSONException {
    return completeMultipartUpload(new CompleteMultipartUploadRequest(paramString1, paramString2, paramString3, paramList));
  }
  
  public CompleteMultipartUploadResponse completeMultipartUpload(String paramString1, String paramString2, String paramString3, List<PartETag> paramList, ObjectMetadata paramObjectMetadata) throws JSONException {
    return completeMultipartUpload(new CompleteMultipartUploadRequest(paramString1, paramString2, paramString3, paramList, paramObjectMetadata));
  }
  
  public CopyObjectResponse copyObject(CopyObjectRequest paramCopyObjectRequest) {
    CheckUtils.isNotNull(paramCopyObjectRequest, "request should not be null.");
    assertStringNotNullOrEmpty(paramCopyObjectRequest.getSourceKey(), "object key should not be null or empty");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramCopyObjectRequest, HttpMethodName.PUT);
    internalRequest.addHeader("x-bce-copy-source", HttpUtils.normalizePath("/" + paramCopyObjectRequest.getSourceBucketName() + "/" + paramCopyObjectRequest.getSourceKey()));
    if (paramCopyObjectRequest.getETag() != null)
      internalRequest.addHeader("x-bce-copy-source-if-match", "\"" + paramCopyObjectRequest.getETag() + "\""); 
    if (paramCopyObjectRequest.getNoneMatchETagConstraint() != null)
      internalRequest.addHeader("x-bce-copy-source-if-none-match", "\"" + paramCopyObjectRequest.getNoneMatchETagConstraint() + "\""); 
    if (paramCopyObjectRequest.getUnmodifiedSinceConstraint() != null)
      internalRequest.addHeader("x-bce-copy-source-if-unmodified-since", paramCopyObjectRequest.getUnmodifiedSinceConstraint()); 
    if (paramCopyObjectRequest.getModifiedSinceConstraint() != null)
      internalRequest.addHeader("x-bce-copy-source-if-modified-since", paramCopyObjectRequest.getModifiedSinceConstraint()); 
    if (paramCopyObjectRequest.getStorageClass() != null)
      internalRequest.addHeader("x-bce-storage-class", paramCopyObjectRequest.getStorageClass()); 
    ObjectMetadata objectMetadata = paramCopyObjectRequest.getNewObjectMetadata();
    if (objectMetadata != null) {
      internalRequest.addHeader("x-bce-metadata-directive", "replace");
      populateRequestMetadata(internalRequest, objectMetadata);
    } else {
      internalRequest.addHeader("x-bce-metadata-directive", "copy");
    } 
    setZeroContentLength(internalRequest);
    CopyObjectResponseWithExceptionInfo copyObjectResponseWithExceptionInfo = (CopyObjectResponseWithExceptionInfo)invokeHttpClient(internalRequest, CopyObjectResponseWithExceptionInfo.class);
    if (copyObjectResponseWithExceptionInfo.getETag() == null && copyObjectResponseWithExceptionInfo.getLastModified() == null && copyObjectResponseWithExceptionInfo.getMessage() != null) {
      BceServiceException bceServiceException = new BceServiceException(copyObjectResponseWithExceptionInfo.getMessage());
      bceServiceException.setErrorCode(copyObjectResponseWithExceptionInfo.getCode());
      bceServiceException.setRequestId(copyObjectResponseWithExceptionInfo.getRequestId());
      if (bceServiceException.getErrorCode() == "InternalError") {
        bceServiceException.setErrorType(BceServiceException.ErrorType.Service);
      } else {
        bceServiceException.setErrorType(BceServiceException.ErrorType.Client);
      } 
      bceServiceException.setStatusCode(500);
      throw bceServiceException;
    } 
    return (CopyObjectResponse)copyObjectResponseWithExceptionInfo;
  }
  
  public CopyObjectResponse copyObject(String paramString1, String paramString2, String paramString3, String paramString4) {
    return copyObject(new CopyObjectRequest(paramString1, paramString2, paramString3, paramString4));
  }
  
  public CreateBucketResponse createBucket(CreateBucketRequest paramCreateBucketRequest) {
    CheckUtils.isNotNull(paramCreateBucketRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramCreateBucketRequest, HttpMethodName.PUT);
    setZeroContentLength(internalRequest);
    BosResponse bosResponse = (BosResponse)invokeHttpClient(internalRequest, BosResponse.class);
    CreateBucketResponse createBucketResponse = new CreateBucketResponse();
    createBucketResponse.setName(paramCreateBucketRequest.getBucketName());
    createBucketResponse.setLocation(bosResponse.getMetadata().getLocation());
    return createBucketResponse;
  }
  
  public CreateBucketResponse createBucket(String paramString) {
    return createBucket(new CreateBucketRequest(paramString));
  }
  
  public void deleteBucket(DeleteBucketRequest paramDeleteBucketRequest) {
    CheckUtils.isNotNull(paramDeleteBucketRequest, "request should not be null.");
    invokeHttpClient(createRequest((AbstractBceRequest)paramDeleteBucketRequest, HttpMethodName.DELETE), BosResponse.class);
  }
  
  public void deleteBucket(String paramString) {
    deleteBucket(new DeleteBucketRequest(paramString));
  }
  
  public void deleteObject(DeleteObjectRequest paramDeleteObjectRequest) {
    CheckUtils.isNotNull(paramDeleteObjectRequest, "request should not be null.");
    assertStringNotNullOrEmpty(paramDeleteObjectRequest.getKey(), "object key should not be null or empty");
    invokeHttpClient(createRequest((AbstractBceRequest)paramDeleteObjectRequest, HttpMethodName.DELETE), BosResponse.class);
  }
  
  public void deleteObject(String paramString1, String paramString2) {
    deleteObject(new DeleteObjectRequest(paramString1, paramString2));
  }
  
  public boolean doesBucketExist(DoesBucketExistRequest paramDoesBucketExistRequest) {
    CheckUtils.isNotNull(paramDoesBucketExistRequest, "request should not be null.");
    try {
      invokeHttpClient(createRequest((AbstractBceRequest)paramDoesBucketExistRequest, HttpMethodName.HEAD), BosResponse.class);
      return true;
    } catch (BceServiceException bceServiceException) {
      if (bceServiceException.getStatusCode() == 403)
        return true; 
      if (bceServiceException.getStatusCode() == 404)
        return false; 
      throw bceServiceException;
    } 
  }
  
  public boolean doesBucketExist(String paramString) {
    return doesBucketExist(new DoesBucketExistRequest(paramString));
  }
  
  public URL generatePresignedUrl(GeneratePresignedUrlRequest paramGeneratePresignedUrlRequest) {
    CheckUtils.isNotNull(paramGeneratePresignedUrlRequest, "The request parameter must be specified when generating a pre-signed URL");
    InternalRequest internalRequest = new InternalRequest(HttpMethodName.valueOf(paramGeneratePresignedUrlRequest.getMethod().toString()), HttpUtils.appendUri(getEndpoint(), new String[] { "v1", paramGeneratePresignedUrlRequest.getBucketName(), paramGeneratePresignedUrlRequest.getKey() }));
    internalRequest.setCredentials(paramGeneratePresignedUrlRequest.getRequestCredentials());
    SignOptions signOptions = new SignOptions();
    if (paramGeneratePresignedUrlRequest.getExpiration() != -1) {
      signOptions.setExpirationInSeconds(paramGeneratePresignedUrlRequest.getExpiration());
      new DateUtils();
      internalRequest.addHeader("Expires", DateUtils.rfc822DateFormat(new Date(System.currentTimeMillis() + (paramGeneratePresignedUrlRequest.getExpiration() * 1000))));
    } else {
      new DateUtils();
      internalRequest.addHeader("Expires", DateUtils.rfc822DateFormat(new Date(System.currentTimeMillis() + 1800000L)));
    } 
    for (Map.Entry entry : paramGeneratePresignedUrlRequest.getRequestHeaders().entrySet()) {
      if (entry.getValue() == null) {
        internalRequest.addHeader((String)entry.getKey(), "");
        continue;
      } 
      internalRequest.addHeader((String)entry.getKey(), (String)entry.getValue());
    } 
    for (Map.Entry entry : paramGeneratePresignedUrlRequest.getRequestParameters().entrySet()) {
      if (entry.getValue() == null) {
        internalRequest.addParameter((String)entry.getKey(), "");
        continue;
      } 
      internalRequest.addParameter((String)entry.getKey(), (String)entry.getValue());
    } 
    if (paramGeneratePresignedUrlRequest.getContentType() != null)
      internalRequest.addHeader("Content-Type", paramGeneratePresignedUrlRequest.getContentType()); 
    if (paramGeneratePresignedUrlRequest.getContentMd5() != null)
      internalRequest.addHeader("Content-MD5", paramGeneratePresignedUrlRequest.getContentMd5()); 
    addResponseHeaderParameters(internalRequest, paramGeneratePresignedUrlRequest.getResponseHeaders());
    (new BceV1Signer()).sign(internalRequest, this.config.getCredentials(), signOptions);
    return convertRequestToUrl(internalRequest);
  }
  
  public URL generatePresignedUrl(String paramString1, String paramString2, int paramInt) {
    return generatePresignedUrl(paramString1, paramString2, paramInt, HttpMethodName.GET);
  }
  
  public URL generatePresignedUrl(String paramString1, String paramString2, int paramInt, HttpMethodName paramHttpMethodName) {
    GeneratePresignedUrlRequest generatePresignedUrlRequest = new GeneratePresignedUrlRequest(paramString1, paramString2, paramHttpMethodName);
    generatePresignedUrlRequest.setExpiration(paramInt);
    return generatePresignedUrl(generatePresignedUrlRequest);
  }
  
  public User getBosAccountOwner() {
    return getBosAccountOwner(new GetBosAccountOwnerRequest());
  }
  
  public User getBosAccountOwner(GetBosAccountOwnerRequest paramGetBosAccountOwnerRequest) {
    CheckUtils.isNotNull(paramGetBosAccountOwnerRequest, "request should not be null.");
    return ((ListBucketsResponse)invokeHttpClient(createRequest((AbstractBceRequest)paramGetBosAccountOwnerRequest, HttpMethodName.GET), ListBucketsResponse.class)).getOwner();
  }
  
  public GetBucketAclResponse getBucketAcl(GetBucketAclRequest paramGetBucketAclRequest) {
    CheckUtils.isNotNull(paramGetBucketAclRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramGetBucketAclRequest, HttpMethodName.GET);
    internalRequest.addParameter("acl", null);
    GetBucketAclResponse getBucketAclResponse = (GetBucketAclResponse)invokeHttpClient(internalRequest, GetBucketAclResponse.class);
    if (getBucketAclResponse.getVersion() <= 1)
      return getBucketAclResponse; 
    throw new BceClientException("Unsupported acl version.");
  }
  
  public GetBucketAclResponse getBucketAcl(String paramString) {
    return getBucketAcl(new GetBucketAclRequest(paramString));
  }
  
  public GetBucketLocationResponse getBucketLocation(GetBucketLocationRequest paramGetBucketLocationRequest) {
    CheckUtils.isNotNull(paramGetBucketLocationRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramGetBucketLocationRequest, HttpMethodName.GET);
    internalRequest.addParameter("location", null);
    return (GetBucketLocationResponse)invokeHttpClient(internalRequest, GetBucketLocationResponse.class);
  }
  
  public GetBucketLocationResponse getBucketLocation(String paramString) {
    return getBucketLocation(new GetBucketLocationRequest(paramString));
  }
  
  public BosObject getObject(GetObjectRequest paramGetObjectRequest) {
    CheckUtils.isNotNull(paramGetObjectRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramGetObjectRequest, HttpMethodName.GET);
    long[] arrayOfLong = paramGetObjectRequest.getRange();
    if (arrayOfLong != null)
      internalRequest.addHeader("Range", "bytes=" + arrayOfLong[0] + "-" + arrayOfLong[1]); 
    BosObject bosObject = ((GetObjectResponse)invokeHttpClient(internalRequest, GetObjectResponse.class)).getObject();
    bosObject.setBucketName(paramGetObjectRequest.getBucketName());
    bosObject.setKey(paramGetObjectRequest.getKey());
    return bosObject;
  }
  
  public BosObject getObject(String paramString1, String paramString2) {
    return getObject(new GetObjectRequest(paramString1, paramString2));
  }
  
  public ObjectMetadata getObject(GetObjectRequest paramGetObjectRequest, File paramFile) {
    boolean bool;
    CheckUtils.isNotNull(paramGetObjectRequest, "request should not be null.");
    CheckUtils.isNotNull(paramFile, "destinationFile should not be null.");
    BosObject bosObject = getObject(paramGetObjectRequest);
    if (paramGetObjectRequest.getRange() == null) {
      bool = true;
    } else {
      bool = false;
    } 
    downloadObjectToFile(bosObject, paramFile, bool);
    return bosObject.getObjectMetadata();
  }
  
  public ObjectMetadata getObject(String paramString1, String paramString2, File paramFile) {
    return getObject(new GetObjectRequest(paramString1, paramString2), paramFile);
  }
  
  public byte[] getObjectContent(GetObjectRequest paramGetObjectRequest) {
    Exception exception;
    BosObjectInputStream bosObjectInputStream = getObject(paramGetObjectRequest).getObjectContent();
    try {
      byte[] arrayOfByte = ConvertUtils.inputStreamToByte(bosObjectInputStream);
      try {
        bosObjectInputStream.close();
      } catch (IOException iOException) {}
    } catch (IOException null) {
      try {
        iOException.close();
      } catch (IOException iOException1) {}
      BceClientException bceClientException = new BceClientException();
      StringBuilder stringBuilder = new StringBuilder();
      this("Fail read object content:");
      this(stringBuilder.append(exception.getMessage()).toString(), exception);
      throw bceClientException;
    } finally {}
    try {
      iOException.close();
    } catch (IOException iOException1) {}
    throw exception;
  }
  
  public byte[] getObjectContent(String paramString1, String paramString2) {
    return getObjectContent(new GetObjectRequest(paramString1, paramString2));
  }
  
  public ObjectMetadata getObjectMetadata(GetObjectMetadataRequest paramGetObjectMetadataRequest) {
    CheckUtils.isNotNull(paramGetObjectMetadataRequest, "request should not be null.");
    return ((GetObjectResponse)invokeHttpClient(createRequest((AbstractBceRequest)paramGetObjectMetadataRequest, HttpMethodName.HEAD), GetObjectResponse.class)).getObject().getObjectMetadata();
  }
  
  public ObjectMetadata getObjectMetadata(String paramString1, String paramString2) {
    return getObjectMetadata(new GetObjectMetadataRequest(paramString1, paramString2));
  }
  
  public InitiateMultipartUploadResponse initiateMultipartUpload(InitiateMultipartUploadRequest paramInitiateMultipartUploadRequest) {
    CheckUtils.isNotNull(paramInitiateMultipartUploadRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramInitiateMultipartUploadRequest, HttpMethodName.POST);
    internalRequest.addParameter("uploads", null);
    if (paramInitiateMultipartUploadRequest.getStorageClass() != null)
      internalRequest.addHeader("x-bce-storage-class", paramInitiateMultipartUploadRequest.getStorageClass()); 
    setZeroContentLength(internalRequest);
    if (paramInitiateMultipartUploadRequest.getObjectMetadata() != null)
      populateRequestMetadata(internalRequest, paramInitiateMultipartUploadRequest.getObjectMetadata()); 
    return (InitiateMultipartUploadResponse)invokeHttpClient(internalRequest, InitiateMultipartUploadResponse.class);
  }
  
  public InitiateMultipartUploadResponse initiateMultipartUpload(String paramString1, String paramString2) {
    return initiateMultipartUpload(new InitiateMultipartUploadRequest(paramString1, paramString2));
  }
  
  public ListBucketsResponse listBuckets() {
    return listBuckets(new ListBucketsRequest());
  }
  
  public ListBucketsResponse listBuckets(ListBucketsRequest paramListBucketsRequest) {
    CheckUtils.isNotNull(paramListBucketsRequest, "request should not be null.");
    return (ListBucketsResponse)invokeHttpClient(createRequest((AbstractBceRequest)paramListBucketsRequest, HttpMethodName.GET), ListBucketsResponse.class);
  }
  
  public ListMultipartUploadsResponse listMultipartUploads(ListMultipartUploadsRequest paramListMultipartUploadsRequest) {
    CheckUtils.isNotNull(paramListMultipartUploadsRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramListMultipartUploadsRequest, HttpMethodName.GET);
    internalRequest.addParameter("uploads", null);
    String str = paramListMultipartUploadsRequest.getKeyMarker();
    if (str != null)
      internalRequest.addParameter("keyMarker", str); 
    int i = paramListMultipartUploadsRequest.getMaxUploads();
    if (i >= 0)
      internalRequest.addParameter("maxUploads", String.valueOf(i)); 
    str = paramListMultipartUploadsRequest.getDelimiter();
    if (str != null)
      internalRequest.addParameter("delimiter", str); 
    str = paramListMultipartUploadsRequest.getPrefix();
    if (str != null)
      internalRequest.addParameter("prefix", str); 
    ListMultipartUploadsResponse listMultipartUploadsResponse = (ListMultipartUploadsResponse)invokeHttpClient(internalRequest, ListMultipartUploadsResponse.class);
    listMultipartUploadsResponse.setBucketName(paramListMultipartUploadsRequest.getBucketName());
    return listMultipartUploadsResponse;
  }
  
  public ListMultipartUploadsResponse listMultipartUploads(String paramString) {
    return listMultipartUploads(new ListMultipartUploadsRequest(paramString));
  }
  
  public ListObjectsResponse listNextBatchOfObjects(ListObjectsResponse paramListObjectsResponse) {
    CheckUtils.isNotNull(paramListObjectsResponse, "previousResponse should not be null.");
    if (!paramListObjectsResponse.isTruncated()) {
      ListObjectsResponse listObjectsResponse = new ListObjectsResponse();
      listObjectsResponse.setBucketName(paramListObjectsResponse.getBucketName());
      listObjectsResponse.setDelimiter(paramListObjectsResponse.getDelimiter());
      listObjectsResponse.setMarker(paramListObjectsResponse.getNextMarker());
      listObjectsResponse.setMaxKeys(paramListObjectsResponse.getMaxKeys());
      listObjectsResponse.setPrefix(paramListObjectsResponse.getPrefix());
      listObjectsResponse.setTruncated(false);
      return listObjectsResponse;
    } 
    return listObjects((new ListObjectsRequest(paramListObjectsResponse.getBucketName())).withPrefix(paramListObjectsResponse.getPrefix()).withMarker(paramListObjectsResponse.getNextMarker()).withDelimiter(paramListObjectsResponse.getDelimiter()).withMaxKeys(paramListObjectsResponse.getMaxKeys()));
  }
  
  public ListObjectsResponse listObjects(ListObjectsRequest paramListObjectsRequest) {
    CheckUtils.isNotNull(paramListObjectsRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramListObjectsRequest, HttpMethodName.GET);
    if (paramListObjectsRequest.getPrefix() != null)
      internalRequest.addParameter("prefix", paramListObjectsRequest.getPrefix()); 
    if (paramListObjectsRequest.getMarker() != null)
      internalRequest.addParameter("marker", paramListObjectsRequest.getMarker()); 
    if (paramListObjectsRequest.getDelimiter() != null)
      internalRequest.addParameter("delimiter", paramListObjectsRequest.getDelimiter()); 
    if (paramListObjectsRequest.getMaxKeys() >= 0)
      internalRequest.addParameter("maxKeys", String.valueOf(paramListObjectsRequest.getMaxKeys())); 
    ListObjectsResponse listObjectsResponse = (ListObjectsResponse)invokeHttpClient(internalRequest, ListObjectsResponse.class);
    listObjectsResponse.setBucketName(paramListObjectsRequest.getBucketName());
    Iterator<BosObjectSummary> iterator = listObjectsResponse.getContents().iterator();
    while (iterator.hasNext())
      ((BosObjectSummary)iterator.next()).setBucketName(paramListObjectsRequest.getBucketName()); 
    return listObjectsResponse;
  }
  
  public ListObjectsResponse listObjects(String paramString) {
    return listObjects(new ListObjectsRequest(paramString));
  }
  
  public ListObjectsResponse listObjects(String paramString1, String paramString2) {
    return listObjects(new ListObjectsRequest(paramString1, paramString2));
  }
  
  public ListPartsResponse listParts(ListPartsRequest paramListPartsRequest) {
    CheckUtils.isNotNull(paramListPartsRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramListPartsRequest, HttpMethodName.GET);
    internalRequest.addParameter("uploadId", paramListPartsRequest.getUploadId());
    int i = paramListPartsRequest.getMaxParts();
    if (i >= 0)
      internalRequest.addParameter("maxParts", String.valueOf(i)); 
    internalRequest.addParameter("partNumberMarker", String.valueOf(paramListPartsRequest.getPartNumberMarker()));
    ListPartsResponse listPartsResponse = (ListPartsResponse)invokeHttpClient(internalRequest, ListPartsResponse.class);
    listPartsResponse.setBucketName(paramListPartsRequest.getBucketName());
    return listPartsResponse;
  }
  
  public ListPartsResponse listParts(String paramString1, String paramString2, String paramString3) {
    return listParts(new ListPartsRequest(paramString1, paramString2, paramString3));
  }
  
  public PutObjectResponse putObject(PutObjectRequest paramPutObjectRequest) {
    return putObject(paramPutObjectRequest, (BceProgressCallback)null);
  }
  
  public PutObjectResponse putObject(PutObjectRequest paramPutObjectRequest, BceProgressCallback paramBceProgressCallback) {
    CheckUtils.isNotNull(paramPutObjectRequest, "request should not be null.");
    assertStringNotNullOrEmpty(paramPutObjectRequest.getKey(), "object key should not be null or empty");
    BosResponse bosResponse = uploadObject(paramPutObjectRequest, createRequest((AbstractBceRequest)paramPutObjectRequest, HttpMethodName.PUT), paramBceProgressCallback);
    PutObjectResponse putObjectResponse = new PutObjectResponse();
    putObjectResponse.setETag(bosResponse.getMetadata().getETag());
    return putObjectResponse;
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, File paramFile) {
    return putObject(new PutObjectRequest(paramString1, paramString2, paramFile));
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, File paramFile, ObjectMetadata paramObjectMetadata) {
    return putObject(new PutObjectRequest(paramString1, paramString2, paramFile, paramObjectMetadata));
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, InputStream paramInputStream) {
    return putObject(new PutObjectRequest(paramString1, paramString2, paramInputStream));
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    return putObject(new PutObjectRequest(paramString1, paramString2, paramInputStream, paramObjectMetadata));
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, String paramString3) {
    try {
      byte[] arrayOfByte = paramString3.getBytes("UTF-8");
      ObjectMetadata objectMetadata = new ObjectMetadata();
      this();
      return putObject(paramString1, paramString2, arrayOfByte, objectMetadata);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new BceClientException("Fail to get bytes:" + unsupportedEncodingException.getMessage(), unsupportedEncodingException);
    } 
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, String paramString3, ObjectMetadata paramObjectMetadata) {
    try {
      return putObject(paramString1, paramString2, paramString3.getBytes("UTF-8"), paramObjectMetadata);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new BceClientException("Fail to get bytes:" + unsupportedEncodingException.getMessage(), unsupportedEncodingException);
    } 
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, byte[] paramArrayOfbyte) {
    return putObject(paramString1, paramString2, paramArrayOfbyte, new ObjectMetadata());
  }
  
  public PutObjectResponse putObject(String paramString1, String paramString2, byte[] paramArrayOfbyte, ObjectMetadata paramObjectMetadata) {
    if (paramObjectMetadata.getContentLength() == -1L)
      paramObjectMetadata.setContentLength(paramArrayOfbyte.length); 
    return putObject(new PutObjectRequest(paramString1, paramString2, (InputStream)RestartableInputStream.wrap(paramArrayOfbyte), paramObjectMetadata));
  }
  
  public void setBucketAcl(SetBucketAclRequest paramSetBucketAclRequest) throws JSONException {
    CheckUtils.isNotNull(paramSetBucketAclRequest, "request should not be null.");
    InternalRequest internalRequest = createRequest((AbstractBceRequest)paramSetBucketAclRequest, HttpMethodName.PUT);
    internalRequest.addParameter("acl", null);
    if (paramSetBucketAclRequest.getCannedAcl() != null) {
      internalRequest.addHeader("x-bce-acl", paramSetBucketAclRequest.getCannedAcl().toString());
      setZeroContentLength(internalRequest);
    } else if (paramSetBucketAclRequest.getAccessControlList() != null) {
      List list = paramSetBucketAclRequest.getAccessControlList();
      try {
        byte[] arrayOfByte = JsonUtils.setAclJson(list).getBytes("UTF-8");
        internalRequest.addHeader("Content-Length", String.valueOf(arrayOfByte.length));
        internalRequest.addHeader("Content-Type", "application/json");
        internalRequest.setContent(RestartableInputStream.wrap(arrayOfByte));
      } catch (UnsupportedEncodingException unsupportedEncodingException) {
        throw new BceClientException("Fail to get UTF-8 bytes:" + unsupportedEncodingException.getMessage(), unsupportedEncodingException);
      } 
    } else {
      CheckUtils.isNotNull(null, "request.acl should not be null.");
    } 
    invokeHttpClient(internalRequest, BosResponse.class);
  }
  
  public void setBucketAcl(String paramString, CannedAccessControlList paramCannedAccessControlList) throws JSONException {
    setBucketAcl(new SetBucketAclRequest(paramString, paramCannedAccessControlList));
  }
  
  public UploadPartResponse uploadPart(UploadPartRequest paramUploadPartRequest) {
    return uploadPart(paramUploadPartRequest, (BceProgressCallback)null);
  }
  
  public UploadPartResponse uploadPart(UploadPartRequest paramUploadPartRequest, BceProgressCallback paramBceProgressCallback) {
    // Byte code:
    //   0: aload_1
    //   1: ldc_w 'request should not be null.'
    //   4: invokestatic isNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   7: aload_1
    //   8: invokevirtual getPartSize : ()J
    //   11: invokestatic valueOf : (J)Ljava/lang/Long;
    //   14: ldc_w 'partSize should not be null'
    //   17: invokestatic isNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   20: aload_1
    //   21: invokevirtual getPartNumber : ()I
    //   24: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   27: ldc_w 'partNumber should not be null'
    //   30: invokestatic isNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   33: aload_1
    //   34: invokevirtual getPartSize : ()J
    //   37: ldc2_w 5368709120
    //   40: lcmp
    //   41: ifgt -> 312
    //   44: aload_0
    //   45: aload_1
    //   46: getstatic com/baidubce/http/HttpMethodName.PUT : Lcom/baidubce/http/HttpMethodName;
    //   49: invokespecial createRequest : (Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    //   52: astore #5
    //   54: aload #5
    //   56: ldc_w 'uploadId'
    //   59: aload_1
    //   60: invokevirtual getUploadId : ()Ljava/lang/String;
    //   63: invokevirtual addParameter : (Ljava/lang/String;Ljava/lang/String;)V
    //   66: aload #5
    //   68: ldc_w 'partNumber'
    //   71: aload_1
    //   72: invokevirtual getPartNumber : ()I
    //   75: invokestatic valueOf : (I)Ljava/lang/String;
    //   78: invokevirtual addParameter : (Ljava/lang/String;Ljava/lang/String;)V
    //   81: aload #5
    //   83: ldc_w 'Content-Length'
    //   86: aload_1
    //   87: invokevirtual getPartSize : ()J
    //   90: invokestatic valueOf : (J)Ljava/lang/String;
    //   93: invokevirtual addHeader : (Ljava/lang/String;Ljava/lang/String;)V
    //   96: aload_1
    //   97: invokevirtual getInputStream : ()Ljava/io/InputStream;
    //   100: astore_3
    //   101: aload_1
    //   102: invokevirtual getMd5Digest : ()Ljava/lang/String;
    //   105: ifnonnull -> 135
    //   108: new com/baidubce/util/MD5DigestCalculatingInputStream
    //   111: astore #4
    //   113: aload #4
    //   115: aload_3
    //   116: invokespecial <init> : (Ljava/io/InputStream;)V
    //   119: aload #4
    //   121: astore_3
    //   122: goto -> 138
    //   125: astore #4
    //   127: ldc_w 'Unable to verify data integrity.'
    //   130: aload #4
    //   132: invokestatic error : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   135: aconst_null
    //   136: astore #4
    //   138: aload #5
    //   140: aload_0
    //   141: aload_3
    //   142: aload_1
    //   143: invokevirtual getPartSize : ()J
    //   146: invokestatic valueOf : (J)Ljava/lang/Long;
    //   149: invokespecial wrapRestartableInputStream : (Ljava/io/InputStream;Ljava/lang/Long;)Lcom/baidubce/internal/RestartableInputStream;
    //   152: invokevirtual setContent : (Lcom/baidubce/internal/RestartableInputStream;)V
    //   155: aload_0
    //   156: aload #5
    //   158: ldc_w com/baidubce/services/bos/model/BosResponse
    //   161: aload_2
    //   162: invokevirtual invokeHttpClient : (Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    //   165: checkcast com/baidubce/services/bos/model/BosResponse
    //   168: astore_2
    //   169: aload #4
    //   171: ifnull -> 259
    //   174: aload #4
    //   176: invokevirtual getMd5Digest : ()[B
    //   179: astore #4
    //   181: aload_2
    //   182: invokevirtual getMetadata : ()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    //   185: invokevirtual getETag : ()Ljava/lang/String;
    //   188: invokevirtual toCharArray : ()[C
    //   191: invokestatic decodeHex : ([C)[B
    //   194: astore #5
    //   196: aload #4
    //   198: aload #5
    //   200: invokestatic equals : ([B[B)Z
    //   203: ifeq -> 209
    //   206: goto -> 259
    //   209: new com/baidubce/BceClientException
    //   212: astore_1
    //   213: aload_1
    //   214: ldc_w 'Unable to verify integrity of data upload.  Client calculated content hash didn't match hash calculated by Baidu BOS.  You may need to delete the data stored in Baidu BOS.'
    //   217: invokespecial <init> : (Ljava/lang/String;)V
    //   220: aload_1
    //   221: athrow
    //   222: astore #4
    //   224: new com/baidubce/BceClientException
    //   227: astore_2
    //   228: new java/lang/StringBuilder
    //   231: astore_1
    //   232: aload_1
    //   233: ldc_w 'Unable to verify integrity of data upload:'
    //   236: invokespecial <init> : (Ljava/lang/String;)V
    //   239: aload_2
    //   240: aload_1
    //   241: aload #4
    //   243: invokevirtual getMessage : ()Ljava/lang/String;
    //   246: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   249: invokevirtual toString : ()Ljava/lang/String;
    //   252: aload #4
    //   254: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   257: aload_2
    //   258: athrow
    //   259: new com/baidubce/services/bos/model/UploadPartResponse
    //   262: astore #4
    //   264: aload #4
    //   266: invokespecial <init> : ()V
    //   269: aload #4
    //   271: aload_2
    //   272: invokevirtual getMetadata : ()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    //   275: invokevirtual getETag : ()Ljava/lang/String;
    //   278: invokevirtual setETag : (Ljava/lang/String;)V
    //   281: aload #4
    //   283: aload_1
    //   284: invokevirtual getPartNumber : ()I
    //   287: invokevirtual setPartNumber : (I)V
    //   290: aload_3
    //   291: ifnull -> 298
    //   294: aload_3
    //   295: invokevirtual close : ()V
    //   298: aload #4
    //   300: areturn
    //   301: astore_1
    //   302: aload_3
    //   303: ifnull -> 310
    //   306: aload_3
    //   307: invokevirtual close : ()V
    //   310: aload_1
    //   311: athrow
    //   312: new com/baidubce/BceClientException
    //   315: dup
    //   316: new java/lang/StringBuilder
    //   319: dup
    //   320: ldc_w 'PartNumber '
    //   323: invokespecial <init> : (Ljava/lang/String;)V
    //   326: aload_1
    //   327: invokevirtual getPartNumber : ()I
    //   330: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   333: ldc_w ' : Part Size should not be more than 5GB.'
    //   336: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   339: invokevirtual toString : ()Ljava/lang/String;
    //   342: invokespecial <init> : (Ljava/lang/String;)V
    //   345: athrow
    //   346: astore_1
    //   347: goto -> 298
    //   350: astore_2
    //   351: goto -> 310
    // Exception table:
    //   from	to	target	type
    //   108	119	125	java/security/NoSuchAlgorithmException
    //   138	169	301	finally
    //   174	181	301	finally
    //   181	196	222	java/lang/Exception
    //   181	196	301	finally
    //   196	206	301	finally
    //   209	222	301	finally
    //   224	259	301	finally
    //   259	290	301	finally
    //   294	298	346	java/lang/Exception
    //   306	310	350	java/lang/Exception
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\BosClient.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */