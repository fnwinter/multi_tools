package io.michaelrocks.libphonenumber.android;

import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

final class MultiFileMetadataSourceImpl implements MetadataSource {
  private final String alternateFormatsFilePrefix;
  
  private final ConcurrentHashMap<String, Phonemetadata.PhoneMetadata> geographicalRegions = new ConcurrentHashMap<>();
  
  private final MetadataManager metadataManager;
  
  private final ConcurrentHashMap<Integer, Phonemetadata.PhoneMetadata> nonGeographicalRegions = new ConcurrentHashMap<>();
  
  private final String phoneNumberMetadataFilePrefix;
  
  private final String shortNumberFilePrefix;
  
  MultiFileMetadataSourceImpl(MetadataLoader paramMetadataLoader) {
    this("/io/michaelrocks/libphonenumber/android/data/PhoneNumberMetadataProto", "/io/michaelrocks/libphonenumber/android/data/PhoneNumberAlternateFormatsProto", "/io/michaelrocks/libphonenumber/android/data/ShortNumberMetadataProto", paramMetadataLoader);
  }
  
  MultiFileMetadataSourceImpl(String paramString1, String paramString2, String paramString3, MetadataLoader paramMetadataLoader) {
    this.phoneNumberMetadataFilePrefix = paramString1;
    this.alternateFormatsFilePrefix = paramString2;
    this.shortNumberFilePrefix = paramString3;
    this.metadataManager = new MetadataManager(paramMetadataLoader);
  }
  
  private boolean isNonGeographical(int paramInt) {
    List list = CountryCodeToRegionCodeMap.getCountryCodeToRegionCodeMap().get(Integer.valueOf(paramInt));
    paramInt = list.size();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (paramInt == 1) {
      bool1 = bool2;
      if ("001".equals(list.get(0)))
        bool1 = true; 
    } 
    return bool1;
  }
  
  public Phonemetadata.PhoneMetadata getAlternateFormatsForCountry(int paramInt) {
    return this.metadataManager.getAlternateFormatsForCountry(paramInt, this.alternateFormatsFilePrefix);
  }
  
  public Phonemetadata.PhoneMetadata getMetadataForNonGeographicalRegion(int paramInt) {
    return !isNonGeographical(paramInt) ? null : this.metadataManager.getMetadataFromMultiFilePrefix(Integer.valueOf(paramInt), this.nonGeographicalRegions, this.phoneNumberMetadataFilePrefix);
  }
  
  public Phonemetadata.PhoneMetadata getMetadataForRegion(String paramString) {
    return this.metadataManager.getMetadataFromMultiFilePrefix(paramString, this.geographicalRegions, this.phoneNumberMetadataFilePrefix);
  }
  
  public Phonemetadata.PhoneMetadata getShortNumberMetadataForRegion(String paramString) {
    return this.metadataManager.getShortNumberMetadataForRegion(paramString, this.shortNumberFilePrefix);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\MultiFileMetadataSourceImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */