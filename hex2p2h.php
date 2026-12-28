#!/usr/bin/php
<?php
  declare(strict_types=1);

  /**
   * Template függvény az Intel HEX fájlból kiolvasott adatok kezelésére.
   *
   * @param int    $address A memóriacím (egész számként, beleértve a kiterjesztett címtartományt is).
   * @param string $data    Az adatok bináris formátumban (bájtsorozat).
   */
  function handleHexData(int $address, string $data): void
  {
    // --- ITT KEZELD A BEOLVASOTT ADATOKAT ---
    
    // Példa: formázott kiírás a konzolra (cím hexában + adatok hexában)
    $hexAddress = sprintf('0x%08X', $address);
    $ha= str_split(bin2hex($data), 2);
    $hexBytes   = implode(' ', $ha);
    
    //echo "Cím: {$hexAddress} | Adat: {$hexBytes}\n";
    $i= 0;
    foreach ($ha as $v)
    {
        printf("%s //C %05X\n", $v, $address+$i/* + 0x10000*/);
        $i++;
    }
    // Megjegyzés: ha az egyes bájtokra egész számként van szükséged:
    // $bytes = unpack('C*', $data);
  }
  
  /**
   * Intel HEX fájl feldolgozó függvény.
   *
   * @param string   $filePath A beolvasandó .hex fájl elérési útja.
   * @param callable $callback A feldolgozó függvény (int $address, string $data).
   */
  function parseIntelHex(string $filePath, callable $callback): void
  {
    if (!is_readable($filePath)) {
      fwrite(STDERR, "Hiba: A fájl nem található vagy nem olvasható: {$filePath}\n");
      exit(1);
    }
    
    $content = file_get_contents($filePath);
    if ($content === false) {
      fwrite(STDERR, "Hiba: Nem sikerült beolvasni a fájlt.\n");
      exit(1);
    }
    
    // Többféle sorvégjel kezelése (Windows CRLF, Unix LF, régi Mac CR)
    $lines = preg_split('/\r\n|\r|\n/', $content);
    
    $baseAddress = 0; // Kiterjesztett cím (Extended Address)
    $lineNumber  = 0;
    
    foreach ($lines as $rawLine) {
      $lineNumber++;
      $line = trim($rawLine);
      
      // Üres sorok átugrása
      if ($line === '') {
        continue;
      }
      
      // Minden Intel HEX rekord kettősponttal kezdődik
      if ($line[0] !== ':') {
        fwrite(STDERR, "Figyelmeztetés ({$lineNumber}. sor): Érvénytelen rekordkezdet, kihagyva.\n");
        continue;
      }
      
      $hexString = substr($line, 1);
      
      // Csak páros számú hexadecimális karakter lehet
      if (strlen($hexString) < 10 || strlen($hexString) % 2 !== 0 || !ctype_xdigit($hexString)) {
        fwrite(STDERR, "Hiba ({$lineNumber}. sor): Érvénytelen formátum.\n");
        exit(1);
      }
      
      // A hex string konvertálása bájtok tömbjévé (1-től indexelve az unpack miatt)
      $bytes = array_values(unpack('C*', hex2bin($hexString)));
      $byteCount = $bytes[0];
      $expectedLength = 5 + $byteCount; // 1 (hossz) + 2 (cím) + 1 (típus) + N (adat) + 1 (checksum)
      //print_r($bytes);
      
      if (count($bytes) !== $expectedLength) {
        fwrite(STDERR, "Hiba ({$lineNumber}. sor): A bájtok száma nem egyezik a deklarált hosszal.\n");
        exit(1);
      }
      
      // Checksum (ellenőrző összeg) validálása: az összes bájt összegének modulo 256-ja 0 kell legyen
      $sum = array_sum($bytes);
      if (($sum & 0xFF) !== 0) {
        fwrite(STDERR, "Hiba ({$lineNumber}. sor): Checksum hiba!\n");
        exit(1);
      }
      
      $offset     = ($bytes[1] << 8) | $bytes[2];
      $recordType = $bytes[3];
      $dataBytes  = array_slice($bytes, 4, $byteCount);
      $binaryData = $byteCount > 0 ? pack('C*', ...$dataBytes) : '';
      
      switch ($recordType) {
        case 0x00: // Data Record (Adat)
          $fullAddress = $baseAddress + $offset;
          //print_r($binaryData);
          $callback($fullAddress, $binaryData);
          break;
	  
        case 0x01: // End Of File (Fájl vége)
          return;
	  
        case 0x02: // Extended Segment Address (20 bites címzés: adat << 4)
          if ($byteCount === 2) {
            $baseAddress = (($dataBytes[0] << 8) | $dataBytes[1]) << 4;
          }
          break;
	  
        case 0x04: // Extended Linear Address (32 bites címzés: adat << 16)
          if ($byteCount === 2) {
            $baseAddress = (($dataBytes[0] << 8) | $dataBytes[1]) << 16;
          }
          break;
	  
        case 0x03: // Start Segment Address
        case 0x05: // Start Linear Address
          // Végrehajtási kezdőcímek (általában adatfeldolgozáshoz nincs rájuk szükség)
          break;
	  
        default:
          fwrite(STDERR, "Figyelmeztetés ({$lineNumber}. sor): Ismeretlen rekordtípus (0x" . sprintf('%02X', $recordType) . ").\n");
          break;
      }
    }
  }
  
  // --- Főprogram (CLI belépési pont) ---
  
  if (PHP_SAPI !== 'cli') {
    die("Ezt a szkriptet csak parancssorból (PHP-CLI) lehet futtatni.\n");
  }
  
  if ($argc < 2) {
    fwrite(STDERR, "Használat: php {$argv[0]} <fajlnev.hex>\n");
    exit(1);
  }
  
  $inputFile = $argv[1];
  parseIntelHex($inputFile, 'handleHexData');
?>
