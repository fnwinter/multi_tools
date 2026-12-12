package com.baidubce;

import java.util.Date;

public class BceResponseMetadata {
  private String bceContentSha256;
  
  private String bceRequestId;
  
  private String contentDisposition;
  
  private String contentEncoding;
  
  private long contentLength = -1L;
  
  private String contentMd5;
  
  private String contentRange;
  
  private String contentType;
  
  private Date date;
  
  private String eTag;
  
  private Date expires;
  
  private Date lastModified;
  
  private String location;
  
  private String server;
  
  private String transferEncoding;
  
  public String getBceContentSha256() {
    return this.bceContentSha256;
  }
  
  public String getBceRequestId() {
    return this.bceRequestId;
  }
  
  public String getContentDisposition() {
    return this.contentDisposition;
  }
  
  public String getContentEncoding() {
    return this.contentEncoding;
  }
  
  public long getContentLength() {
    return this.contentLength;
  }
  
  public String getContentMd5() {
    return this.contentMd5;
  }
  
  public String getContentRange() {
    return this.contentRange;
  }
  
  public String getContentType() {
    return this.contentType;
  }
  
  public Date getDate() {
    return this.date;
  }
  
  public String getETag() {
    return this.eTag;
  }
  
  public Date getExpires() {
    return this.expires;
  }
  
  public Date getLastModified() {
    return this.lastModified;
  }
  
  public String getLocation() {
    return this.location;
  }
  
  public String getServer() {
    return this.server;
  }
  
  public String getTransferEncoding() {
    return this.transferEncoding;
  }
  
  public void setBceContentSha256(String paramString) {
    this.bceContentSha256 = paramString;
  }
  
  public void setBceRequestId(String paramString) {
    this.bceRequestId = paramString;
  }
  
  public void setContentDisposition(String paramString) {
    this.contentDisposition = paramString;
  }
  
  public void setContentEncoding(String paramString) {
    this.contentEncoding = paramString;
  }
  
  public void setContentLength(long paramLong) {
    this.contentLength = paramLong;
  }
  
  public void setContentMd5(String paramString) {
    this.contentMd5 = paramString;
  }
  
  public void setContentRange(String paramString) {
    this.contentRange = paramString;
  }
  
  public void setContentType(String paramString) {
    this.contentType = paramString;
  }
  
  public void setDate(Date paramDate) {
    this.date = paramDate;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setExpires(Date paramDate) {
    this.expires = paramDate;
  }
  
  public void setLastModified(Date paramDate) {
    this.lastModified = paramDate;
  }
  
  public void setLocation(String paramString) {
    this.location = paramString;
  }
  
  public void setServer(String paramString) {
    this.server = paramString;
  }
  
  public void setTransferEncoding(String paramString) {
    this.transferEncoding = paramString;
  }
  
  public String toString() {
    return "BceResponseMetadata [\n  bceRequestId=" + this.bceRequestId + ", \n  bceContentSha256=" + this.bceContentSha256 + ", \n  contentDisposition=" + this.contentDisposition + ", \n  contentEncoding=" + this.contentEncoding + ", \n  contentLength=" + this.contentLength + ", \n  contentMd5=" + this.contentMd5 + ", \n  contentRange=" + this.contentRange + ", \n  contentType=" + this.contentType + ", \n  date=" + this.date + ", \n  eTag=" + this.eTag + ", \n  expires=" + this.expires + ", \n  lastModified=" + this.lastModified + ", \n  server=" + this.server + ", \n  location=" + this.location + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\BceResponseMetadata.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */