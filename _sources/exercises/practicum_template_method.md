# Practicum template method pattern

## Doel

- Kennismaken met het template method pattern.
- Duplicatie van code verminderen door gebruik te maken van overerving.

## Inleiding

Een webshop wil rapportages kunnen genereren van de verkochte producten. Er zijn twee soorten rapportages: een rapportage in platte tekst en een rapportage in HTML.

Beide rapportages bevatten een titel, een overzicht van de verkopen en de totale omzet. Het algoritme voor het genereren van een rapportage is voor beide formaten grotendeels hetzelfde. De manier waarop de gegevens worden weergegeven verschilt echter.

## Class Sale

Een verkoop wordt gerepresenteerd door de volgende immutable klasse:

```java
public final class Sale {

    private final String product;
    private final int quantity;
    private final double price;

    public Sale(String product, int quantity, double price) {
        this.product = product;
        this.quantity = quantity;
        this.price = price;
    }

    public String getProduct() {
        return product;
    }

    public double getTotal() {
        return quantity * price;
    }
}
```

De methode `getTotal` geeft het totale bedrag van een verkoop terug (het aantal verkochte exemplaren maal de prijs per exemplaar).

## Class TextReport

De klasse `TextReport` genereert een rapportage in platte tekst:

```java
import java.util.List;

public class TextReport {

    public String generate(List<Sale> sales) {
        StringBuilder report = new StringBuilder();
        report.append("Sales report\n");
        report.append("============\n");

        for (Sale sale : sales) {
            report.append(sale.getProduct() + ": " + sale.getTotal() + "\n");
        }

        double total = 0;
        for (Sale sale : sales) {
            total += sale.getTotal();
        }

        report.append("Total: " + total + "\n");
        return report.toString();
    }
}
```

## Class HtmlReport

De klasse `HtmlReport` genereert een rapportage in HTML:

```java
import java.util.List;

public class HtmlReport {

    public String generate(List<Sale> sales) {
        StringBuilder report = new StringBuilder();
        report.append("<h1>Sales report</h1>\n");
        report.append("<ul>\n");

        for (Sale sale : sales) {
            report.append("<li>" + sale.getProduct() + ": "
                + sale.getTotal() + "</li>\n");
        }

        double total = 0;
        for (Sale sale : sales) {
            total += sale.getTotal();
        }

        report.append("</ul>\n");
        report.append("<p>Total: " + total + "</p>\n");
        return report.toString();
    }
}
```

In dit practicum houden we de weergave van bedragen en de generatie van HTML eenvoudig. Je hoeft geen rekening te houden met afronding of speciale tekens in productnamen.

## Main-methode

Maak een nieuw project en neem de klassen `Sale`, `TextReport` en `HtmlReport` over.

Maak een klasse `Main` met de volgende main-methode:

```java
import java.util.List;

public class Main {

    public static void main(String[] args) {
        List<Sale> sales = List.of(
            new Sale("Keyboard", 2, 50.0),
            new Sale("Mouse", 3, 25.0),
            new Sale("Monitor", 1, 250.0)
        );

        TextReport textReport = new TextReport();
        HtmlReport htmlReport = new HtmlReport();

        System.out.println(textReport.generate(sales));
        System.out.println(htmlReport.generate(sales));
    }
}
```

Als alles goed is gegaan, is de uitvoer:

```text
Sales report
============
Keyboard: 100.0
Mouse: 75.0
Monitor: 250.0
Total: 425.0

<h1>Sales report</h1>
<ul>
<li>Keyboard: 100.0</li>
<li>Mouse: 75.0</li>
<li>Monitor: 250.0</li>
</ul>
<p>Total: 425.0</p>

```

## Template method pattern

Bekijk de methode `generate` in beide klassen. Welke delen van het algoritme komen overeen en welke delen verschillen?

Om duplicatie van code te verminderen gaan we gebruikmaken van het template method pattern. De stappen van het algoritme worden vastgelegd in een abstracte superklasse. De subklassen implementeren de stappen die specifiek zijn voor het formaat van de rapportage.

Maak de abstracte klasse `SalesReport` met de volgende methoden:

- `generate(List<Sale> sales)`: genereert een rapportage. Dit is de template method. Maak deze methode `final`.
- `header()`: retourneert de kop van de rapportage.
- `formatSale(Sale sale)`: retourneert de weergave van één verkoop.
- `calculateTotal(List<Sale> sales)`: berekent de totale omzet. Maak deze methode `private`.
- `footer(double total)`: retourneert de afsluiting van de rapportage, inclusief de totale omzet.

De methoden `header`, `formatSale` en `footer` zijn abstract en worden `protected` gedeclareerd. Deze methoden moeten door de subklassen worden geïmplementeerd.

Implementeer de methoden `calculateTotal` en `generate`. De methode `generate` bouwt de rapportage op door eerst de kop toe te voegen, vervolgens voor iedere verkoop `formatSale` aan te roepen en ten slotte de afsluiting met de berekende totale omzet toe te voegen.

## Subklassen

Laat de klassen `TextReport` en `HtmlReport` overerven van `SalesReport`.

Verwijder de methode `generate` uit beide subklassen en implementeer de abstracte methoden. Gebruik hiervoor de code uit de oorspronkelijke implementaties.

De code om over de lijst met verkopen te itereren en om de totale omzet te berekenen komt nu alleen nog voor in de superklasse.

Verander in de main-methode de volgende twee regels:

```java
SalesReport textReport = new TextReport();
SalesReport htmlReport = new HtmlReport();
```

Test de main-methode opnieuw. Als alles goed is gegaan, is de uitvoer niet veranderd.

## Uitbreiding

De webshop wil ook rapportages in Markdown kunnen genereren.

Maak de klasse `MarkdownReport`. De klasse moet bij gebruik met dezelfde lijst van verkopen de volgende string opleveren:

```text
# Sales report

- Keyboard: 100.0
- Mouse: 75.0
- Monitor: 250.0

**Total: 425.0**
```

Maak gebruik van de klasse `SalesReport`. De bestaande rapportageklassen mogen niet gewijzigd worden.

Voeg de volgende code toe aan de main-methode om de nieuwe rapportage te testen:

```java
SalesReport markdownReport = new MarkdownReport();
System.out.println(markdownReport.generate(sales));
```

## Standaardimplementatie

Sommige rapportages zijn alleen bedoeld voor intern gebruik. Aan het einde van deze rapportages moet daarom de volgende tekst worden toegevoegd:

```text
This report is for internal use only.
```

Voeg aan de klasse `SalesReport` een methode `disclaimer()` toe. Deze methode retourneert een `String` en heeft een standaardimplementatie die een lege string retourneert. Subklassen mogen deze methode herdefiniëren.

Pas de template method aan zodat deze ook de string die door `disclaimer()` wordt geretourneerd aan het einde van de rapportage toevoegt.

Herdefinieer de methode `disclaimer()` in de klasse `MarkdownReport`, zodat alleen deze rapportage de bovenstaande tekst bevat. Zorg voor een lege regel tussen de totale omzet en de disclaimer.

Test de main-methode. De uitvoer van de rapportages in platte tekst en HTML moet hetzelfde zijn gebleven. De Markdown-rapportage bevat nu ook de disclaimer.

## Template method pattern en Hollywood principle

In de implementatie van het template method pattern wordt onderscheid gemaakt tussen de template method en verschillende soorten stappen van het algoritme.

Geef aan welke methode in jouw implementatie de template method is. Welke methoden moeten door subklassen worden geïmplementeerd, welke mogen door subklassen worden hergedefinieerd en welke kunnen niet worden hergedefinieerd?

Waarom is de methode `generate` als `final` gedeclareerd?

In de theorie wordt het Hollywood principle ("Don't call us, we'll call you") beschreven. Leg uit hoe dit principe in jouw implementatie terugkomt. Welke klasse bepaalt wanneer de methoden van de subklassen worden aangeroepen?
