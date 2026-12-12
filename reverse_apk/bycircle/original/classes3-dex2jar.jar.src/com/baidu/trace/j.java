package com.baidu.trace;

import android.os.Handler;
import android.text.TextUtils;
import android.util.Base64;
import com.baidu.trace.api.bos.BosGeneratePresignedUrlRequest;
import com.baidu.trace.api.bos.BosGeneratePresignedUrlResponse;
import com.baidu.trace.api.bos.BosGetObjectResponse;
import com.baidu.trace.api.bos.BosObjectRequest;
import com.baidu.trace.api.bos.BosObjectResponse;
import com.baidu.trace.api.bos.BosObjectType;
import com.baidu.trace.api.bos.BosPutObjectRequest;
import com.baidu.trace.api.bos.BosPutObjectResponse;
import com.baidu.trace.api.bos.ImageProcessCommand;
import com.baidu.trace.api.bos.ImageWatermarkCommand;
import com.baidu.trace.api.bos.OnBosListener;
import com.baidu.trace.api.bos.TextWatermarkCommand;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.BaseResponse;
import com.baidubce.Protocol;
import com.baidubce.auth.BceCredentials;
import com.baidubce.auth.DefaultBceSessionCredentials;
import com.baidubce.services.bos.BosClient;
import com.baidubce.services.bos.BosClientConfiguration;
import com.baidubce.services.bos.BosObjectInputStream;
import com.baidubce.services.bos.model.BosObject;
import com.baidubce.services.bos.model.ObjectMetadata;
import com.baidubce.services.bos.model.PutObjectResponse;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import org.json.JSONException;
import org.json.JSONObject;

public final class j {
  private static BosClient a;
  
  private static boolean b = false;
  
