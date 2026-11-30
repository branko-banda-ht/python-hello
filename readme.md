# Python-Hello project
---

* activate venv
python3 -m venv venv
source venv/bin/activate   # On Windows: venv\Scripts\activate

* prepare deps
pip install -r requirements.txt

* run
export PORT=8000 # On Windows: set PORT=8000 
python server.py

* one-liner run
SET PORT=8000 && SET NAME=Alice && python server.py


* Build and run:
docker build -t python-hello .
docker run -p 8000:8000 -e NAME=Alice python-hello
curl http://localhost:8000   # -> Hello, Alice!

Push commands for python-hello
1) Retrieve an authentication token and authenticate your Docker client to your registry. Use the AWS CLI:
```bash
aws ecr get-login-password --region eu-central-1 | docker login --username AWS --password-stdin 306385252932.dkr.ecr.eu-central-1.amazonaws.com
```
Note: If you receive an error using the AWS CLI, make sure that you have the latest version of the AWS CLI and Docker installed.

2) Build your Docker image using the following command. For information on building a Docker file from scratch see the instructions here . You can skip this step if your image is already built:
```bash
docker build -t python-hello .
```

3) After the build completes, tag your image so you can push the image to this repository:
```bash
docker tag python-hello:latest 306385252932.dkr.ecr.eu-central-1.amazonaws.com/python-hello:latest
```

4= Run the following command to push this image to your newly created AWS repository:
```bash
docker push 306385252932.dkr.ecr.eu-central-1.amazonaws.com/python-hello:latest
```