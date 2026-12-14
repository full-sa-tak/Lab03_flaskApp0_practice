#!/bin/sh

app="flaskapp0-practice"
docker build -t ${app} .
docker run -p 56733:8000 -d \
  --name=${app} \
  -v "$PWD":/flask_app ${app}
