# httpget_ios  
Simple Cisco IOS IVR that preforms HTTP GET requests on up to 9 preprogrammed URLs mapped to digits 1 - 9.
Intended for controlling QLC+ and other simplistic services.  
### Required Config Paramaters
```  
    audio-file: path to explanation audio prompt
    url-one: first URL assigned to digit 1 on the keypad
    url-two: second URL assigned to digit 2 on the keypad
    ...
    url-nine: ninth URL assigned to digit 9 on the keypad
```  
It is not required to define every URL, only those actually required can/should be defined.

### Example Config  
```  
    service httpget flash:/apps/httpget.tcl  
        param url-one http://192.168.137.2/one  
        param url-two http://192.168.137.2/two  
        param url-three http://192.168.137.2/three  
        param url-four http://192.168.137.2/four  
        param url-five http://192.168.137.2/five  
        param url-six http://192.168.137.2/six  
        param url-seven http://192.168.137.2/seven  
        param url-eight http://192.168.137.2/eight  
        param url-nine http://192.168.137.2/nine  
        param audio-file flash:/media/httpget/httpIntro.au  
```  
