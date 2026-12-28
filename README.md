\# Day 28 – Docker Multi-Stage Builds | StudentHub



\## Project Overview

This project demonstrates Docker Multi-Stage Builds by creating and deploying a simple StudentHub website using Node.js and Nginx.



The project compares a Single-Stage Docker Build with a Multi-Stage Docker Build to understand how multi-stage builds reduce the final Docker image size.



\## Technologies Used

\- Docker

\- Docker Desktop

\- Node.js

\- Nginx

\- HTML

\- JavaScript

\- Windows PowerShell



\## Project Structure

```text

Day28-Docker-MultiStage-StudentHub/

│

├── src/

│   └── index.html

├── build.js

├── Dockerfile

├── single-stage.Dockerfile

├── default.conf

└── README.md

```



\## Multi-Stage Build

The first stage uses Node.js to build the website.



The second stage uses Nginx to serve the generated website files.



Node.js is not included in the final runtime image.



Build:

```powershell

docker build -t studenthub-multistage:v1 .

```



Run:

```powershell

docker run -d --name studenthub-multistage-container -p 8080:80 studenthub-multistage:v1

```



Open: http://localhost:8080



\## Single-Stage Build

This build includes both Node.js and Nginx in the final image.



Build:

```powershell

docker build -f single-stage.Dockerfile -t studenthub-single-stage:v1 .

```



Run:

```powershell

docker run -d --name studenthub-single-stage-container -p 8081:80 studenthub-single-stage:v1

```



Open: http://localhost:8081



\## Image Size Comparison



| Build Type | Image Size |

|---|---:|

| Single-Stage | 242 MB |

| Multi-Stage | 102 MB |



\*\*Result:\*\* The Multi-Stage image uses approximately 57.9% less disk space in this experiment.



\## Key Learnings

\- Understanding Docker Multi-Stage Builds.

\- Using Node.js as a builder stage.

\- Using Nginx as the final production runtime.

\- Removing unnecessary build tools from the final image.

\- Comparing Docker image sizes.

\- Running and testing containers on different ports.



\## Author

Rushikesh Parekar



Aspiring DevOps Engineer | AWS and Docker Learner

