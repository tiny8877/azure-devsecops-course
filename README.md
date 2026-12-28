# Building a DevSecOps Pipeline in Azure

Lab files for a free video course in 17 short lectures, in English, with captions.

**Watch the free course:** [YouTube playlist, 17 videos](https://www.youtube.com/playlist?list=PLXBNOIwHrnUY)

> **Warning:** the demo code in this repository is vulnerable on purpose. Never deploy it.

## Who it is for

Developers, DevOps engineers and security testers who know basic Git and the command line.

## Lectures

| # | Lecture |
|---|---|
| 1 | The big picture |
| 2 | Azure Repos: protect the main branch |
| 3 | Azure Pipelines: the backbone |
| 4 | TruffleHog: find leaked secrets |
| 5 | OpenGrep: scan your own code |
| 6 | Grype: known vulnerabilities |
| 7 | Snyk: fix the dependency tree |
| 8 | Maven: build and test |
| 9 | Docker: build a secure image |
| 10 | Harbor: a private registry |
| 11 | Trivy: scan the finished image |
| 12 | DefectDojo: manage the findings |
| 13 | Deploy with Docker |
| 14 | Portainer: run and protect |
| 15 | Security gates that work |
| 16 | ZAP and Cosign: close the gaps |
| 17 | Final review and project |

## The lab files

| File | What it is | Lecture |
|---|---|---|
| `azure-pipelines.yml` | The security and build stages | 3 to 12 |
| `security/sql-injection.yaml` | The OpenGrep rule | 5 |
| `src/` | Demo code with a SQL injection | 5 |
| `pom.xml` | Dependencies, with an old Log4j version | 6 and 7 |
| `Dockerfile` | The hardened image | 9 |
| `upload-to-defectdojo.sh` | Sends the scan reports to DefectDojo | 12 |

- **The demo code is vulnerable on purpose.** It has a SQL injection and an old Log4j version. Never deploy it.
- **It is a target for the scanners, not a finished service.** To run the Build stage, use your own Java app that produces a runnable jar.
- **Change the examples.** Replace `harbor.example.com` and the variable group values with your own.
- **For the TruffleHog lecture,** commit a fake key yourself, then delete it in the next commit. Never use a real key.

### What was tested

- TruffleHog 3.101.0, OpenGrep 1.25.0 and Syft 1.58.0 were run on the demo code. Their results in the videos are real, shortened to fit the screen.
- The Grype, Snyk, Maven and Docker outputs are examples. The Azure, Harbor, DefectDojo, Portainer, ZAP and Cosign steps follow the tools' options, but were not run end to end.

Only scan systems that you own, or have written permission to test.

## About the videos

This course was made with the help of artificial intelligence, including the narration voice.
