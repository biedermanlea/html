#!/bin/bash


# Daten aus der Datei lesen
DATEI_PFAD="../Bewertungen.txt"

### Ausgabe, die dem Browser übermittelt wird 
echo "Content-type: text/html"
echo ""
echo "<html><head>"
echo "<link rel=\"stylesheet\" href=\"../css/style.css\">"
echo "<title>Vermisste Tiere </title>"
echo "</head>"
echo "<body>"
echo "<header> <h1>Vermisste Tiere</h1> </header>"
echo "<section>"
echo "<p>"
cat "$DATEI_PFAD" | sed 's/$/<br>/'
echo "</p></section>"
echo "<section><p>Zur&uuml;ck zur <a href="../index.html">Haupseite.</a></p></section>"
echo "<footer><p>&copy; 2023 Vermisste Tiere</p> </footer>"
echo "</body></html>"

