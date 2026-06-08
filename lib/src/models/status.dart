/// Printer status models for Datecs SK1-21.
/// Based on FP_Protocol_EN.pdf - Status byte definitions.
library;

/// Parsed printer status from the 8 status bytes.
class PrinterStatus {
  /// Creates a [PrinterStatus] with all flags defaulting to `false`.
  const PrinterStatus({
    // S0
    this.syntaxError = false,
    this.invalidCommand = false,
    this.clockNotSet = false,
    this.commandNotPermitted = false,
    this.generalError = false,
    // S1
    this.printerOverflow = false,
    this.commandBufferFull = false,
    this.printingDenied = false,
    this.zeroNotResettable = false,
    this.printerBufferFull = false,
    // S2
    this.paperOut = false,
    this.paperNearEnd = false,
    this.printHeadOverheat = false,
    this.coverOpen = false,
    // S3
    this.nonFiscalReceiptOpen = false,
    this.fiscalReceiptOpen = false,
    this.vatRatesProgrammed = false,
    this.printError = false,
    this.lessThan50ZReports = false,
    // S4
    this.fiscalized = false,
    this.serialNumberSet = false,
    this.taxNumberSet = false,
    this.fiscalMemoryReady = false,
    this.fiscalMemoryNearFull = false,
    this.fiscalMemoryFull = false,
    this.serviceRequired = false,
    // S5
    this.displayConnected = false,
    this.drawerOpen = false,
    this.externalDeviceConnected = false,
  });

  /// Parse status from 8 status bytes.
  factory PrinterStatus.fromBytes(List<int> bytes) {
    if (bytes.length < 6) {
      return const PrinterStatus();
    }

    final s0 = bytes[0];
    final s1 = bytes[1];
    final s2 = bytes[2];
    final s3 = bytes[3];
    final s4 = bytes[4];
    final s5 = bytes[5];

    return PrinterStatus(
      // S0
      syntaxError: (s0 & 0x01) != 0,
      invalidCommand: (s0 & 0x02) != 0,
      clockNotSet: (s0 & 0x04) != 0,
      commandNotPermitted: (s0 & 0x10) != 0,
      generalError: (s0 & 0x20) != 0,
      // S1
      printerOverflow: (s1 & 0x01) != 0,
      commandBufferFull: (s1 & 0x02) != 0,
      printingDenied: (s1 & 0x04) != 0,
      zeroNotResettable: (s1 & 0x08) != 0,
      printerBufferFull: (s1 & 0x10) != 0,
      // S2
      paperOut: (s2 & 0x01) != 0,
      paperNearEnd: (s2 & 0x02) != 0,
      printHeadOverheat: (s2 & 0x04) != 0,
      coverOpen: (s2 & 0x20) != 0,
      // S3
      nonFiscalReceiptOpen: (s3 & 0x01) != 0,
      fiscalReceiptOpen: (s3 & 0x02) != 0,
      vatRatesProgrammed: (s3 & 0x08) != 0,
      printError: (s3 & 0x10) != 0,
      lessThan50ZReports: (s3 & 0x20) != 0,
      // S4
      fiscalized: (s4 & 0x01) != 0,
      serialNumberSet: (s4 & 0x02) != 0,
      taxNumberSet: (s4 & 0x04) != 0,
      fiscalMemoryReady: (s4 & 0x08) != 0,
      fiscalMemoryNearFull: (s4 & 0x10) != 0,
      fiscalMemoryFull: (s4 & 0x20) != 0,
      serviceRequired: (s4 & 0x40) != 0,
      // S5
      displayConnected: (s5 & 0x01) != 0,
      drawerOpen: (s5 & 0x02) != 0,
      externalDeviceConnected: (s5 & 0x04) != 0,
    );
  }

  // Status byte 0 (S0)
  /// Printer received a command with invalid syntax (S0 bit 0).
  final bool syntaxError;

  /// Printer received an unrecognised or unsupported command code (S0 bit 1).
  final bool invalidCommand;

  /// Real-time clock has not been set; fiscal operations are blocked (S0 bit 2).
  final bool clockNotSet;

  /// The issued command is not permitted in the current printer mode (S0 bit 4).
  final bool commandNotPermitted;

  /// A general (unspecified) hardware or firmware error has occurred (S0 bit 5).
  final bool generalError;

  // Status byte 1 (S1)
  /// Internal counter or accumulator has overflowed its maximum value (S1 bit 0).
  final bool printerOverflow;

  /// The command receive buffer is full; no more commands can be accepted (S1 bit 1).
  final bool commandBufferFull;

  /// Printing is currently denied due to an active fault condition (S1 bit 2).
  final bool printingDenied;

