package com.baidubce.services.bos.model;

import com.baidubce.model.User;
import java.util.ArrayList;
import java.util.List;

public class ListBucketsResponse extends BosResponse {
  private List<BucketSummary> buckets = new ArrayList<>();
  
  private User owner;
  
  public List<BucketSummary> getBuckets() {
    return this.buckets;
  }
  
  public User getOwner() {
    return this.owner;
  }
  
  public void setBuckets(List<BucketSummary> paramList) {
    this.buckets = paramList;
  }
  
  public void setOwner(User paramUser) {
    this.owner = paramUser;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListBucketsResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */