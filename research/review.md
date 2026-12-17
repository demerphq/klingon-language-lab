# Can you diagnose these Perl errors in Klingon?

These are experimental translations. We would like to know what a
programmer would understand from each message. Please read the Klingon
first. In any language, say what happened and what you would change.
If more than one reading seems possible, please give both. Corrections
and examples of earlier usage are welcome.

The examples use invented inputs. Words such as `open` and `fork`
are literal Perl names. We are particularly interested in whether
the reader can recover the direction of an operation and distinguish
a requirement from a warning.

1. copy — yapbe' Dochmey lunoblu'bogh.
2. copy — 'Iq Dochmey lunoblu'bogh.
3. $/ — pagh SIqbogh De' SIqwI' cher net tuch.
4. log.txt choH rInmoHlaHbe' Perl. vummeH ta tu'lu'be'. ta tetlh DachoHpu''a'?
5. ta SeHwI' STDOUT poSmoHqa'lu'. DaH IN 'oH. laDmeH neH lo'lu'.
6. ta SeHwI' STDIN poSmoHqa'lu'. DaH LOG 'oH. ghItlhmeH neH lo'lu'.
7. read() — SoQmoHlu'pu'bogh ta SeHwI' LOG lo'lu'.
8. read() — poSmoHlu'pu'be'bogh ta SeHwI' LOG lo'lu'.
9. lughbe' UTF-8 ngutlh C2 41. taghmeH Hut'on 0xC2 tlha' 0x41. taHmeH Hut'on 'oHbe'. 2 poQlu'. 1 tu'lu'.
10. ngutlh mI' 0x110000 ngaSbe' Unicode. Perl latlh mIw poQlu'mo', Hoch patDaq QaplaHbe'.
11. ngutlh mI' 0x110000 ngaSbe' Unicode. chaq latlh patDaq Qapbe'.
12. Qapbe' fork. 5 lup pIq nIDqa' Perl.

<details>
<summary>Source readings and diagnostic IDs</summary>

1. Not enough arguments for copy (1404)
2. Too many arguments for copy (1405)
3. Setting $/ to a reference to zero is forbidden (1215/zero)
4. Cannot complete in-place edit of log.txt: Work file is missing - did you change directory? (1181/work_file_missing)
5. Filehandle STDOUT reopened as IN only for input (2079)
6. Filehandle STDIN reopened as LOG only for output (2080)
7. read() on closed filehandle LOG (2325/closed/filehandle/named/call)
8. read() on unopened filehandle LOG (2325/unopened/filehandle/named/call)
9. Malformed UTF-8 character: C2 41 (unexpected non-continuation byte 0x41, immediately after start byte 0xC2; need 2 bytes, got 1) (2311/none)
10. Code point 0x110000 is not Unicode, requires a Perl extension, and so is not portable (2357/none)
11. Code point 0x110000 is not Unicode, may not be portable (2358/none)
12. Can't fork, trying again in 5 seconds (2322)

</details>

## Where to discuss the draft

The [KLI mailing list](https://www.kli.org/activities/email-discussion-group/)
and [Discord](https://www.kli.org/activities/discord/) welcome language
questions. Ask for existing usage before proposing a concept through
the [word wish list](https://www.kli.org/chabal/). For the Perl
precedent see [yIghun](https://metacpan.org/dist/Lingua-tlhInganHol-yIghun).
The diagnostic IDs refer to the [XPerl study](README.md).
