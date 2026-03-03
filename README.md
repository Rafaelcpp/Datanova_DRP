\#  Disaster Recovery Plan — DataNova Solutions

\### Massive Data Load Failure · MySQL · `proyecto\_tienda\_abarrotes`



!\[MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=flat\&logo=mysql\&logoColor=white)

!\[Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat\&logo=python\&logoColor=white)

!\[Windows](https://img.shields.io/badge/Platform-Windows-0078D6?style=flat\&logo=windows\&logoColor=white)

!\[Records](https://img.shields.io/badge/Records\_Recovered-5%2C000%2C000-28a745?style=flat)

!\[Status](https://img.shields.io/badge/DRP\_Status-Resolved-success?style=flat)



\## Project Overview



Full Disaster Recovery Plan executed after a bulk ingestion failure of 5M records

into `ventas\_ticket` in `proyecto\_tienda\_abarrotes`. Root cause: MySQL misconfiguration.

Recovery used Python file segmentation + .bat automation.



> Duration: ~1h 45min · Records recovered: 5,000,000 · Batches: 50 · Integrity: ✅ Validated



\## Problem Statement

```sql

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ventas\_masivas.txt'

INTO TABLE ventas\_ticket FIELDS TERMINATED BY '|';

-- ERROR: secure\_file\_priv / max\_allowed\_packet / local\_infile

```



\##  Root Cause



| Parameter | Problem | Fix |

|---|---|---|

| `local\_infile` | `0` — disabled | Set to `1` |

| `secure\_file\_priv` | Wrong path | `C:/ProgramData/MySQL/MySQL Server 8.0/Uploads` |

| `max\_allowed\_packet` | `4M` default | `1G` |



\##  DRP Workflow (9 Steps)



| # | Activity | File | Time | Owner |

|---|---|---|---|---|

| 1 | Detect failure | `Mostrar\_error.sql` | 9:00–9:05 | System DBA |

| 2 | Activate DRP / notify team | — | 9:06–9:08 | DB Analyst |

| 3 | Fix MySQL config (`my.ini`) | `my.ini` + restart | 9:09–9:19 | System DBA |

| 4 | Create working folder | `mkdir` | 9:20–9:25 | Backend Dev |

| 5 | Split source file into 50 parts | `dividir\_txt.py` | 9:26–9:41 | Backend Dev |

| 6 | Build `.bat` loader | `Load.bat` | 9:42–9:52 | DBA |

| 7 | Execute batch load | `Load.bat` | 9:53–10:23 | DBA |

| 8 | Verify record count + integrity | SQL scripts | 10:24–10:34 | DB Analyst |

| 9 | Close \& document incident | `DRP.pdf` | 10:35–10:45 | DBA + Analyst |



\##  Repo Structure

```

datanova-drp/

├── scripts/

│   ├── crear\_txt\_registros.py   # Generates 5M records → ventas\_masivas.txt

│   ├── dividir\_txt.py           # Splits into 50 × 100k batch files

│   └── Load.bat                 # Auto-imports all batches into MySQL

├── sql/

│   ├── Generacion\_de\_base\_de\_datos.sql  # ventas\_ticket schema

│   ├── Mostrar\_error.sql                # Reproduces original failure

│   ├── 01\_pre\_load\_validation.sql

│   ├── 02\_post\_load\_verification.sql

│   └── 03\_data\_integrity\_checks.sql

├── docs/DRP.pdf

├── config/my.ini.example

└── README.md

```



\##  Verification

```sql

SELECT COUNT(\*) FROM ventas\_ticket;   -- Expected: 5,000,000

CHECK TABLE ventas\_ticket;

```



\##  Results



| Metric | Value |

|---|---|

| Records loaded | 5,000,000 |

| Batch size | 100,000 / file |

| Total batches | 50 |

| Load time | ~30 min |

| Duplicates | 0 |

| Data integrity | ✅ Passed |

