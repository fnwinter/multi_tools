package com.baidubce.util;

import com.baidubce.BceErrorResponse;
import com.baidubce.http.BceHttpResponse;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.model.User;
import com.baidubce.services.bos.model.BosObjectSummary;
import com.baidubce.services.bos.model.BucketSummary;
import com.baidubce.services.bos.model.CompleteMultipartUploadResponse;
import com.baidubce.services.bos.model.CopyObjectResponse;
import com.baidubce.services.bos.model.CopyObjectResponseWithExceptionInfo;
import com.baidubce.services.bos.model.GetBucketAclResponse;
import com.baidubce.services.bos.model.GetBucketLocationResponse;
import com.baidubce.services.bos.model.Grant;
import com.baidubce.services.bos.model.Grantee;
import com.baidubce.services.bos.model.InitiateMultipartUploadResponse;
import com.baidubce.services.bos.model.ListBucketsResponse;
import com.baidubce.services.bos.model.ListMultipartUploadsResponse;
import com.baidubce.services.bos.model.ListObjectsResponse;
import com.baidubce.services.bos.model.ListPartsResponse;
import com.baidubce.services.bos.model.MultipartUploadSummary;
import com.baidubce.services.bos.model.PartETag;
import com.baidubce.services.bos.model.PartSummary;
import com.baidubce.services.bos.model.Permission;
import com.baidubce.services.sts.model.GetSessionTokenResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class JsonUtils {
  public static void load(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws IOException, NoSuchMethodException, IllegalAccessException, IllegalArgumentException, InvocationTargetException, JSONException, ParseException {
    load(paramBceHttpResponse.getContent(), paramAbstractBceResponse);
  }
  
  public static void load(InputStream paramInputStream, AbstractBceResponse paramAbstractBceResponse) throws IOException, NoSuchMethodException, IllegalAccessException, IllegalArgumentException, InvocationTargetException, JSONException, ParseException {
    if (paramInputStream != null) {
      BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(paramInputStream));
      String str = "";
      while (true) {
        String str1 = bufferedReader.readLine();
        if (str1 != null) {
          str = str + str1;
          continue;
        } 
        paramInputStream.close();
        loadFromString(str, paramAbstractBceResponse);
        break;
      } 
    } 
  }
  
  public static BceErrorResponse loadError(InputStream paramInputStream) throws IOException, JSONException {
    BceErrorResponse bceErrorResponse = new BceErrorResponse();
    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(paramInputStream));
    String str = "";
    while (true) {
      String str1 = bufferedReader.readLine();
      if (str1 != null) {
        str = str + str1;
        continue;
      } 
      if (str.isEmpty())
        return null; 
      JSONObject jSONObject = new JSONObject(str);
      bceErrorResponse.setCode(jSONObject.getString("code"));
      bceErrorResponse.setMessage(jSONObject.getString("message"));
      bceErrorResponse.setRequestId(jSONObject.getString("requestId"));
      return bceErrorResponse;
    } 
  }
  
  public static void loadFromString(String paramString, AbstractBceResponse paramAbstractBceResponse) throws IOException, NoSuchMethodException, IllegalAccessException, IllegalArgumentException, InvocationTargetException, JSONException, ParseException {
    ArrayList<BucketSummary> arrayList;
    JSONObject jSONObject = new JSONObject(paramString);
    if (paramAbstractBceResponse.getClass() == ListBucketsResponse.class) {
      JSONObject jSONObject1 = new JSONObject(jSONObject.getString("owner"));
      User user = new User();
      user.setDisplayName(jSONObject1.getString("displayName"));
      user.setId(jSONObject1.getString("id"));
      JSONArray jSONArray = jSONObject.getJSONArray("buckets");
      arrayList = new ArrayList();
      for (byte b = 0; b < jSONArray.length(); b++) {
        jSONObject1 = jSONArray.optJSONObject(b);
        BucketSummary bucketSummary = new BucketSummary();
        bucketSummary.setName(jSONObject1.getString("name"));
        bucketSummary.setLocation(jSONObject1.getString("location"));
        bucketSummary.setCreationDate(DateUtils.parseAlternateIso8601Date(jSONObject1.getString("creationDate")));
        arrayList.add(bucketSummary);
      } 
      paramAbstractBceResponse.getClass().getMethod("setOwner", new Class[] { User.class }).invoke(paramAbstractBceResponse, new Object[] { user });
      paramAbstractBceResponse.getClass().getMethod("setBuckets", new Class[] { List.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList });
    } else if (paramAbstractBceResponse.getClass() == ListObjectsResponse.class) {
      paramAbstractBceResponse.getClass().getMethod("setBucketName", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.getString("name") });
      paramAbstractBceResponse.getClass().getMethod("setMarker", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.getString("marker") });
      if (arrayList.has("nextMarker"))
        paramAbstractBceResponse.getClass().getMethod("setNextMarker", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.getString("nextMarker") }); 
      paramAbstractBceResponse.getClass().getMethod("setMaxKeys", new Class[] { int.class }).invoke(paramAbstractBceResponse, new Object[] { Integer.valueOf(arrayList.getInt("maxKeys")) });
      if (arrayList.has("prefix"))
        paramAbstractBceResponse.getClass().getMethod("setPrefix", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.getString("prefix") }); 
      if (arrayList.has("delimiter"))
        paramAbstractBceResponse.getClass().getMethod("setDelimiter", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.getString("delimiter") }); 
      paramAbstractBceResponse.getClass().getMethod("setTruncated", new Class[] { boolean.class }).invoke(paramAbstractBceResponse, new Object[] { Boolean.valueOf(arrayList.getBoolean("isTruncated")) });
      if (arrayList.has("commonPrefixes")) {
        Method method = paramAbstractBceResponse.getClass().getMethod("setCommonPrefixes", new Class[] { List.class });
        JSONArray jSONArray1 = arrayList.getJSONArray("commonPrefixes");
        ArrayList<String> arrayList1 = new ArrayList();
        for (byte b = 0; b < jSONArray1.length(); b++)
          arrayList1.add(jSONArray1.optJSONObject(b).getString("prefix")); 
        method.invoke(paramAbstractBceResponse, new Object[] { arrayList1 });
      } 
      JSONArray jSONArray = arrayList.getJSONArray("contents");
      if (jSONArray.length() > 0) {
        arrayList = new ArrayList<>();
        for (byte b = 0; b < jSONArray.length(); b++) {
          JSONObject jSONObject1 = jSONArray.optJSONObject(b);
          BosObjectSummary bosObjectSummary = new BosObjectSummary();
          bosObjectSummary.setETag(jSONObject1.getString("eTag"));
          bosObjectSummary.setKey(jSONObject1.getString("key"));
          bosObjectSummary.setSize(jSONObject1.getLong("size"));
          bosObjectSummary.setLastModified(DateUtils.parseAlternateIso8601Date(jSONObject1.getString("lastModified")));
          bosObjectSummary.setStorageClass(jSONObject1.getString("storageClass"));
          jSONObject1 = jSONObject1.getJSONObject("owner");
          User user = new User();
          user.setId(jSONObject1.getString("id"));
          user.setDisplayName(jSONObject1.getString("displayName"));
          bosObjectSummary.setOwner(user);
          arrayList.add(bosObjectSummary);
        } 
        paramAbstractBceResponse.getClass().getMethod("setContents", new Class[] { List.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList });
      } 
    } else if (paramAbstractBceResponse.getClass() == GetBucketAclResponse.class) {
      JSONObject jSONObject1 = new JSONObject(arrayList.getString("owner"));
      Grantee grantee = new Grantee();
      grantee.setId(jSONObject1.getString("id"));
      paramAbstractBceResponse.getClass().getMethod("setOwner", new Class[] { Grantee.class }).invoke(paramAbstractBceResponse, new Object[] { grantee });
      JSONArray jSONArray = arrayList.getJSONArray("accessControlList");
      arrayList = new ArrayList<>();
      for (byte b = 0; b < jSONArray.length(); b++) {
        ArrayList<Grantee> arrayList2 = new ArrayList();
        ArrayList<Permission> arrayList1 = new ArrayList();
        JSONObject jSONObject2 = new JSONObject(jSONArray.optJSONObject(b).toString());
        JSONArray jSONArray2 = jSONObject2.getJSONArray("grantee");
        byte b1;
        for (b1 = 0; b1 < jSONArray2.length(); b1++) {
          JSONObject jSONObject3 = jSONArray2.optJSONObject(b1);
          Grantee grantee1 = new Grantee();
          grantee1.setId(jSONObject3.getString("id"));
          arrayList2.add(grantee1);
        } 
        JSONArray jSONArray1 = jSONObject2.getJSONArray("permission");
        for (b1 = 0; b1 < jSONArray1.length(); b1++) {
          int i = null.$SwitchMap$com$baidubce$services$bos$model$Permission[Permission.valueOf(jSONArray1.get(b1).toString()).ordinal()];
          if (i != 1) {
            if (i != 2) {
              if (i == 3)
                arrayList1.add(Permission.WRITE); 
            } else {
              arrayList1.add(Permission.READ);
            } 
          } else {
            arrayList1.add(Permission.FULL_CONTROL);
          } 
        } 
        arrayList.add(new Grant(arrayList2, arrayList1));
      } 
      paramAbstractBceResponse.getClass().getMethod("setAccessControlList", new Class[] { List.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList });
    } else if (paramAbstractBceResponse.getClass() == CopyObjectResponse.class) {
      paramAbstractBceResponse.getClass().getMethod("setLastModified", new Class[] { Date.class }).invoke(paramAbstractBceResponse, new Object[] { DateUtils.parseAlternateIso8601Date(String.valueOf(arrayList.get("lastModified"))) });
      paramAbstractBceResponse.getClass().getMethod("setETag", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("eTag") });
    } else if (paramAbstractBceResponse.getClass() == CopyObjectResponseWithExceptionInfo.class) {
      paramAbstractBceResponse.getClass().getMethod("setLastModified", new Class[] { Date.class }).invoke(paramAbstractBceResponse, new Object[] { DateUtils.parseAlternateIso8601Date(String.valueOf(arrayList.get("lastModified"))) });
      paramAbstractBceResponse.getClass().getMethod("setETag", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("eTag") });
    } else if (paramAbstractBceResponse.getClass() == InitiateMultipartUploadResponse.class) {
      paramAbstractBceResponse.getClass().getMethod("setBucketName", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("bucket") });
      paramAbstractBceResponse.getClass().getMethod("setKey", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("key") });
      paramAbstractBceResponse.getClass().getMethod("setUploadId", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("uploadId") });
    } else if (paramAbstractBceResponse.getClass() == CompleteMultipartUploadResponse.class) {
      paramAbstractBceResponse.getClass().getMethod("setBucketName", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("bucket") });
      paramAbstractBceResponse.getClass().getMethod("setKey", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("key") });
      paramAbstractBceResponse.getClass().getMethod("setLocation", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("location") });
      paramAbstractBceResponse.getClass().getMethod("setETag", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("eTag") });
    } else {
      JSONArray jSONArray;
      if (paramAbstractBceResponse.getClass() == ListMultipartUploadsResponse.class) {
        paramAbstractBceResponse.getClass().getMethod("setBucketName", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("bucket") });
        if (arrayList.has("keyMarker"))
          paramAbstractBceResponse.getClass().getMethod("setKeyMarker", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("keyMarker") }); 
        if (arrayList.has("nextKeyMarker"))
          paramAbstractBceResponse.getClass().getMethod("setNextKeyMarker", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("nextKeyMarker") }); 
        paramAbstractBceResponse.getClass().getMethod("setMaxUploads", new Class[] { int.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("maxUploads") });
        paramAbstractBceResponse.getClass().getMethod("setPrefix", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("prefix") });
        if (arrayList.has("delimiter"))
          paramAbstractBceResponse.getClass().getMethod("setDelimiter", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("delimiter") }); 
        paramAbstractBceResponse.getClass().getMethod("setTruncated", new Class[] { boolean.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList.get("isTruncated") });
        if (arrayList.has("commonPrefixes")) {
          Method method = paramAbstractBceResponse.getClass().getMethod("setCommonPrefixes", new Class[] { List.class });
          JSONArray jSONArray1 = arrayList.getJSONArray("commonPrefixes");
          ArrayList<String> arrayList2 = new ArrayList();
          for (byte b1 = 0; b1 < jSONArray1.length(); b1++)
            arrayList2.add(jSONArray1.optJSONObject(b1).getString("prefix")); 
          method.invoke(paramAbstractBceResponse, new Object[] { arrayList2 });
        } 
        ArrayList<MultipartUploadSummary> arrayList1 = new ArrayList();
        jSONArray = arrayList.getJSONArray("uploads");
        for (byte b = 0; b < jSONArray.length(); b++) {
          JSONObject jSONObject1 = jSONArray.optJSONObject(b);
          MultipartUploadSummary multipartUploadSummary = new MultipartUploadSummary();
          multipartUploadSummary.setUploadId(jSONObject1.getString("uploadId"));
          multipartUploadSummary.setKey(jSONObject1.getString("key"));
          multipartUploadSummary.setInitiated(DateUtils.parseAlternateIso8601Date(jSONObject1.getString("initiated")));
          multipartUploadSummary.setStorageClass(jSONObject1.getString("storageClass"));
          JSONObject jSONObject2 = jSONObject1.getJSONObject("owner");
          User user = new User();
          user.setId(jSONObject2.getString("id"));
          user.setDisplayName(jSONObject2.getString("displayName"));
          multipartUploadSummary.setOwner(user);
          arrayList1.add(multipartUploadSummary);
        } 
        paramAbstractBceResponse.getClass().getMethod("setMultipartUploads", new Class[] { List.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList1 });
      } else {
        PartSummary partSummary;
        if (paramAbstractBceResponse.getClass() == ListPartsResponse.class) {
          paramAbstractBceResponse.getClass().getMethod("setBucketName", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("bucket") });
          paramAbstractBceResponse.getClass().getMethod("setKey", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("key") });
          paramAbstractBceResponse.getClass().getMethod("setUploadId", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("uploadId") });
          paramAbstractBceResponse.getClass().getMethod("setInitiated", new Class[] { Date.class }).invoke(paramAbstractBceResponse, new Object[] { DateUtils.parseAlternateIso8601Date(jSONArray.getString("initiated")) });
          paramAbstractBceResponse.getClass().getMethod("setStorageClass", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("storageClass") });
          paramAbstractBceResponse.getClass().getMethod("setPartNumberMarker", new Class[] { int.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("partNumberMarker") });
          paramAbstractBceResponse.getClass().getMethod("setNextPartNumberMarker", new Class[] { int.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("nextPartNumberMarker") });
          paramAbstractBceResponse.getClass().getMethod("setMaxParts", new Class[] { int.class }).invoke(paramAbstractBceResponse, new Object[] { Integer.valueOf(jSONArray.getInt("maxParts")) });
          paramAbstractBceResponse.getClass().getMethod("setTruncated", new Class[] { boolean.class }).invoke(paramAbstractBceResponse, new Object[] { jSONArray.get("isTruncated") });
          JSONObject jSONObject1 = new JSONObject(jSONArray.getString("owner"));
          User user = new User();
          user.setDisplayName(jSONObject1.getString("displayName"));
          user.setId(jSONObject1.getString("id"));
          paramAbstractBceResponse.getClass().getMethod("setOwner", new Class[] { User.class }).invoke(paramAbstractBceResponse, new Object[] { user });
          ArrayList<PartSummary> arrayList1 = new ArrayList();
          JSONArray jSONArray1 = jSONArray.getJSONArray("parts");
          for (byte b = 0; b < jSONArray1.length(); b++) {
            JSONObject jSONObject2 = jSONArray1.optJSONObject(b);
            partSummary = new PartSummary();
            partSummary.setPartNumber(jSONObject2.getInt("partNumber"));
            partSummary.setETag(jSONObject2.getString("eTag"));
            partSummary.setSize(jSONObject2.getInt("size"));
            partSummary.setLastModified(DateUtils.parseAlternateIso8601Date(jSONObject2.getString("lastModified")));
            arrayList1.add(partSummary);
          } 
          paramAbstractBceResponse.getClass().getMethod("setParts", new Class[] { List.class }).invoke(paramAbstractBceResponse, new Object[] { arrayList1 });
        } else if (paramAbstractBceResponse.getClass() == GetSessionTokenResponse.class) {
          paramAbstractBceResponse.getClass().getMethod("setAccessKeyId", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { partSummary.get("accessKeyId") });
          paramAbstractBceResponse.getClass().getMethod("setSecretAccessKey", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { partSummary.get("secretAccessKey") });
          paramAbstractBceResponse.getClass().getMethod("setSessionToken", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { partSummary.get("sessionToken") });
          paramAbstractBceResponse.getClass().getMethod("setExpiration", new Class[] { Date.class }).invoke(paramAbstractBceResponse, new Object[] { DateUtils.parseAlternateIso8601Date(partSummary.getString("expiration")) });
        } else if (paramAbstractBceResponse.getClass() == GetBucketLocationResponse.class) {
          paramAbstractBceResponse.getClass().getMethod("setLocationConstraint", new Class[] { String.class }).invoke(paramAbstractBceResponse, new Object[] { partSummary.get("locationConstraint") });
        } 
      } 
    } 
  }
  
  public static String setAclJson(List<Grant> paramList) throws JSONException {
    JSONArray jSONArray = new JSONArray();
    JSONObject jSONObject = new JSONObject();
    for (Grant grant : paramList) {
      JSONObject jSONObject1 = new JSONObject();
      JSONArray jSONArray1 = new JSONArray();
      Iterator<Permission> iterator = grant.getPermission().iterator();
      while (iterator.hasNext())
        jSONArray1.put(((Permission)iterator.next()).toString()); 
      jSONObject1.put("permission", jSONArray1);
      jSONArray1 = new JSONArray();
      for (Grantee grantee : grant.getGrantee()) {
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("id", grantee.getId());
        jSONArray1.put(jSONObject2);
      } 
      jSONObject1.put("grantee", jSONArray1);
      jSONArray.put(jSONObject1);
    } 
    jSONObject.put("accessControlList", jSONArray);
    return jSONObject.toString();
  }
  
  public static String setPartETag(List<PartETag> paramList) throws JSONException {
    JSONArray jSONArray = new JSONArray();
    JSONObject jSONObject = new JSONObject();
    for (PartETag partETag : paramList) {
      JSONObject jSONObject1 = new JSONObject();
      jSONObject1.put("eTag", partETag.getETag());
      jSONObject1.put("partNumber", partETag.getPartNumber());
      jSONArray.put(jSONObject1);
    } 
    jSONObject.put("parts", jSONArray);
    return jSONObject.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\JsonUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */