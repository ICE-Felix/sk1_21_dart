/// Configuration for Datecs SK1-21 printer communication.
library;

/// Transport type for printer connection.
enum TransportProtocol {
  /// RS232 serial connection (COM port).
  rs232,

  /// TCP/IP network connection.
  tcpip,
}

/// Configuration for RS232 connection.
class Rs232Config {
  /// Creates an RS232 connection configuration for the specified [comPort]
  /// and optional [baudRate] (defaults to 115200 as required by the SK1-21).
  const Rs232Config({
    required this.comPort,
    this.baudRate = 115200,
  });

  /// COM port number (e.g.: 4 for COM4).
  final int comPort;

  /// Baud rate.
  /// Default: 115200 for SK1-21.
  final int baudRate;

  @override
  String toString() => 'Rs232Config(COM$comPort, $baudRate baud)';
}

/// Configuration for TCP/IP connection.
class TcpIpConfig {
  /// Creates a TCP/IP connection configuration for the given [address]
  /// and optional [port] (defaults to 3999, the DUDE server default).
  const TcpIpConfig({
    required this.address,
    this.port = 3999,
  });

  /// IP address of printer or LDREST server.
  final String address;

  /// TCP port.
  /// Default: 3999 for DUDE server.
  final int port;

  @override
  String toString() => 'TcpIpConfig($address:$port)';
}

/// Information about connected Datecs device.
class DeviceInfo {
  /// Creates a [DeviceInfo] snapshot populated from the device identification
  /// response, capturing [model], [serialNumber], [firmwareVersion],
  /// [codePage], [distributor], and whether the unit is a [isFiscalPrinter].
  const DeviceInfo({
    required this.model,
    required this.serialNumber,
    required this.firmwareVersion,
    required this.codePage,
    required this.distributor,
    required this.isFiscalPrinter,
  });

  /// Device model (e.g.: SK1-21).
  final String model;

  /// Serial number.
  final String serialNumber;

  /// Firmware version.
  final String firmwareVersion;

  /// Code page used (e.g.: 1251).
  final String codePage;

  /// Distributor.
  final String distributor;

  /// True if it's a fiscal printer.
  final bool isFiscalPrinter;

  @override
  String toString() => '''
DeviceInfo(
  model: $model,
  serialNumber: $serialNumber,
  firmwareVersion: $firmwareVersion,
  codePage: $codePage,
  distributor: $distributor,
  isFiscalPrinter: $isFiscalPrinter
)''';
}
