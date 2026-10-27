#include <Arduino_OV767X.h>



const int WIDTH = 160;

const int HEIGHT = 120;

const int FRAME_SIZE = WIDTH * HEIGHT * 2;



unsigned char frameBuffer[FRAME_SIZE];



int getGray(int x, int y) {

  int index = (y * WIDTH + x) * 2;



  uint16_t pixel =

    ((uint16_t)frameBuffer[index] << 8) |

    frameBuffer[index + 1];



  int red = ((pixel >> 11) & 0x1F) * 255 / 31;

  int green = ((pixel >> 5) & 0x3F) * 255 / 63;

  int blue = (pixel & 0x1F) * 255 / 31;



  return (red * 30 + green * 59 + blue * 11) / 100;

}



int getAverageBrightness() {

  long sum = 0;

  int count = 0;



  for (int y = 10; y < HEIGHT - 10; y += 4) {

    for (int x = 10; x < WIDTH - 10; x += 4) {

      sum += getGray(x, y);

      count++;

    }

  }



  return sum / count;

}



int countDarkPixels(

  int xStart,

  int yStart,

  int xEnd,

  int yEnd,

  int threshold

) {

  int count = 0;



  for (int y = yStart; y < yEnd; y += 2) {

    for (int x = xStart; x < xEnd; x += 2) {

      if (getGray(x, y) < threshold) {

        count++;

      }

    }

  }



  return count;

}



void setup() {

  Serial.begin(115200);



  if (!Camera.begin(QQVGA, RGB565, 1)) {

    Serial.println("Kamerafehler");



    while (true) {

    }

  }



  Serial.println("Kamera gestartet");

}



void loop() {

  Camera.readFrame(frameBuffer);



  int average = getAverageBrightness();

  int threshold = average - 50;



  if (threshold < 30) {

    threshold = 30;

  }



  if (threshold > 150) {

    threshold = 150;

  }



  int oben = countDarkPixels(55, 5, 105, 40, threshold);

  int unten = countDarkPixels(55, 80, 105, 115, threshold);

  int links = countDarkPixels(5, 35, 50, 85, threshold);

  int rechts = countDarkPixels(110, 35, 155, 85, threshold);



  int values[4] = {oben, unten, links, rechts};

  const char* commands[4] = {"OBEN", "UNTEN", "LINKS", "RECHTS"};



  int bestIndex = 0;

  int bestValue = values[0];

  int secondValue = 0;



  for (int i = 1; i < 4; i++) {

    if (values[i] > bestValue) {

      secondValue = bestValue;

      bestValue = values[i];

      bestIndex = i;

    } else if (values[i] > secondValue) {

      secondValue = values[i];

    }

  }



  Serial.print("Helligkeit: ");

  Serial.print(average);

  Serial.print(" | Grenzwert: ");

  Serial.print(threshold);

  Serial.print(" | O: ");

  Serial.print(oben);

  Serial.print(" | U: ");

  Serial.print(unten);

  Serial.print(" | L: ");

  Serial.print(links);

  Serial.print(" | R: ");

  Serial.print(rechts);

  Serial.print(" | ");



  if (bestValue >= 50 && bestValue - secondValue >= 25) {

    Serial.println(commands[bestIndex]);

  } else {

    Serial.println("KEINE EINDEUTIGE KARTE");

  }



  delay(300);

}