  /// The daily Z-report total cannot be reset because it is already zero (S1 bit 3).
  final bool zeroNotResettable;

  /// The internal print data buffer is full; further data must wait (S1 bit 4).
  final bool printerBufferFull;

  // Status byte 2 (S2)
  /// Paper roll is absent or exhausted; printing is impossible (S2 bit 0).
  final bool paperOut;

  /// Paper roll is running low and will soon need replacement (S2 bit 1).
  final bool paperNearEnd;

  /// Print head temperature exceeds safe operating limit; printing suspended (S2 bit 2).
  final bool printHeadOverheat;

  /// The printer cover/lid is open; printing cannot proceed (S2 bit 5).
  final bool coverOpen;

  // Status byte 3 (S3)
  /// A non-fiscal (plain) receipt is currently open and not yet closed (S3 bit 0).
  final bool nonFiscalReceiptOpen;

  /// A fiscal receipt is currently open and has not yet been closed (S3 bit 1).
  final bool fiscalReceiptOpen;

  /// VAT rates have been programmed into the printer's fiscal memory (S3 bit 3).
  final bool vatRatesProgrammed;

  /// A print mechanism error occurred during the last print operation (S3 bit 4).
  final bool printError;

  /// Fewer than 50 Z-reports remain before fiscal memory is full (S3 bit 5).
  final bool lessThan50ZReports;

  // Status byte 4 (S4)
  /// The printer has been fiscalized (registered with the tax authority) (S4 bit 0).
  final bool fiscalized;

  /// The device serial number has been programmed into fiscal memory (S4 bit 1).
  final bool serialNumberSet;

  /// The taxpayer identification number has been programmed (S4 bit 2).
  final bool taxNumberSet;

  /// The fiscal memory module is present and ready for use (S4 bit 3).
  final bool fiscalMemoryReady;

  /// Fiscal memory is nearly full; fewer than 50 report slots remain (S4 bit 4).
  final bool fiscalMemoryNearFull;

  /// Fiscal memory is completely full; Z-reports can no longer be stored (S4 bit 5).
  final bool fiscalMemoryFull;

  /// A service technician visit is required for maintenance or repair (S4 bit 6).
  final bool serviceRequired;

  // Status byte 5 (S5)
  /// An external customer display is connected and active (S5 bit 0).
  final bool displayConnected;

  /// The cash drawer is currently open (S5 bit 1).
  final bool drawerOpen;

  /// An external peripheral device (e.g. barcode scanner) is connected (S5 bit 2).
  final bool externalDeviceConnected;

  /// Check if printer has any error condition.
  bool get hasError =>
      syntaxError ||
      invalidCommand ||
      clockNotSet ||
      commandNotPermitted ||
      generalError ||
      printerOverflow ||
      printError ||
      printHeadOverheat;

  /// Check if printer is ready to print.
  bool get isReady =>
      !paperOut && !coverOpen && !printHeadOverheat && !hasError;

  /// Check if a receipt is currently open.
  bool get receiptOpen => fiscalReceiptOpen || nonFiscalReceiptOpen;

  @override
  String toString() => '''
PrinterStatus(
  hasError: $hasError, isReady: $isReady,
  fiscalReceiptOpen: $fiscalReceiptOpen,
  nonFiscalReceiptOpen: $nonFiscalReceiptOpen,
  paperOut: $paperOut, paperNearEnd: $paperNearEnd,
  fiscalized: $fiscalized, drawerOpen: $drawerOpen
)''';
}

/// Receipt status information (Command 76 response).
class ReceiptStatus {
  /// Creates a [ReceiptStatus] with all fields at default/empty values.
  const ReceiptStatus({
    this.isOpen = false,
    this.salesCount = 0,
    this.subtotal = 0.0,
    this.isFiscal = false,
    this.receiptNumber = 0,
  });

  /// Parse from command 76 response.
  factory ReceiptStatus.fromResponse(String response) {
    final parts = response.split('\t');
    return ReceiptStatus(
      isOpen: parts.isNotEmpty && parts[0] == '1',
      salesCount: parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0,
      subtotal: parts.length > 2 ? double.tryParse(parts[2]) ?? 0.0 : 0.0,
      isFiscal: parts.length > 3 && parts[3] == '1',
      receiptNumber: parts.length > 4 ? int.tryParse(parts[4]) ?? 0 : 0,
    );
  }

  /// True if receipt is open.
  final bool isOpen;

  /// Number of sales in current receipt.
  final int salesCount;

  /// Current subtotal.
  final double subtotal;

  /// Is it a fiscal receipt.
  final bool isFiscal;

