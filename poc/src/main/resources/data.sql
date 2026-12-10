-- Finwijzer testdata. Bron: Content Finwijzer (stand 8 december 2026). Controleer bedragen voor gebruik.
-- Veilig opnieuw te draaien: bestaande rijen worden overgeslagen.

-- Onderwerpen
INSERT INTO onderwerp (id, naam) VALUES (1, 'Algemeen') ON CONFLICT (id) DO NOTHING;
INSERT INTO onderwerp (id, naam) VALUES (2, 'Toeslagen') ON CONFLICT (id) DO NOTHING;
INSERT INTO onderwerp (id, naam) VALUES (3, 'Budgetteren') ON CONFLICT (id) DO NOTHING;
INSERT INTO onderwerp (id, naam) VALUES (4, 'Schulden') ON CONFLICT (id) DO NOTHING;
INSERT INTO onderwerp (id, naam) VALUES (5, 'Wisselend inkomen') ON CONFLICT (id) DO NOTHING;

-- Instanties
INSERT INTO instantie (id, naam, website_url) VALUES (1, 'Dienst Toeslagen', 'https://www.toeslagen.nl') ON CONFLICT (id) DO NOTHING;
INSERT INTO instantie (id, naam, website_url) VALUES (2, 'Huurcommissie', 'https://www.huurcommissie.nl') ON CONFLICT (id) DO NOTHING;
INSERT INTO instantie (id, naam, website_url) VALUES (3, 'Je gemeente', 'https://www.rijksoverheid.nl/onderwerpen/koopkracht/vraag-en-antwoord/hoe-krijg-ik-ondersteuning-bij-een-hoge-energierekening') ON CONFLICT (id) DO NOTHING;
INSERT INTO instantie (id, naam, website_url) VALUES (4, 'Je gemeente', 'https://www.rijksoverheid.nl/onderwerpen/bijstand/vraag-en-antwoord/wanneer-heb-ik-recht-op-bijzondere-bijstand') ON CONFLICT (id) DO NOTHING;
INSERT INTO instantie (id, naam, website_url) VALUES (5, 'Je gemeente', 'https://www.rijksoverheid.nl/onderwerpen/participatiewet/vraag-en-antwoord/individuele-inkomenstoeslag') ON CONFLICT (id) DO NOTHING;
INSERT INTO instantie (id, naam, website_url) VALUES (6, 'Je gemeente', 'https://www.rijksoverheid.nl/vraag-en-antwoord/schulden/schuldhulpverlening-aanvragen') ON CONFLICT (id) DO NOTHING;
INSERT INTO instantie (id, naam, website_url) VALUES (7, 'Je schuldeiser of de Belastingdienst', 'https://www.rijksoverheid.nl/vraag-en-antwoord/schulden/hoe-tref-ik-een-betalingsregeling-met-mijn-schuldeisers') ON CONFLICT (id) DO NOTHING;

-- Vragen en antwoordopties (antwoordoptie-id = vraagnummer * 10 + positie, bv. V3.A = 31)
INSERT INTO vraag (id, tekst, volgorde) VALUES (1, 'Wat is jouw huidige financiële situatie?', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (11, 'Ik heb schulden', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (12, 'Ik kom elke maand krap uit', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (13, 'Ik wil beter budgetteren', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (14, 'Ik heb een wisselend inkomen', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (2, 'Hoe oud ben je?', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (21, 'Jonger dan 18', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (22, '18 tot 20 jaar', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (23, '21 tot 26 jaar', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (24, '27 jaar of ouder', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (3, 'Hoe woon je op dit moment?', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (31, 'Ik huur een woning', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (32, 'Ik heb een koopwoning', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (33, 'Ik woon bij iemand in', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (34, 'Anders', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (4, 'Alleen als je huurt: wat past bij jouw woning?', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (41, 'Mijn huur is te hoog', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (42, 'Mijn woning heeft ernstige gebreken', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (43, 'Allebei', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (44, 'Geen van beide, of ik huur niet', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (5, 'Wat is je belangrijkste bron van inkomen?', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (51, 'Loon uit werk', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (52, 'Een uitkering', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (53, 'Studiefinanciering', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (54, 'Geen inkomen', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (55, 'AOW of pensioen', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (6, 'Wat is ongeveer je netto huishoudinkomen per maand?', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (61, 'Minder dan € 1.500', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (62, '€ 1.500 tot € 2.000', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (63, '€ 2.000 tot € 3.000', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (64, 'Meer dan € 3.000', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (7, 'Heb je een Nederlandse zorgverzekering?', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (71, 'Ja', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (72, 'Nee', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (8, 'Heb je moeite om je energierekening te betalen?', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (81, 'Nee', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (82, 'Soms', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (83, 'Regelmatig', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (84, 'Ik heb een betalingsachterstand', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (9, 'Heb je achterstanden of schulden?', 9) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (91, 'Nee', 9) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (92, 'Ik heb een of twee rekeningen niet betaald', 9) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (93, 'Ik heb meerdere schulden of schuldeisers', 9) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (94, 'Ik weet niet hoeveel schulden ik heb', 9) ON CONFLICT (id) DO NOTHING;
INSERT INTO vraag (id, tekst, volgorde) VALUES (10, 'Verwacht je grote, onverwachte kosten die je niet kunt betalen?', 10) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (101, 'Nee', 10) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (102, 'Ja, ik heb ze al of verwacht ze binnenkort', 10) ON CONFLICT (id) DO NOTHING;
INSERT INTO antwoordoptie (id, tekst, vraag_id) VALUES (103, 'Weet ik niet', 10) ON CONFLICT (id) DO NOTHING;

-- Regelingen
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (1, 'Huurtoeslag', 'Een bijdrage van de overheid in je huur, als je een zelfstandige huurwoning hebt en niet te veel verdient of spaart. Let op: vanaf 2026 is er geen maximale huurgrens meer. Voor jongeren tot 21 jaar geldt een lagere huurgrens (€ 498,20 in 2026).', 1, 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (2, 'Zorgtoeslag', 'Een bijdrage in de kosten van je zorgverzekering, als je inkomen en vermogen niet te hoog zijn. Let op: je moet 18 jaar of ouder zijn en een Nederlandse zorgverzekering hebben. In 2026 mag je inkomen niet boven € 40.857 liggen (alleenstaand) of samen niet boven € 51.142 (met toeslagpartner).', 1, 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (3, 'Hulp bij je energierekening', 'Er is geen landelijke energietoeslag meer, maar je gemeente kan je helpen als je moeite hebt om je energierekening te betalen. Dat kan met geld (een lokale energietoeslag of bijzondere bijstand) of met advies van een energiecoach. Let op: elke gemeente stelt eigen voorwaarden.', 3, 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (4, 'Bijzondere bijstand', 'Extra geld van de gemeente voor onverwachte, noodzakelijke kosten die je niet zelf kunt betalen. Het is niet bedoeld voor dagelijkse uitgaven zoals boodschappen of huur. Let op: je moet rechtmatig in Nederland wonen, te weinig inkomen en vermogen hebben, en de kosten moeten noodzakelijk zijn en niet op een andere manier vergoed worden. Sommige gemeenten stellen een minimumleeftijd van 21 jaar.', 4, 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (5, 'Individuele inkomenstoeslag', 'Een bedrag van je gemeente als je al langere tijd een laag inkomen hebt en weinig kans hebt dat dat beter wordt. Je bepaalt zelf waaraan je het uitgeeft, bijvoorbeeld aan rekeningen of een reparatie. Let op: je moet ouder zijn dan 21 jaar en nog niet AOW-gerechtigd, met geen of weinig inkomen en vermogen. De hoogte verschilt per gemeente en de gemeente kan extra voorwaarden stellen.', 5, 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (6, 'Schuldhulpverlening', 'Gratis hulp van je gemeente om je schulden op te lossen. Je gemeente helpt je bijvoorbeeld om afspraken te maken met al je schuldeisers. Let op: de gemeente bepaalt of je recht hebt op hulp. Lukt het niet via de gemeente, dan kan een wettelijke schuldsaneringsregeling (WSNP) via de rechtbank een volgende stap zijn.', 6, 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (7, 'Betalingsregeling', 'Een afspraak met een schuldeiser of de Belastingdienst om een rekening in delen te betalen, zodat je niet in één keer het hele bedrag hoeft te betalen. Let op: later betalen kost geld. Bij de Belastingdienst betaal je invorderingsrente. Kom je er zelf niet uit, vraag dan hulp bij je gemeente.', 7, 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO regeling (id, naam, uitleg, instantie_id, onderwerp_id) VALUES (8, 'Huurverlaging', 'Als je huur te hoog is of je woning ernstige gebreken heeft, kun je huurverlaging vragen. De Huurcommissie beoordeelt het als je verhuurder niet meewerkt. Let op: de regels verschillen voor sociale huur, middenhuur en vrije sector. Bij ernstige gebreken kun je een tijdelijke huurverlaging vragen.', 2, 2) ON CONFLICT (id) DO NOTHING;

-- Stappen
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (1, 1, 'Maak een proefberekening op toeslagen.nl om te zien of je recht hebt.', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (2, 2, 'Zoek je huurcontract en je inkomensgegevens bij elkaar.', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (3, 3, 'Log in bij Mijn toeslagen met je DigiD.', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (4, 4, 'Vul de aanvraag in. Je hoeft maar één keer aan te vragen: daarna krijg je de toeslag elk jaar vanzelf, zolang je aan de voorwaarden voldoet.', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (5, 1, 'Sluit een zorgverzekering af. Zonder verzekering kun je geen zorgtoeslag aanvragen.', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (6, 2, 'Maak een proefberekening op toeslagen.nl.', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (7, 3, 'Log in bij Mijn toeslagen met je DigiD en vraag de zorgtoeslag aan.', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (8, 1, 'Kijk op de website van je gemeente of er een lokale energietoeslag is.', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (9, 2, 'Neem contact op met je gemeente en vraag naar bijzondere bijstand of een energiecoach.', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (10, 3, 'Kijk op noodfondsenergie.nl of het Noodfonds Energie open is. De situatie wisselt, dus controleer dit zelf.', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (11, 1, 'Controleer bij je gemeente of je aan de voorwaarden voldoet.', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (12, 2, 'Vraag de bijstand aan voordat je de kosten maakt. Met terugwerkende kracht kan het in principe niet.', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (13, 3, 'Vul het aanvraagformulier van je gemeente in en stuur de bewijsstukken mee.', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (14, 4, 'De gemeente beslist binnen 8 weken. Je krijgt het geld als gift of als lening.', 4) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (15, 1, 'Controleer bij je gemeente of je aan de voorwaarden voldoet.', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (16, 2, 'Zoek de bewijsstukken die je gemeente vraagt bij elkaar, bijvoorbeeld een bankafschrift.', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (17, 3, 'Vraag de toeslag aan bij je gemeente.', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (18, 4, 'De gemeente betaalt het bedrag in één keer uit.', 5) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (19, 1, 'Meld je aan bij de gemeente waar je woont.', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (20, 2, 'Binnen 4 weken hoor je welke hulp je kunt verwachten.', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (21, 3, 'Geef informatie over je inkomsten, uitgaven en schulden.', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (22, 4, 'De gemeente probeert met je schuldeisers afspraken te maken (het minnelijk traject).', 6) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (23, 1, 'Neem direct contact op met de schuldeiser. Wacht niet tot de rekening te laat is.', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (24, 2, 'Maak een overzicht van je inkomsten en uitgaven, zodat je weet wat je per maand kunt betalen.', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (25, 3, 'Stel een bedrag per maand voor en leg de afspraak vast.', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (26, 4, 'Gaat het om een belastingschuld? Vraag de regeling aan bij de Belastingdienst, met een afspraak of met het formulier voor particulieren.', 7) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (27, 1, 'Controleer met de Huurprijscheck of de Gebrekencheck van de Huurcommissie of je huur te hoog is of de gebreken ernstig zijn.', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (28, 2, 'Stel je verhuurder voor om de huur te verlagen, bijvoorbeeld met een brief.', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (29, 3, 'Gaat je verhuurder niet akkoord? Vraag de Huurcommissie om je voorstel te beoordelen.', 8) ON CONFLICT (id) DO NOTHING;
INSERT INTO stap (id, volgorde, omschrijving, regeling_id) VALUES (30, 4, 'Vindt de Huurcommissie je huur te hoog? Dan moet je verhuurder de huur verlagen en te veel betaalde huur terugbetalen.', 8) ON CONFLICT (id) DO NOTHING;

-- Koppeling antwoordoptie <-> regeling
-- Koppelcode V3.A wordt antwoordoptie-id 31, V10.B wordt 102
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 31, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=31 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 22, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=22 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 23, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=23 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 24, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=24 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 61, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=61 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 62, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=62 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 63, 1 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=63 AND regeling_id=1);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 71, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=71 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 22, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=22 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 23, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=23 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 24, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=24 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 61, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=61 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 62, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=62 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 63, 2 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=63 AND regeling_id=2);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 82, 3 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=82 AND regeling_id=3);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 83, 3 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=83 AND regeling_id=3);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 84, 3 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=84 AND regeling_id=3);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 61, 3 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=61 AND regeling_id=3);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 62, 3 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=62 AND regeling_id=3);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 102, 4 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=102 AND regeling_id=4);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 103, 4 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=103 AND regeling_id=4);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 61, 4 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=61 AND regeling_id=4);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 62, 4 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=62 AND regeling_id=4);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 12, 4 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=12 AND regeling_id=4);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 61, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=61 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 62, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=62 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 23, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=23 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 24, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=24 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 52, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=52 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 54, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=54 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 14, 5 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=14 AND regeling_id=5);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 11, 6 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=11 AND regeling_id=6);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 93, 6 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=93 AND regeling_id=6);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 94, 6 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=94 AND regeling_id=6);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 92, 6 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=92 AND regeling_id=6);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 92, 7 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=92 AND regeling_id=7);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 93, 7 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=93 AND regeling_id=7);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 84, 7 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=84 AND regeling_id=7);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 11, 7 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=11 AND regeling_id=7);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 41, 8 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=41 AND regeling_id=8);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 42, 8 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=42 AND regeling_id=8);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 43, 8 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=43 AND regeling_id=8);
INSERT INTO antwoordoptie_regeling (antwoordoptie_id, regeling_id) SELECT 31, 8 WHERE NOT EXISTS (SELECT 1 FROM antwoordoptie_regeling WHERE antwoordoptie_id=31 AND regeling_id=8);

-- Volgende nummers voor nieuwe rijen (anders botst de eerste handmatige insert met de ids hierboven)
SELECT setval(pg_get_serial_sequence('onderwerp','id'), GREATEST(5, (SELECT COALESCE(MAX(id),1) FROM onderwerp)));
SELECT setval(pg_get_serial_sequence('instantie','id'), GREATEST(7, (SELECT COALESCE(MAX(id),1) FROM instantie)));
SELECT setval(pg_get_serial_sequence('vraag','id'), GREATEST(10, (SELECT COALESCE(MAX(id),1) FROM vraag)));
SELECT setval(pg_get_serial_sequence('antwoordoptie','id'), GREATEST(1000, (SELECT COALESCE(MAX(id),1) FROM antwoordoptie)));
SELECT setval(pg_get_serial_sequence('regeling','id'), GREATEST(8, (SELECT COALESCE(MAX(id),1) FROM regeling)));
SELECT setval(pg_get_serial_sequence('stap','id'), GREATEST(30, (SELECT COALESCE(MAX(id),1) FROM stap)));