package com.baidu.trace;

import android.text.TextUtils;
import com.baidu.trace.api.bos.BosGeneratePresignedUrlRequest;
import com.baidu.trace.api.bos.BosGeneratePresignedUrlResponse;
import com.baidu.trace.api.bos.BosGetObjectRequest;
import com.baidu.trace.api.bos.BosGetObjectResponse;
import com.baidu.trace.api.bos.BosPutObjectRequest;
import com.baidu.trace.api.bos.BosPutObjectResponse;
import com.baidu.trace.api.bos.OnBosListener;
import com.baidu.trace.b.a;
import com.baidu.trace.model.BaseRequest;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URLEncoder;
import java.util.TreeMap;

public class i {
  public boolean a = false;
  
  public byte b;
  
  public byte c;
  
  public short d;
  
  public short e;
  
  public int f;
  
  public long g;
  
  public long h = 0L;
  
  public int i = Integer.MAX_VALUE;
  
  public int j = Integer.MAX_VALUE;
  
  public int k = Integer.MAX_VALUE;
  
  public byte l = 48;
  
  protected static void a(BosGeneratePresignedUrlRequest paramBosGeneratePresignedUrlRequest, OnBosListener paramOnBosListener) {
    if (TextUtils.isEmpty(paramBosGeneratePresignedUrlRequest.getObjectKey())) {
      paramOnBosListener.onGeneratePresignedUrlCallback(new BosGeneratePresignedUrlResponse(paramBosGeneratePresignedUrlRequest.getTag(), 2, "objectKey参数错误"));
      return;
    } 
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    try {
      treeMap.put("object_key", URLEncoder.encode(paramBosGeneratePresignedUrlRequest.getObjectKey(), "UTF-8"));
    } catch (Exception exception) {
      treeMap.put("object_key", paramBosGeneratePresignedUrlRequest.getObjectKey());
    } 
    if (paramBosGeneratePresignedUrlRequest.getObjectType() != null)
      treeMap.put("object_type", paramBosGeneratePresignedUrlRequest.getObjectType().name()); 
    String str = j.a(paramBosGeneratePresignedUrlRequest);
    if (!TextUtils.isEmpty(str))
      try {
        treeMap.put("image_command", URLEncoder.encode(str, "UTF-8"));
      } catch (Exception exception) {
        treeMap.put("image_command", str);
      }  
    a.a((BaseRequest)paramBosGeneratePresignedUrlRequest, 3, "object/generatepresignedurl", a.c.b, 3, av.a((TreeMap)treeMap, paramBosGeneratePresignedUrlRequest.getServiceId(), a.c.b), paramOnBosListener);
    treeMap.clear();
  }
  
  protected static void a(BosGetObjectRequest paramBosGetObjectRequest, OnBosListener paramOnBosListener) {
    if (TextUtils.isEmpty(paramBosGetObjectRequest.getObjectKey())) {
      paramOnBosListener.onGetObjectCallback(new BosGetObjectResponse(paramBosGetObjectRequest.getTag(), 2, "objectKey参数错误"));
      return;
    } 
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    try {
      treeMap.put("object_key", URLEncoder.encode(paramBosGetObjectRequest.getObjectKey(), "UTF-8"));
    } catch (Exception exception) {
      treeMap.put("object_key", paramBosGetObjectRequest.getObjectKey());
    } 
    if (paramBosGetObjectRequest.getObjectType() != null)
      treeMap.put("object_type", paramBosGetObjectRequest.getObjectType().name()); 
    a.a((BaseRequest)paramBosGetObjectRequest, 3, "object/preparetoget", a.c.b, 2, av.a((TreeMap)treeMap, paramBosGetObjectRequest.getServiceId(), a.c.b), paramOnBosListener);
    treeMap.clear();
  }
  
  protected static void a(BosPutObjectRequest paramBosPutObjectRequest, OnBosListener paramOnBosListener) {
    long l;
    if (TextUtils.isEmpty(paramBosPutObjectRequest.getObjectKey())) {
      paramOnBosListener.onPutObjectCallback(new BosPutObjectResponse(paramBosPutObjectRequest.getTag(), 2, "objectKey参数错误"));
      return;
    } 
    File file = paramBosPutObjectRequest.getFile();
    if (file != null) {
      l = file.length();
    } else {
      int j;
      String str = paramBosPutObjectRequest.getStringData();
      if (str != null) {
        j = str.length();
      } else {
        byte[] arrayOfByte = paramBosPutObjectRequest.getByteArray();
        if (arrayOfByte != null) {
          j = arrayOfByte.length;
        } else {
          InputStream inputStream = paramBosPutObjectRequest.getStreamData();
          if (inputStream != null)
            try {
              j = inputStream.available();
              long l2 = j;
            } catch (IOException iOException) {} 
          long l1 = 0L;
          paramBosPutObjectRequest.setObjectSize(l1);
          TreeMap<Object, Object> treeMap1 = new TreeMap<>();
        } 
      } 
      l = j;
    } 
    paramBosPutObjectRequest.setObjectSize(l);
    TreeMap<Object, Object> treeMap = new TreeMap<>();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\i.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */