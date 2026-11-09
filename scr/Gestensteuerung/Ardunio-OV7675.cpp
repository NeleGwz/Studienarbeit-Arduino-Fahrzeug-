#include <Gestensteuerung-Fahrzeug_inferencing.h> //Eigene Libary mit unserem Modell
#include <Arduino_OV767X.h>

#define CAMERA_WIDTH 160
#define CAMERA_HEIGHT 120

#define MODEL_WIDTH EI_CLASSIFIER_INPUT_WIDTH
#define MODEL_HEIGHT EI_CLASSIFIER_INPUT_HEIGHT

const float CONFIDENCE_THRESHOLD = 0.80f;

static uint16_t cameraBuffer[CAMERA_WIDTH * CAMERA_HEIGHT];
static uint32_t modelBuffer[MODEL_WIDTH * MODEL_HEIGHT];


uint32_t rgb565ToRgb888(uint16_t pixel) {

    uint8_t red = ((pixel >> 11) & 0x1F) << 3;
    uint8_t green = ((pixel >> 5) & 0x3F) << 2;
    uint8_t blue = (pixel & 0x1F) << 3;

    return ((uint32_t)red << 16) |
           ((uint32_t)green << 8) |
           blue;
}


void resizeImageForModel() {

    const int cropSize = CAMERA_HEIGHT;
    const int cropX = (CAMERA_WIDTH - cropSize) / 2;
    const int cropY = 0;

    for (int targetY = 0; targetY < MODEL_HEIGHT; targetY++) {

        int sourceY =
            cropY + (targetY * cropSize) / MODEL_HEIGHT;

        for (int targetX = 0; targetX < MODEL_WIDTH; targetX++) {

            int sourceX =
                cropX + (targetX * cropSize) / MODEL_WIDTH;

            uint16_t pixel =
                cameraBuffer[sourceY * CAMERA_WIDTH + sourceX];

            modelBuffer[targetY * MODEL_WIDTH + targetX] =
                rgb565ToRgb888(pixel);
        }
    }
}


int getImageData(size_t offset, size_t length, float *outPtr) {

    if ((offset + length) > (MODEL_WIDTH * MODEL_HEIGHT)) {
        return -1;
    }

    for (size_t i = 0; i < length; i++) {
        outPtr[i] = (float)modelBuffer[offset + i];
    }

    return 0;
}


void setup() {

    Serial.begin(115200);

    unsigned long startTime = millis();

    while (!Serial && millis() - startTime < 10000) {
        delay(10);
    }

    Serial.println();
    Serial.println("Edge Impulse Gestenerkennung");
    Serial.println("Nano 33 BLE Sense + OV7675");

    Serial.print("Modellgroesse: ");
    Serial.print(MODEL_WIDTH);
    Serial.print(" x ");
    Serial.println(MODEL_HEIGHT);

    if (!Camera.begin(QQVGA, RGB565, 1)) {

        Serial.println(
            "FEHLER: Kamera konnte nicht gestartet werden."
        );

        while (true) {
            delay(1000);
        }
    }

    Serial.println("Kamera erfolgreich gestartet.");
}


void loop() {

    Camera.readFrame(cameraBuffer);


    resizeImageForModel();


    signal_t signal;

    signal.total_length =
        MODEL_WIDTH * MODEL_HEIGHT;

    signal.get_data =
        getImageData;


    ei_impulse_result_t result = {0};


    EI_IMPULSE_ERROR error =
        run_classifier(&signal, &result, false);


    if (error != EI_IMPULSE_OK) {

        Serial.print("Classifier Fehler: ");
        Serial.println(error);

        delay(1000);
        return;
    }


    float highestProbability = 0.0f;

    const char *detectedGesture = "Keine";


    Serial.println();
    Serial.println("--------------------------");
    Serial.println("Ergebnisse:");

    for (size_t i = 0;
         i < EI_CLASSIFIER_LABEL_COUNT;
         i++) {

        float probability =
            result.classification[i].value;


        Serial.print(
            result.classification[i].label
        );

        Serial.print(": ");

        Serial.println(
            probability,
            3
        );


        if (probability > highestProbability) {

            highestProbability =
                probability;

            detectedGesture =
                result.classification[i].label;
        }
    }


    Serial.println();


    if (highestProbability >= CONFIDENCE_THRESHOLD) {

        Serial.print("ERKANNT: ");

        Serial.print(
            detectedGesture
        );

        Serial.print(" | ");

        Serial.print(
            highestProbability * 100.0f,
            1
        );

        Serial.println("%");

    } else {

        Serial.print(
            "Keine sichere Geste | "
        );

        Serial.print(
            highestProbability * 100.0f,
            1
        );

        Serial.println("%");
    }


    Serial.println("--------------------------");

    delay(500);
}