  protected static String a(BosGeneratePresignedUrlRequest paramBosGeneratePresignedUrlRequest) {
    StringBuffer stringBuffer = new StringBuffer();
    ImageProcessCommand imageProcessCommand = paramBosGeneratePresignedUrlRequest.getImageProcessCommand();
    ImageWatermarkCommand imageWatermarkCommand = paramBosGeneratePresignedUrlRequest.getImageWatermarkCommand();
    TextWatermarkCommand textWatermarkCommand = paramBosGeneratePresignedUrlRequest.getTextWatermarkCommand();
    if (imageProcessCommand != null) {
      if (g.a(imageProcessCommand.getScale(), 0, 2)) {
        int i = imageProcessCommand.getScale();
        stringBuffer.append("s_" + i).append(",");
      } 
      if (g.a(imageProcessCommand.getMaxWidth(), 1, 4096)) {
        int i = imageProcessCommand.getMaxWidth();
        stringBuffer.append("w_" + i).append(",");
      } 
      if (g.a(imageProcessCommand.getMaxHeight(), 1, 4096)) {
        int i = imageProcessCommand.getMaxHeight();
        stringBuffer.append("h_" + i).append(",");
      } 
      if (g.a(imageProcessCommand.getQuality(), 1, 100)) {
        int i = imageProcessCommand.getQuality();
        stringBuffer.append("q_" + i).append(",");
      } 
      if (imageProcessCommand.getFormat() != null) {
        String str = imageProcessCommand.getFormat().name();
        stringBuffer.append("f_" + str).append(",");
      } 
      if (g.a(imageProcessCommand.getAngle(), -360, 360)) {
        int i = imageProcessCommand.getAngle();
        stringBuffer.append("a_" + i).append(",");
      } 
      if (imageProcessCommand.getDisplay() != null) {
        String str = imageProcessCommand.getDisplay().name();
        stringBuffer.append("d_" + str).append(",");
      } 
      stringBuffer.append("l_").append(imageProcessCommand.isLimit());
      stringBuffer.append("|");
      if (g.a(imageProcessCommand.getOffsetX(), 0, 4096))
        stringBuffer.append("x_").append(imageProcessCommand.getOffsetX()).append(","); 
      if (g.a(imageProcessCommand.getOffsetY(), 0, 4096))
        stringBuffer.append("y_").append(imageProcessCommand.getOffsetY()).append(","); 
      if (g.a(imageProcessCommand.getCropWidth(), 1, 4096))
        stringBuffer.append("w_").append(imageProcessCommand.getCropWidth()).append(","); 
      if (g.a(imageProcessCommand.getCropHeight(), 1, 4096))
        stringBuffer.append("h_").append(imageProcessCommand.getCropHeight()).append(","); 
      stringBuffer.append("c_").append(imageProcessCommand.isCrop());
    } 
    if (imageWatermarkCommand != null) {
      if (!TextUtils.isEmpty(stringBuffer.toString()))
        stringBuffer.append("|"); 
      if (!TextUtils.isEmpty(imageWatermarkCommand.getObjectKey()))
        stringBuffer.append("k_").append(imageWatermarkCommand.getObjectKey()).append(","); 
      if (g.a(imageWatermarkCommand.getGravity(), 1, 9))
        stringBuffer.append("g_").append(imageWatermarkCommand.getGravity()).append(","); 
      if (g.a(imageWatermarkCommand.getGravityX(), -4096, 4096))
        stringBuffer.append("x_").append(imageWatermarkCommand.getGravityX()).append(","); 
      if (g.a(imageWatermarkCommand.getGravityY(), -4096, 4096))
        stringBuffer.append("y_").append(imageWatermarkCommand.getGravityY()).append(","); 
      if (g.a(imageWatermarkCommand.getAngle(), -360, 360))
        stringBuffer.append("a_").append(imageWatermarkCommand.getAngle()).append(","); 
      if (g.a(imageWatermarkCommand.getOpacity(), 1, 100))
        stringBuffer.append("o_").append(imageWatermarkCommand.getOpacity()).append(","); 
      stringBuffer.append("wm_1");
    } 
    if (textWatermarkCommand != null) {
      if (!TextUtils.isEmpty(stringBuffer.toString()))
        stringBuffer.append("|"); 
      if (!TextUtils.isEmpty(textWatermarkCommand.getText()))
        stringBuffer.append("t_").append(textWatermarkCommand.getText()).append(","); 
      if (g.a(textWatermarkCommand.getGravity(), 1, 9))
        stringBuffer.append("g_").append(textWatermarkCommand.getGravity()).append(","); 
      if (g.a(textWatermarkCommand.getGravityX(), -4096, 4096))
        stringBuffer.append("x_").append(textWatermarkCommand.getGravityX()).append(","); 
      if (g.a(textWatermarkCommand.getGravityY(), -4096, 4096))
        stringBuffer.append("y_").append(textWatermarkCommand.getGravityY()).append(","); 
      if (g.a(textWatermarkCommand.getAngle(), -360, 360))
        stringBuffer.append("a_").append(textWatermarkCommand.getAngle()).append(","); 
      if (g.a(textWatermarkCommand.getFontSize(), 1, 1024))
        stringBuffer.append("sz_").append(textWatermarkCommand.getFontSize()).append(","); 
      if (!TextUtils.isEmpty(textWatermarkCommand.getFontColor()))
        stringBuffer.append("fc_").append(textWatermarkCommand.getFontColor()).append(","); 
      if (textWatermarkCommand.getFontFamily() != null)
        stringBuffer.append("ff_").append(Base64.encodeToString(textWatermarkCommand.getFontFamily().name().getBytes(), 2)).append(","); 
      if (textWatermarkCommand.getFontStyle() != null)
        stringBuffer.append("fs_").append(textWatermarkCommand.getFontStyle().name()).append(","); 
      stringBuffer.append("wm_2");
    } 
    return stringBuffer.toString();
  }
  
  protected static void a() {
    BosClientConfiguration bosClientConfiguration = new BosClientConfiguration();
    bosClientConfiguration.setCredentials((BceCredentials)new DefaultBceSessionCredentials(h.a, h.c, h.d));
    bosClientConfiguration.setEndpoint("gz.bcebos.com");
    bosClientConfiguration.setProtocol(Protocol.HTTPS);
    a = new BosClient(bosClientConfiguration);
    b = true;
  }
  
  private static void a(int paramInt, BosObjectResponse paramBosObjectResponse, OnBosListener paramOnBosListener, Handler paramHandler) {
    paramHandler.post(new m(paramInt, paramOnBosListener, paramBosObjectResponse));
  }
  
  private static void a(int paramInt, String paramString, BosObjectRequest paramBosObjectRequest, BosObjectResponse paramBosObjectResponse, OnBosListener paramOnBosListener, Handler paramHandler) {
    // Byte code:
    //   0: getstatic com/baidu/trace/j.a : Lcom/baidubce/services/bos/BosClient;
    //   3: ifnonnull -> 49
    //   6: aload_3
    //   7: sipush #16000
    //   10: invokevirtual setStatus : (I)V
    //   13: aload_3
    //   14: ldc_w '存储服务未初始化'
    //   17: invokevirtual setMessage : (Ljava/lang/String;)V
    //   20: iload_0
    //   21: aload_3
    //   22: aload #4
    //   24: aload #5
    //   26: invokestatic a : (ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    //   29: iconst_0
    //   30: putstatic com/baidu/trace/j.b : Z
    //   33: invokestatic a : ()Lcom/baidu/trace/bm;
    //   36: invokevirtual b : ()Z
    //   39: ifne -> 48
    //   42: getstatic com/baidu/trace/LBSTraceClient.a : Lcom/baidu/trace/LBSTraceClient;
    //   45: invokevirtual a : ()V
    //   48: return
    //   49: getstatic com/baidu/trace/j.b : Z
    //   52: istore #9
    //   54: sipush #14001
    //   57: istore #6
    //   59: iload #9
    //   61: ifne -> 88
    //   64: aload_3
    //   65: sipush #14001
    //   68: invokevirtual setStatus : (I)V
    //   71: aload_3
    //   72: ldc_w '请求失败'
    //   75: invokevirtual setMessage : (Ljava/lang/String;)V
    //   78: iload_0
    //   79: aload_3
    //   80: aload #4
    //   82: aload #5
    //   84: invokestatic a : (ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    //   87: return
    //   88: getstatic com/baidu/trace/h.b : J
    //   91: lstore #7
    //   93: iload_0
    //   94: iconst_1
    //   95: if_icmpeq -> 120
    //   98: iload_0
    //   99: iconst_2
    //   100: if_icmpeq -> 106
    //   103: goto -> 119
    //   106: aload_1
    //   107: aload_2
    //   108: aload_3
    //   109: checkcast com/baidu/trace/api/bos/BosGetObjectResponse
    //   112: aload #4
    //   114: aload #5
    //   116: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/api/bos/BosObjectRequest;Lcom/baidu/trace/api/bos/BosGetObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    //   119: return
    //   120: aload_1
    //   121: aload_2
    //   122: checkcast com/baidu/trace/api/bos/BosPutObjectRequest
    //   125: aload_3
    //   126: checkcast com/baidu/trace/api/bos/BosPutObjectResponse
    //   129: aload #4
    //   131: aload #5
    //   133: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/api/bos/BosPutObjectRequest;Lcom/baidu/trace/api/bos/BosPutObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    //   136: return
    //   137: astore_2
    //   138: ldc com/baidu/trace/j
    //   140: monitorenter
    //   141: sipush #400
    //   144: aload_2
    //   145: invokevirtual getStatusCode : ()I
    //   148: if_icmpne -> 185
    //   151: getstatic com/baidu/trace/j.b : Z
    //   154: ifeq -> 185
    //   157: lload #7
    //   159: getstatic com/baidu/trace/h.b : J
    //   162: lcmp
    //   163: ifne -> 185
    //   166: iconst_0
    //   167: putstatic com/baidu/trace/j.b : Z
    //   170: invokestatic a : ()Lcom/baidu/trace/bm;
    //   173: invokevirtual b : ()Z
    //   176: ifne -> 185
    //   179: getstatic com/baidu/trace/LBSTraceClient.a : Lcom/baidu/trace/LBSTraceClient;
    //   182: invokevirtual a : ()V
    //   185: ldc com/baidu/trace/j
    //   187: monitorexit
    //   188: ldc_w '请求失败'
    //   191: astore_1
    //   192: sipush #404
    //   195: aload_2
    //   196: invokevirtual getStatusCode : ()I
    //   199: if_icmpne -> 211
    //   202: ldc_w '指定objectKey不存在'
    //   205: astore_1
    //   206: sipush #16001
    //   209: istore #6
    //   211: aload_3
    //   212: iload #6
    //   214: invokevirtual setStatus : (I)V
    //   217: aload_3
    //   218: aload_1
    //   219: invokevirtual setMessage : (Ljava/lang/String;)V
    //   222: goto -> 78
    //   225: astore_1
    //   226: ldc com/baidu/trace/j
    //   228: monitorexit
    //   229: aload_1
    //   230: athrow
    //   231: astore_1
    //   232: goto -> 64
    // Exception table:
    //   from	to	target	type
    //   106	119	137	com/baidubce/BceServiceException
    //   106	119	231	com/baidubce/BceClientException
    //   106	119	231	java/io/IOException
    //   120	136	137	com/baidubce/BceServiceException
    //   120	136	231	com/baidubce/BceClientException
    //   120	136	231	java/io/IOException
    //   141	185	225	finally
    //   185	188	225	finally
  }
  
  public static void a(BaseRequest paramBaseRequest, int paramInt1, boolean paramBoolean, int paramInt2, String paramString, OnBosListener paramOnBosListener, Handler paramHandler) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getTag : ()I
    //   4: istore #7
    //   6: aload_0
    //   7: checkcast com/baidu/trace/api/bos/BosObjectRequest
    //   10: astore #9
    //   12: new java/lang/StringBuffer
    //   15: dup
    //   16: invokespecial <init> : ()V
    //   19: astore #10
    //   21: iload_1
    //   22: iconst_1
    //   23: if_icmpeq -> 203
    //   26: iload_1
    //   27: iconst_2
    //   28: if_icmpeq -> 115
    //   31: iload_1
    //   32: iconst_3
    //   33: if_icmpeq -> 39
    //   36: goto -> 282
    //   39: new com/baidu/trace/api/bos/BosGeneratePresignedUrlResponse
    //   42: dup
    //   43: iload #7
    //   45: iload_3
    //   46: aload #4
    //   48: invokespecial <init> : (IILjava/lang/String;)V
    //   51: astore #6
    //   53: iload_2
    //   54: ifeq -> 103
    //   57: aload #6
    //   59: aload #9
    //   61: invokevirtual getObjectKey : ()Ljava/lang/String;
    //   64: invokevirtual setObjectKey : (Ljava/lang/String;)V
    //   67: aload #6
    //   69: aload #9
    //   71: invokevirtual getObjectType : ()Lcom/baidu/trace/api/bos/BosObjectType;
    //   74: invokevirtual setObjectType : (Lcom/baidu/trace/api/bos/BosObjectType;)V
    //   77: aload #4
    //   79: aload #10
    //   81: aload #6
    //   83: invokestatic a : (Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
    //   86: ifeq -> 103
    //   89: aload #6
    //   91: iconst_0
    //   92: invokevirtual setStatus : (I)V
    //   95: aload #6
    //   97: ldc_w '成功'
    //   100: invokevirtual setMessage : (Ljava/lang/String;)V
    //   103: aload #5
    //   105: aload #6
    //   107: invokeinterface onGeneratePresignedUrlCallback : (Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;)V
    //   112: goto -> 282
    //   115: new com/baidu/trace/api/bos/BosGetObjectResponse
    //   118: dup
    //   119: iload #7
    //   121: iload_3
    //   122: aload #4
    //   124: invokespecial <init> : (IILjava/lang/String;)V
    //   127: astore #8
    //   129: iload_2
    //   130: ifeq -> 187
    //   133: aload #8
    //   135: aload #9
    //   137: invokevirtual getObjectKey : ()Ljava/lang/String;
    //   140: invokevirtual setObjectKey : (Ljava/lang/String;)V
    //   143: aload #8
    //   145: aload #9
    //   147: invokevirtual getObjectType : ()Lcom/baidu/trace/api/bos/BosObjectType;
    //   150: invokevirtual setObjectType : (Lcom/baidu/trace/api/bos/BosObjectType;)V
    //   153: aload #4
    //   155: aload #10
    //   157: aload #8
    //   159: invokestatic a : (Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
    //   162: ifeq -> 187
    //   165: iconst_2
    //   166: istore_1
    //   167: aload #8
    //   169: astore_0
    //   170: iload_1
    //   171: aload #10
    //   173: invokevirtual toString : ()Ljava/lang/String;
    //   176: aload #9
    //   178: aload_0
    //   179: aload #5
    //   181: aload #6
    //   183: invokestatic a : (ILjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectRequest;Lcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    //   186: return
    //   187: new com/baidu/trace/l
    //   190: dup
    //   191: aload #5
    //   193: aload #8
    //   195: invokespecial <init> : (Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
    //   198: astore #4
    //   200: goto -> 274
    //   203: new com/baidu/trace/api/bos/BosPutObjectResponse
    //   206: dup
    //   207: iload #7
    //   209: iload_3
    //   210: aload #4
    //   212: invokespecial <init> : (IILjava/lang/String;)V
    //   215: astore #8
    //   217: iload_2
    //   218: ifeq -> 261
    //   221: aload #8
    //   223: aload #9
    //   225: invokevirtual getObjectKey : ()Ljava/lang/String;
    //   228: invokevirtual setObjectKey : (Ljava/lang/String;)V
    //   231: aload #8
    //   233: aload #9
    //   235: invokevirtual getObjectType : ()Lcom/baidu/trace/api/bos/BosObjectType;
    //   238: invokevirtual setObjectType : (Lcom/baidu/trace/api/bos/BosObjectType;)V
    //   241: aload #4
    //   243: aload #10
    //   245: aload #8
    //   247: invokestatic a : (Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
    //   250: ifeq -> 261
    //   253: iconst_1
    //   254: istore_1
    //   255: aload #8
    //   257: astore_0
    //   258: goto -> 170
    //   261: new com/baidu/trace/k
    //   264: dup
    //   265: aload #5
    //   267: aload #8
    //   269: invokespecial <init> : (Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosPutObjectResponse;)V
    //   272: astore #4
    //   274: aload #6
    //   276: aload #4
    //   278: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   281: pop
    //   282: aload_0
    //   283: instanceof com/baidu/trace/api/bos/BosPutObjectRequest
    //   286: ifeq -> 305
    //   289: aload_0
    //   290: checkcast com/baidu/trace/api/bos/BosPutObjectRequest
    //   293: invokevirtual getStreamData : ()Ljava/io/InputStream;
    //   296: astore_0
    //   297: aload_0
    //   298: ifnull -> 305
    //   301: aload_0
    //   302: invokevirtual close : ()V
    //   305: return
    //   306: astore_0
    //   307: goto -> 305
    // Exception table:
    //   from	to	target	type
    //   301	305	306	java/lang/Exception
  }
  
  private static void a(String paramString, BosObjectRequest paramBosObjectRequest, BosGetObjectResponse paramBosGetObjectResponse, OnBosListener paramOnBosListener, Handler paramHandler) throws IOException {
    BosClient bosClient = a;
    long l = paramBosObjectRequest.getServiceId();
    String str = paramBosObjectRequest.getObjectKey();
    BosObject bosObject = bosClient.getObject(paramString, "/" + String.valueOf(l) + "/" + str);
    paramBosGetObjectResponse.setMetaData(bosObject.getObjectMetadata());
    BosObjectInputStream bosObjectInputStream = bosObject.getObjectContent();
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    byte[] arrayOfByte = new byte[4096];
    if (bosObjectInputStream != null)
      while (true) {
        int i = bosObjectInputStream.read(arrayOfByte, 0, 4096);
        if (i > 0) {
          byteArrayOutputStream.write(arrayOfByte, 0, i);
          continue;
        } 
        paramBosGetObjectResponse.setStatus(0);
        paramBosGetObjectResponse.setMessage("成功");
        paramBosGetObjectResponse.setObjectContent(byteArrayOutputStream);
        break;
      }  
    paramHandler.post(new o(paramOnBosListener, paramBosGetObjectResponse));
    try {
      byteArrayOutputStream.close();
      if (bosObjectInputStream != null)
        bosObjectInputStream.close(); 
    } catch (IOException iOException) {}
  }
  
  private static void a(String paramString, BosPutObjectRequest paramBosPutObjectRequest, BosPutObjectResponse paramBosPutObjectResponse, OnBosListener paramOnBosListener, Handler paramHandler) {
    PutObjectResponse putObjectResponse;
    ObjectMetadata objectMetadata = new ObjectMetadata();
    objectMetadata.setContentLength(paramBosPutObjectRequest.getObjectSize());
    if (BosObjectType.image == paramBosPutObjectRequest.getObjectType())
      objectMetadata.setContentType("image/jpeg"); 
    long l = paramBosPutObjectRequest.getServiceId();
    if (paramBosPutObjectRequest.getFile() != null) {
      BosClient bosClient = a;
      String str = paramBosPutObjectRequest.getObjectKey();
      putObjectResponse = bosClient.putObject(paramString, "/" + String.valueOf(l) + "/" + str, paramBosPutObjectRequest.getFile(), objectMetadata);
    } else if (paramBosPutObjectRequest.getStreamData() != null) {
      BosClient bosClient = a;
      String str = paramBosPutObjectRequest.getObjectKey();
      putObjectResponse = bosClient.putObject((String)putObjectResponse, "/" + String.valueOf(l) + "/" + str, paramBosPutObjectRequest.getStreamData(), objectMetadata);
    } else if (paramBosPutObjectRequest.getByteArray() != null) {
      BosClient bosClient = a;
      String str = paramBosPutObjectRequest.getObjectKey();
      putObjectResponse = bosClient.putObject((String)putObjectResponse, "/" + String.valueOf(l) + "/" + str, paramBosPutObjectRequest.getByteArray(), objectMetadata);
    } else if (paramBosPutObjectRequest.getStringData() != null) {
      BosClient bosClient = a;
      String str = paramBosPutObjectRequest.getObjectKey();
      putObjectResponse = bosClient.putObject((String)putObjectResponse, "/" + String.valueOf(l) + "/" + str, paramBosPutObjectRequest.getStringData(), objectMetadata);
    } else {
      putObjectResponse = null;
    } 
    if (putObjectResponse != null) {
      paramBosPutObjectResponse.setStatus(0);
      paramBosPutObjectResponse.setMessage("成功");
      paramBosPutObjectResponse.setETag(putObjectResponse.getETag());
    } 
    paramHandler.post(new n(paramOnBosListener, paramBosPutObjectResponse));
  }
  
  private static boolean a(String paramString, StringBuffer paramStringBuffer, BosObjectResponse paramBosObjectResponse) {
    if (TextUtils.isEmpty(paramString)) {
      paramBosObjectResponse.setStatus(14001);
      paramBosObjectResponse.setMessage("请求失败");
      return false;
    } 
    if ("响应解析失败".equals(paramString)) {
      paramBosObjectResponse.setStatus(14000);
      paramBosObjectResponse.setMessage("响应解析失败");
      return false;
    } 
    if ("请求失败".equals(paramString)) {
      paramBosObjectResponse.setStatus(14001);
      paramBosObjectResponse.setMessage("请求失败");
      return false;
    } 
    if (!bl.b(paramString, (BaseResponse)paramBosObjectResponse))
      return false; 
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (jSONObject.has("status") && jSONObject.getInt("status") == 0) {
        if (jSONObject.has("url") && paramBosObjectResponse instanceof BosGeneratePresignedUrlResponse)
          ((BosGeneratePresignedUrlResponse)paramBosObjectResponse).setUrl(jSONObject.getString("url")); 
        if (jSONObject.has("bucket"))
          paramStringBuffer.append(jSONObject.getString("bucket")); 
        return true;
      } 
      if (jSONObject.has("status")) {
        paramBosObjectResponse.setStatus(jSONObject.getInt("status"));
        if (jSONObject.has("message"))
          paramBosObjectResponse.setMessage(jSONObject.getString("message")); 
        return false;
      } 
      paramBosObjectResponse.setStatus(14000);
      paramBosObjectResponse.setMessage("响应解析失败");
      return false;
    } catch (JSONException jSONException) {
      paramBosObjectResponse.setStatus(14000);
      paramBosObjectResponse.setMessage("响应解析失败");
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\j.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */