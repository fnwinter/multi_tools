package com.baidubce.services.bos.model;

import com.baidubce.services.bos.BosObjectInputStream;
import java.io.Closeable;
import java.io.IOException;

public class BosObject implements Closeable {
  private String bucketName = null;
  
  private String key = null;
  
  private BosObjectInputStream objectContent;
  
  private ObjectMetadata objectMetadata = new ObjectMetadata();
  
  public void close() throws IOException {
    if (getObjectContent() != null)
      getObjectContent().close(); 
  }
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public BosObjectInputStream getObjectContent() {
    return this.objectContent;
  }
  
  public ObjectMetadata getObjectMetadata() {
    return this.objectMetadata;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setObjectContent(BosObjectInputStream paramBosObjectInputStream) {
    this.objectContent = paramBosObjectInputStream;
  }
  
  public void setObjectMetadata(ObjectMetadata paramObjectMetadata) {
    this.objectMetadata = paramObjectMetadata;
  }
  
  public String toString() {
    return "BosObject [bucketName=" + this.bucketName + ", key=" + this.key + ", metadata=" + this.objectMetadata + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\BosObject.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */