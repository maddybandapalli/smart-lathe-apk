#!/bin/sh
# Bundles the TFLite WASM runtime and your trained model into the app so it works offline, fully on the phone.
mkdir -p www/lib www/models
D=node_modules/@tensorflow
cp $D/tfjs-core/dist/tf-core.min.js $D/tfjs-backend-cpu/dist/tf-backend-cpu.min.js $D/tfjs-tflite/dist/tf-tflite.min.js www/lib/ \
  || echo "WARNING: TF.js files not found; the app will fall back to demo/backend mode"
cp $D/tfjs-tflite/dist/*.wasm www/lib/ 2>/dev/null || true
cp model/tool_wear_mobilenetv3_quant.tflite www/models/
