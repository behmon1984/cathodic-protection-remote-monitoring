# Cathodic protection remote monitoring station (2017-2018)

A remote monitoring unit for cathodic protection (CP) stations: the rectifier cabinets that
feed impressed current into buried pipelines, tanks and other steel structures.

An industrial PC motherboard in the station cabinet reads the station's signals through an
analog front end (TI ADC board with resistor dividers and opto-isolated I/O). A LabVIEW
program samples them at fixed intervals and stores them in a local MariaDB database. A
cellular modem on the board's M.2 slot gives Windows an internet connection, and the
station publishes its data through a LabVIEW web service to a central monitoring panel.

The project was built and tested but never sold.

## Signals

| Signal | Range | Resolution |
| --- | --- | --- |
| AC mains voltage | 0-230 V | 1 V |
| AC mains current | 0-15 A | 0.01 A |
| Rectifier DC voltage | 0-100 V | 0.01 V |
| Rectifier DC current | 0-30 A | 0.01 A |
| Pipe-to-soil potential (2 channels) | 0 to -3.3 V | 0.001 V |
| Ambient temperature | -20 to 70 °C | 1 °C |
| Transformer oil temperature | -20 to 70 °C | 0.1 °C |

Plus digital inputs (door, AC and DC fuses, main breaker) and relay outputs.
See [`docs/cp-signals.docx`](docs/cp-signals.docx) and the resistor divider calibration
sheet.

## Repository layout

| Path | Contents |
| --- | --- |
| `labview/WebService/` | Main LabVIEW project `Cathodic Monitoring.lvproj`: acquisition VIs (`readVoltage`, `readCurrent`, `readRectVoltage(C2V)`, `readTemperature`, `readPowerMeter`, digital I/O), database logging, offline graphs, main panel and the web service. |
| `labview/WebUI/`, `labview/ServerWeb/` | Browser front end (LabVIEW NXG Web Module). |
| `labview/_Addons/` | `dbConnectivity` helpers and `DBUnicode`, a small .NET helper for Unicode text in the database. |
| `database/cathodicDB.sql` | MariaDB schema (`ac`, `rectifier`, `tp`, `temp`, `signals`, `cpstations`) with five synthetic demo stations. |
| `hardware/pcb/` | Altium project of the distribution / protection board and resistor divider, version with relays (1397-03-21). |
| `hardware/enclosure-*/` | SolidWorks models of two cabinet layouts (40x30 and 25x25 cm). |

## Running

1. Create the database: `mysql -u root -p < database/cathodicDB.sql` (the VIs expect MariaDB
   on `localhost`, database `cathodicdb`, ODBC driver "MariaDB ODBC 3.0 Driver").
   The VIs ship with the development login `root` / `root`; change it for any real use.
2. Open `labview/WebService/Cathodic Monitoring.lvproj` in LabVIEW 2018 with DAQmx.

The map view of the original installation is not included.

## Licence

- Code (`labview/`, `database/`): MIT, see [`LICENSE`](LICENSE).
- Hardware (`hardware/`): CC BY-SA 4.0.
- Documentation: CC BY 4.0.
