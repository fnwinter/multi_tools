package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public class CompleteMultipartUploadRequest extends GenericUploadRequest {
  private ObjectMetadata objectMetadata;
  
  private List<PartETag> partETags;
  
  public CompleteMultipartUploadRequest() {
    this.objectMetadata = new ObjectMetadata();
  }
  
  public CompleteMultipartUploadRequest(String paramString1, String paramString2, String paramString3, List<PartETag> paramList) {
    this(paramString1, paramString2, paramString3, paramList, (ObjectMetadata)null);
  }
  
  public CompleteMultipartUploadRequest(String paramString1, String paramString2, String paramString3, List<PartETag> paramList, ObjectMetadata paramObjectMetadata) {
    super(paramString1, paramString2, paramString3);
    new ObjectMetadata();
    this.partETags = paramList;
    this.objectMetadata = paramObjectMetadata;
  }
  
  public ObjectMetadata getObjectMetadata() {
    return this.objectMetadata;
  }
  
  public List<PartETag> getPartETags() {
    return this.partETags;
  }
  
  public void setObjectMetadata(ObjectMetadata paramObjectMetadata) {
    this.objectMetadata = paramObjectMetadata;
  }
  
  public void setPartETags(List<PartETag> paramList) {
    CheckUtils.isNotNull(paramList, "partETags should not be null.");
    int i = 0;
    while (true) {
      int j = paramList.size();
      boolean bool = true;
      if (i < j) {
        PartETag partETag = paramList.get(i);
        CheckUtils.isNotNull(partETag, "partETags[%s] should not be null.", new Object[] { Integer.valueOf(i) });
        j = partETag.getPartNumber();
        if (j <= 0)
          bool = false; 
        CheckUtils.checkArgument(bool, "partNumber should be positive. partETags[%s].partNumber:%s", new Object[] { Integer.valueOf(i), Integer.valueOf(j) });
        CheckUtils.isNotNull(partETag.getETag(), "partETags[%s].eTag should not be null.", new Object[] { Integer.valueOf(i) });
        i++;
        continue;
      } 
      Collections.sort(paramList, new Comparator<PartETag>() {
            final CompleteMultipartUploadRequest this$0;
            
            public int compare(PartETag param1PartETag1, PartETag param1PartETag2) {
              return param1PartETag1.getPartNumber() - param1PartETag2.getPartNumber();
            }
          });
      j = 0;
      for (i = 0; j < paramList.size(); i = k) {
        int k = ((PartETag)paramList.get(j)).getPartNumber();
        if (k != i) {
          bool = true;
        } else {
          bool = false;
        } 
        CheckUtils.checkArgument(bool, "Duplicated partNumber %s.", new Object[] { Integer.valueOf(k) });
        j++;
      } 
      this.partETags = paramList;
      return;
    } 
  }
  
  public CompleteMultipartUploadRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public CompleteMultipartUploadRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public CompleteMultipartUploadRequest withObjectMetadata(ObjectMetadata paramObjectMetadata) {
    setObjectMetadata(paramObjectMetadata);
    return this;
  }
  
  public CompleteMultipartUploadRequest withPartETags(List<PartETag> paramList) {
    setPartETags(paramList);
    return this;
  }
  
  public CompleteMultipartUploadRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public CompleteMultipartUploadRequest withUploadId(String paramString) {
    setUploadId(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\CompleteMultipartUploadRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */