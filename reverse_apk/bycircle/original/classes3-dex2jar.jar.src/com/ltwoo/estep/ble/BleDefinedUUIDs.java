package com.ltwoo.estep.ble;

import java.util.UUID;

public class BleDefinedUUIDs {
  public static class Characteristic {
    public static final UUID APPEARANCE = UUID.fromString("00002a01-0000-1000-8000-00805f9b34fb");
    
    public static final UUID BATTERY;
    
    public static final UUID BATTERY_LEVEL;
    
    public static final UUID BODY_SENSOR_LOCATION = UUID.fromString("00002a38-0000-1000-8000-00805f9b34fb");
    
    public static final UUID FIRMWARE_REVISION;
    
    public static final UUID HEART_RATE_MEASUREMENT = UUID.fromString("00002a37-0000-1000-8000-00805f9b34fb");
    
    public static final UUID MANUFACTURER_STRING = UUID.fromString("00002a29-0000-1000-8000-00805f9b34fb");
    
    public static final UUID MODEL_NUMBER_STRING = UUID.fromString("00002a24-0000-1000-8000-00805f9b34fb");
    
    public static final UUID PLX_Continuous_Measurement;
    
    public static final UUID RX_CHARACTERISTIC;
    
    public static final UUID T2_kinetic;
    
    public static final UUID TX_CHARACTERISTIC;
    
    static {
      BATTERY_LEVEL = UUID.fromString("00002a19-0000-1000-8000-00805f9b34fb");
      PLX_Continuous_Measurement = UUID.fromString("00002a5f-0000-1000-8000-00805f9b34fb");
      RX_CHARACTERISTIC = UUID.fromString("6e400002-b5a3-f393-e0a9-e50e24dcca9e");
      TX_CHARACTERISTIC = UUID.fromString("6e400003-b5a3-f393-e0a9-e50e24dcca9e");
      BATTERY = UUID.fromString("00002a19-0000-1000-8000-00805f9b34fb");
      T2_kinetic = UUID.fromString("00002a63-0000-1000-8000-00805f9b34fb");
      FIRMWARE_REVISION = UUID.fromString("00002a26-0000-1000-8000-00805f9b34fb");
    }
  }
  
  public static class Descriptor {
    public static final UUID CHAR_CLIENT_CONFIG = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb");
  }
  
  public static class Service {
    public static final UUID BATTERY = UUID.fromString("0000180f-0000-1000-8000-00805f9b34fb");
    
    public static final UUID DEVICE_INFO;
    
    public static final UUID HEART_RATE = UUID.fromString("0000180d-0000-1000-8000-00805f9b34fb");
    
    public static final UUID NORDIC_UART = UUID.fromString("6e400001-b5a3-f393-e0a9-e50e24dcca9e");
    
    public static final UUID T2_kinetic = UUID.fromString("00001818-0000-1000-8000-00805f9b34fb");
    
    static {
      DEVICE_INFO = UUID.fromString("0000180a-0000-1000-8000-00805f9b34fb");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\BleDefinedUUIDs.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */