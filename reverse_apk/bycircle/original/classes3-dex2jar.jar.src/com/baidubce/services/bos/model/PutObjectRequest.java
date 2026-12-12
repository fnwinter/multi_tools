package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;
import java.io.File;
import java.io.InputStream;

public class PutObjectRequest extends GenericObjectRequest {
  private File file;
  
  private InputStream inputStream;
  
  private ObjectMetadata objectMetadata;
  
  private String storageClass;
  
  public PutObjectRequest(String paramString1, String paramString2, File paramFile) {
    this(paramString1, paramString2, paramFile, (InputStream)null, new ObjectMetadata());
    CheckUtils.isNotNull(paramFile, "file should not be null.");
  }
  
  public PutObjectRequest(String paramString1, String paramString2, File paramFile, ObjectMetadata paramObjectMetadata) {
    this(paramString1, paramString2, paramFile, (InputStream)null, paramObjectMetadata);
    CheckUtils.isNotNull(paramFile, "file should not be null.");
    CheckUtils.isNotNull(paramObjectMetadata, "metadata should not be null.");
  }
  
  public PutObjectRequest(String paramString1, String paramString2, File paramFile, InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    super(paramString1, paramString2);
    new ObjectMetadata();
    this.file = paramFile;
    this.inputStream = paramInputStream;
    this.objectMetadata = paramObjectMetadata;
  }
  
  public PutObjectRequest(String paramString1, String paramString2, InputStream paramInputStream) {
    this(paramString1, paramString2, (File)null, paramInputStream, new ObjectMetadata());
    CheckUtils.isNotNull(paramInputStream, "inputStream should not be null.");
  }
  
  public PutObjectRequest(String paramString1, String paramString2, InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    this(paramString1, paramString2, (File)null, paramInputStream, paramObjectMetadata);
    CheckUtils.isNotNull(paramInputStream, "inputStream should not be null.");
    CheckUtils.isNotNull(paramObjectMetadata, "metadata should not be null.");
  }
  
  public File getFile() {
    return this.file;
  }
  
  public InputStream getInputStream() {
    return this.inputStream;
  }
  
  public ObjectMetadata getObjectMetadata() {
    return this.objectMetadata;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public void setFile(File paramFile) {
    this.file = paramFile;
  }
  
  public void setInputStream(InputStream paramInputStream) {
    this.inputStream = paramInputStream;
  }
  
  public void setObjectMetadata(ObjectMetadata paramObjectMetadata) {
    this.objectMetadata = paramObjectMetadata;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public PutObjectRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public PutObjectRequest withFile(File paramFile) {
    setFile(paramFile);
    return this;
  }
  
  public PutObjectRequest withInputStream(InputStream paramInputStream) {
    setInputStream(paramInputStream);
    return this;
  }
  
  public PutObjectRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public PutObjectRequest withObjectMetadata(ObjectMetadata paramObjectMetadata) {
    setObjectMetadata(paramObjectMetadata);
    return this;
  }
  
  public PutObjectRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public PutObjectRequest withStorageClass(String paramString) {
    setStorageClass(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\PutObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */