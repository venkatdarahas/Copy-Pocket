#include <Arduino.h>
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
Adafruit_SSD1306 oled(128,64,&Wire,-1);
const uint8_t pins[]={6,7,8,9,10};
struct Button { bool raw=false,down=false,fired=false; unsigned long changed=0,pressed=0; } buttons[5];
String previews[4]={"Empty","Empty","Empty","Empty"};
String status="Edit test successful",line;
int selected=0; bool ready=false,dirty=true,screenOK=false;
unsigned long heartbeat=0,lastHello=0;
void request(const char* command,int slot){
 if(!ready){status="Helper disconnected";dirty=true;return;}
 Serial.print(command); Serial.print(' '); Serial.println(slot+1);
}
void draw(){
 if(!screenOK||!dirty)return;
 dirty=false;oled.clearDisplay();oled.setCursor(0,0);oled.setTextSize(1);oled.setTextColor(SSD1306_WHITE);
 oled.print("COPY POCKET  Slot ");oled.println(selected+1);
 oled.println(previews[selected]);oled.println();oled.println(status);
 oled.setCursor(0,48);oled.println("Hold:save Tap:recall");oled.println("Button 5: paste");oled.display();
}
void receive(String s){
 if(s=="READY"){heartbeat=millis();if(!ready){ready=true;status="Helper connected";dirty=true;}return;}
 if(s.startsWith("PREVIEW ")&&s.length()>10){int n=s.charAt(8)-'1';if(n>=0&&n<4){String p=s.substring(10,73);if(previews[n]!=p){previews[n]=p;dirty=true;}}}
 if(s.startsWith("STATUS ")){String t=s.substring(7,49);if(t!=status){status=t;dirty=true;}}
}
void setup(){
 Serial.begin(115200);Wire.setSDA(4);Wire.setSCL(5);Wire.begin();
 screenOK=oled.begin(SSD1306_SWITCHCAPVCC,0x3C);
 for(auto pin:pins)pinMode(pin,INPUT_PULLUP);
 draw();
}
void loop(){
 unsigned long now=millis();
 while(Serial.available()){char c=Serial.read();if(c=='\n'){receive(line);line="";}else if(c!='\r'){if(line.length()<160)line+=c;else line="";}}
 if(now-lastHello>1000){lastHello=now;Serial.println("HELLO COPYPOCKET1");}
 if(ready && millis()-heartbeat>4000){ready=false;status="Helper disconnected";dirty=true;}
 for(int i=0;i<5;i++){
  auto &b=buttons[i];bool raw=digitalRead(pins[i])==LOW;
  if(raw!=b.raw){b.raw=raw;b.changed=now;}
  if(now-b.changed>=30&&b.down!=raw){b.down=raw;
   if(raw){b.pressed=now;b.fired=false;if(i<4){selected=i;dirty=true;}}
   else if(!b.fired){if(i<4)request("LOAD",i);else request("PASTE",selected);}
  }
  if(i<4&&b.down&&!b.fired&&now-b.pressed>=800){b.fired=true;request("SAVE",i);}
 }
 draw();delay(1);
}