  /// Receipt number.
  final int receiptNumber;

  @override
  String toString() =>
      'ReceiptStatus(open: $isOpen, sales: $salesCount, subtotal: $subtotal)';
}

/// Current receipt information (Command 103 response).
class ReceiptInfo {
  /// Creates a [ReceiptInfo] with all fields at default/empty values.
  const ReceiptInfo({
    this.isOpen = false,
    this.salesCount = 0,
    this.subtotalNet = 0.0,
    this.totalVat = 0.0,
    this.totalGross = 0.0,
    this.receiptNumber = 0,
    this.uniqueSaleNumber = '',
  });

  /// Parse from command 103 response.
  factory ReceiptInfo.fromResponse(String response) {
    final parts = response.split('\t');
    return ReceiptInfo(
      isOpen: parts.isNotEmpty && parts[0] == '1',
      salesCount: parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0,
      subtotalNet: parts.length > 2 ? double.tryParse(parts[2]) ?? 0.0 : 0.0,
      totalVat: parts.length > 3 ? double.tryParse(parts[3]) ?? 0.0 : 0.0,
      totalGross: parts.length > 4 ? double.tryParse(parts[4]) ?? 0.0 : 0.0,
      receiptNumber: parts.length > 5 ? int.tryParse(parts[5]) ?? 0 : 0,
      uniqueSaleNumber: parts.length > 6 ? parts[6] : '',
    );
  }

  /// True if receipt is open.
  final bool isOpen;

  /// Number of sales.
  final int salesCount;

  /// Subtotal without VAT.
  final double subtotalNet;

  /// Total VAT.
  final double totalVat;

  /// Total with VAT.
  final double totalGross;

  /// Fiscal receipt number.
  final int receiptNumber;

  /// Unique sale number (USN).
  final String uniqueSaleNumber;

  @override
  String toString() =>
      'ReceiptInfo(open: $isOpen, total: $totalGross, usn: $uniqueSaleNumber)';
}

/// Printer mode for Command 149.
enum PrinterMode {
  /// Normal operation mode.
  normal(0),

  /// Programming mode.
  programming(1),

  /// Service mode.
  service(2),

  /// Fiscalization mode.
  fiscalization(3);

  /// Creates a [PrinterMode] with the given protocol [code].
  const PrinterMode(this.code);

  /// The numeric code sent in Command 149 to select this mode.
  final int code;
}

/// Diagnostic information (Command 90 response).
class DiagnosticInfo {
  /// Creates a [DiagnosticInfo] with all fields at default/empty values.
  const DiagnosticInfo({
    this.firmwareVersion = '',
    this.firmwareDate = '',
    this.serialNumber = '',
    this.fiscalMemorySerial = '',
    this.totalRam = 0,
    this.freeRam = 0,
    this.model = '',
    this.checksum = '',
    this.codepage = '',
    this.countryCode = '',
  });

  /// Parse from command 90 response.
  factory DiagnosticInfo.fromResponse(String response) {
    final parts = response.split('\t');
    return DiagnosticInfo(
      firmwareVersion: parts.isNotEmpty ? parts[0] : '',
      firmwareDate: parts.length > 1 ? parts[1] : '',
      serialNumber: parts.length > 2 ? parts[2] : '',
      fiscalMemorySerial: parts.length > 3 ? parts[3] : '',
      totalRam: parts.length > 4 ? int.tryParse(parts[4]) ?? 0 : 0,
      freeRam: parts.length > 5 ? int.tryParse(parts[5]) ?? 0 : 0,
      model: parts.length > 6 ? parts[6] : '',
      checksum: parts.length > 7 ? parts[7] : '',
      codepage: parts.length > 8 ? parts[8] : '',
      countryCode: parts.length > 9 ? parts[9] : '',
    );
  }

  /// Firmware version.
  final String firmwareVersion;

  /// Firmware date.
  final String firmwareDate;

  /// Device serial number.
  final String serialNumber;

  /// Fiscal memory serial number.
  final String fiscalMemorySerial;

  /// Total RAM in bytes.
  final int totalRam;

  /// Free RAM in bytes.
  final int freeRam;

  /// Printer model.
  final String model;

  /// Checksum.
  final String checksum;

  /// Codepage.
  final String codepage;

  /// Country code.
  final String countryCode;

  /// Percentage of RAM used.
  double get ramUsagePercent =>
      totalRam > 0 ? ((totalRam - freeRam) / totalRam) * 100 : 0.0;

  @override
  String toString() =>
      'DiagnosticInfo(model: $model, fw: $firmwareVersion, sn: $serialNumber)';
}
