package io.michaelrocks.libphonenumber.android;

import java.io.IOException;
import java.io.InputStream;
import java.io.ObjectInputStream;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;

final class MetadataManager {
  static final String ALTERNATE_FORMATS_FILE_PREFIX = "/io/michaelrocks/libphonenumber/android/data/PhoneNumberAlternateFormatsProto";
  
  static final String MULTI_FILE_PHONE_NUMBER_METADATA_FILE_PREFIX = "/io/michaelrocks/libphonenumber/android/data/PhoneNumberMetadataProto";
  
  static final String SHORT_NUMBER_METADATA_FILE_PREFIX = "/io/michaelrocks/libphonenumber/android/data/ShortNumberMetadataProto";
  
  private static final Logger logger = Logger.getLogger(MetadataManager.class.getName());
  
  private final Set<Integer> alternateFormatsCountryCodes = AlternateFormatsCountryCodeSet.getCountryCodeSet();
  
  private final ConcurrentHashMap<Integer, Phonemetadata.PhoneMetadata> alternateFormatsMap = new ConcurrentHashMap<>();
  
  private final MetadataLoader metadataLoader;
  
  private final ConcurrentHashMap<String, Phonemetadata.PhoneMetadata> shortNumberMetadataMap = new ConcurrentHashMap<>();
  
  private final Set<String> shortNumberMetadataRegionCodes = ShortNumbersRegionCodeSet.getRegionCodeSet();
  
  MetadataManager(MetadataLoader paramMetadataLoader) {
    this.metadataLoader = paramMetadataLoader;
  }
  
  private static List<Phonemetadata.PhoneMetadata> getMetadataFromSingleFileName(String paramString, MetadataLoader paramMetadataLoader) {
    InputStream inputStream = paramMetadataLoader.loadMetadata(paramString);
    if (inputStream != null) {
      List<Phonemetadata.PhoneMetadata> list = loadMetadataAndCloseInput(inputStream).getMetadataList();
      if (list.size() != 0)
        return list; 
      throw new IllegalStateException("empty metadata: " + paramString);
    } 
    throw new IllegalStateException("missing metadata: " + paramString);
  }
  
  private static Phonemetadata.PhoneMetadataCollection loadMetadataAndCloseInput(InputStream paramInputStream) {
    Exception exception;
    ObjectInputStream objectInputStream;
    RuntimeException runtimeException = null;
    try {
      ObjectInputStream objectInputStream1 = new ObjectInputStream();
      this(paramInputStream);
      try {
        Phonemetadata.PhoneMetadataCollection phoneMetadataCollection = new Phonemetadata.PhoneMetadataCollection();
        this();
      } finally {
        exception = null;
      } 
    } catch (IOException iOException1) {
      exception = new RuntimeException();
      this("cannot load/parse metadata", iOException1);
      throw exception;
    } finally {}
    if (objectInputStream != null) {
      try {
        objectInputStream.close();
      } catch (IOException iOException) {
        logger.log(Level.WARNING, "error closing input stream (ignored)", iOException);
      } 
    } else {
      iOException.close();
    } 
    throw exception;
  }
  
  Phonemetadata.PhoneMetadata getAlternateFormatsForCountry(int paramInt, String paramString) {
    return !this.alternateFormatsCountryCodes.contains(Integer.valueOf(paramInt)) ? null : getMetadataFromMultiFilePrefix(Integer.valueOf(paramInt), this.alternateFormatsMap, paramString);
  }
  
  <T> Phonemetadata.PhoneMetadata getMetadataFromMultiFilePrefix(T paramT, ConcurrentHashMap<T, Phonemetadata.PhoneMetadata> paramConcurrentHashMap, String paramString) {
    Phonemetadata.PhoneMetadata phoneMetadata4 = paramConcurrentHashMap.get(paramT);
    if (phoneMetadata4 != null)
      return phoneMetadata4; 
    String str = paramString + "_" + paramT;
    List<Phonemetadata.PhoneMetadata> list = getMetadataFromSingleFileName(str, this.metadataLoader);
    if (list.size() > 1)
      logger.log(Level.WARNING, "more than one metadata in file " + str); 
    Phonemetadata.PhoneMetadata phoneMetadata3 = list.get(0);
    Phonemetadata.PhoneMetadata phoneMetadata2 = paramConcurrentHashMap.putIfAbsent(paramT, phoneMetadata3);
    Phonemetadata.PhoneMetadata phoneMetadata1 = phoneMetadata3;
    if (phoneMetadata2 != null)
      phoneMetadata1 = phoneMetadata2; 
    return phoneMetadata1;
  }
  
  Phonemetadata.PhoneMetadata getShortNumberMetadataForRegion(String paramString1, String paramString2) {
    return !this.shortNumberMetadataRegionCodes.contains(paramString1) ? null : getMetadataFromMultiFilePrefix(paramString1, this.shortNumberMetadataMap, paramString2);
  }
  
  Set<String> getSupportedShortNumberRegions() {
    return Collections.unmodifiableSet(this.shortNumberMetadataRegionCodes);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\MetadataManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */