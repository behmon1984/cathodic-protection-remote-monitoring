# Cathodic protection remote monitoring station (2017-2018)

A remote monitoring unit for cathodic protection (CP) stations: the rectifier cabinets that
feed impressed current into buried pipelines, tanks and other steel structures.

<p align="center"><img src="media/cabinet-front.jpg" width="620" alt="Prototype cabinet front panel"></p>

A CP rectifier usually sits in a small cabinet far from any office. If its mains supply
fails, a fuse blows or the output drifts, the pipe loses protection and nobody knows until
the next field survey, weeks or months later. This unit stays in the cabinet, measures the
station continuously and reports to a central panel:

1. An analog front end (resistor dividers, current sensors, opto-isolated digital inputs and
   relays) brings the station's signals to a TI ADC board.
2. An industrial PC motherboard in the cabinet runs a LabVIEW program that samples the
   signals at fixed intervals and logs them to a local MariaDB database.
3. A cellular modem on the board's M.2 slot gives Windows a built-in internet connection.
4. A LabVIEW web service publishes the live values and the history, and a browser front end
   shows every station on one map with its status, voltage and current.

The project was built and tested on a prototype cabinet but never sold.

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

Digital inputs: transformer door, AC fuse, DC fuse, main breaker; relay outputs are driven from the
panel. A panel power meter also gives active, reactive and apparent power and
frequency of the mains supply, and the rectifier output ripple is computed from the
samples. Details are in [`docs/cp-signals.docx`](docs/cp-signals.docx) and the
resistor divider calibration sheet.

## Station panel

<p align="center"><img src="media/station-panel.png" width="420" alt="LabVIEW station panel"></p>

The station panel (`labview/WebService/MainPanel.vi`), labels in Persian:

- Top row: transformer door (closed), DC fuse, AC fuse and main power (connected).
- Left: mains voltage, current, active, reactive and apparent power, frequency; below it the
  potential at the drain (injection) point on a -3 to +3 V gauge.
- Right: rectifier output voltage and current gauges and the ripple.
- Bottom: ambient and transformer oil temperature.

The offline views (`offlineGraph_*.vi`, `offlineData_*.vi`) plot the logged history of the
rectifier, test point and temperature channels, and list alarms.

## Database

[`database/cathodicDB.sql`](database/cathodicDB.sql) creates the MariaDB schema: one table
per signal group (`ac`, `rectifier`, `tp` test point, `temp`, `signals` for digital inputs),
each row keyed by station (`cpID`) and time (`mtime`), plus `cpstations` with each
station's name, IP address, position on the overview map and status. It ships with five
synthetic demo stations.

## Repository layout

| Path | Contents |
| --- | --- |
| `labview/WebService/` | Main LabVIEW project `Cathodic Monitoring.lvproj`: acquisition VIs (`readVoltage`, `readCurrent`, `readRectVoltage(C2V)`, `readTemperature`, `readPowerMeter`, digital I/O), calibration, database logging (`db/`), offline graphs, the station panel and the map markers (`Controls/xMarker`). |
| `labview/WebUI/`, `labview/ServerWeb/` | Browser front end (LabVIEW NXG Web Module). |
| `labview/_Addons/` | `dbConnectivity` helpers and `DBUnicode`, a small .NET helper for Unicode text in the database. |
| `database/` | MariaDB schema with demo stations. |
| `hardware/pcb/` | Altium project of the distribution / protection board and the resistor divider board, version with relays (1397-03-21 = June 2018). |
| `hardware/enclosure-40x30/`, `hardware/enclosure-25x25/` | SolidWorks models of two cabinet layouts: DIN rail, power meter, relays, terminals, temperature transmitter, main board. |
| `docs/` | Signal list, resistor divider calibration, the voltage-to-current conversion note. |
| `media/` | Images used in this README. |

## Running

1. Create the database: `mysql -u root -p < database/cathodicDB.sql`. The VIs expect MariaDB
   on `localhost`, database `cathodicdb`, ODBC driver "MariaDB ODBC 3.0 Driver"; some use
   port 3307.
   The VIs ship with the development login `root` / `root`; change it for any real use.
2. Open `labview/WebService/Cathodic Monitoring.lvproj` in LabVIEW 2018 with DAQmx.

The map overview of the original installation is not included. It used a satellite image
that cannot be redistributed. `xMarker` places the station markers on any background
image using `Pos_Top` / `Pos_Left` from `cpstations`.

## Related

[Cathodic protection field datalogger](https://github.com/behmon1984/cathodic-protection-field-datalogger)
is the handheld counterpart for routine surveys of test points along the line.

## Licence

- Code (`labview/`, `database/`): MIT, see [`LICENSE`](LICENSE).
- Hardware (`hardware/`): CC BY-SA 4.0.
- Documentation and images: CC BY 4.0.
