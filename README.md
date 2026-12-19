# Slutprojekt databaser gym

Detta är mitt slutprojekt. Det är ett bokningssystem för ett gym där medlemmar kan boka pass. 
Databasen har Medlemmar, Pass och Bokningar. Bokningar kopplar ihop en medlem med ett pass.  
Det finns också bokning_logg, där en trigger sparar bokningens ID när en ny bokning skapas.


- tabeller med constraints (NOT NULL, CHECK, DEFAULT, FOREIGN KEY)  
- en trigger  
- testdata  
- två frågor med JOIN och GROUP BY  

Reflektion

Design – Bokningar är en egen tabell för att en medlem kan boka många pass och ett pass kan bokas av många medlemmar.

Säkerhet – FOREIGN KEY hindrar bokningar på medlemmar eller pass som inte finns, NOT NULL hindrar tomma fält, CHECK hindrar datum före 2026 och DEFAULT sätter status till bokad.

Trigger – sparar bokningens ID i bokning_logg efter varje ny bokning.
