String [] groupA;
String [] groupB;
String [] groupC;
String [] groupD;

//flag
PImage[] flagsA;
PImage[] flagsB;
PImage[] flagsC;
PImage[] flagsD;



void setup() {
  size(800, 600);
  background (5, 5, 67);
  stroke(255);
  strokeWeight(3);
  line(width/2, 0, width/2, height);
  

  groupA = new String [] {"RUSSIA", "SAUDI ARABIA", "EGYPT", "URUGUAY"};
  groupB = new String [] {"PORTUGAL", "SPAIN", "MOROCCO", "IRAN"};
  groupC = new String []{"FRANCE", "AUSTRALIA", "PERU", "DENMARK"};
  groupD = new String []{"ARGENTINA", "ICELAND", "CROATIA", "NIGERIA"};
  
  
  flagsA = new PImage[] {
    loadImage("russia.png"),
    loadImage("saudi arabia.png"),
    loadImage("egypt.png"),
    loadImage("uruguay.png")
    };
  
   
    flagsC = new PImage[] {
    loadImage("france.png"),
    loadImage("australia.png"),
    loadImage("peru.png"),
    loadImage("denmark.png")
    };
    
   
   
    flagsB = new PImage [] {
    loadImage("portugal.png"),
    loadImage("spain.jpg"),
    loadImage("morocco.png"),
    loadImage("iran.png")
    };
    
    
    
     flagsD = new PImage[] {
     loadImage("argentina.png"),
     loadImage("iceland.png"),
     loadImage("croatia.png"),
     loadImage("nigeria.png")
     };


  drawGroup(groupA, flagsA, 20, 50, color(5, 209, 229), color(5, 209, 229), "GROUP A");
  drawGroup(groupC, flagsC, 410, 50, color(5, 209, 229), color(5, 209, 229), "GROUP C");
  drawGroup(groupB, flagsB, 20, 290, color(238, 242, 10), color(238, 242, 1), "GROUP B");
  drawGroup(groupD, flagsD, 410, 290, color(238, 242, 10), color(238, 242, 1), "GROUP D");


}

void drawGroup(String[] contries, PImage[] flags, int startX, int startY, int rectColor, int littleRectColor, String groupName) {
  textSize(20);
  fill(rectColor);
  text(groupName, startX + 100, startY - 10);


  for (int i = 0; i < contries.length; i++) {
    int y = startY + i * 50;

    //hvide rect
    fill(255);
    rect(startX, y, 350, 40);

    image(flags[i], startX + 5, y + 5, 70, 30);

    fill(littleRectColor);
    rect(startX + 350, y, 20, 40);

    //navne på lande
    fill(18, 24, 62);
    text(contries[i], startX + 80, y + 25);
  }
}
