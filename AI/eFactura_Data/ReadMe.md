Extractie date din URL-ul ANAF-ului: [completarea online a eFacturii](https://www.anaf.ro/CompletareFactura/faces/factura/informatiigenerale.xhtml)

Extractia a fost facuta initial in fisierul [anaf_e-factura_tabel.md](https://github.com/stefanache/MFP-ANAF-RO/blob/main/AI/eFactura_Data//anaf_e-factura_tabel.md)
si apoi au fost scoase in afara acestuia toate nomenclatoarele.

Intreaga operatiune a fost posibila gratie **OpenCode** si a modelului sau **BIG Pickle**(mii de multumiri pt aceasta incercare/trial!!!)

Nu in ultimul rand si in mod special ... Multumim de asemenea echipei **ANAF**, care pune la dispozitie aceasta versiune ***gratuita***!!!

Fisierul principal(care este si asociat acestor [**nomenclatoare**](https://github.com/stefanache/MFP-ANAF-RO/blob/main/AI/eFactura_Data/nomenclatoare)) este [**anaf_e-factura_tabel.csv**](https://github.com/stefanache/MFP-ANAF-RO/blob/main/AI/eFactura_Data/anaf_e-factura_tabel.csv)

Folositi Github tab-ul *CODE* pt a vedea ca exista si o ultima coloana denumita sugestiv **Nomenclator**,
<br/>care este referinta catre fisierul-nomenclator asociat randului respectiv
<br/>(si pe care il gasiti daca este cazul...in subdirectorul nomenclatoare).

***ATENTIE*** 
- ***aceste date NU sunt definitive si NICI nemodificabile***(**ANAF**-ul poate modifica atat structura **eFactura** cat si **nomenclatoarele** sale/aferente ***!!!***)
- de asemenea va recomand sa luati aceste date **NEVERIFICATE** cu titlu de **CIRCUMSPECTIE** nefiind nic pe departe sigure .
  <br/>daca doriti sa utilizati asemenea date **VA RECOMAND CU TARIE SA LE LUATI DIN SURSE OFICIALE(ANAF,MFP, GOV.RO,...)** !!!
- aceste date au doar un caracter ***EXEMPLIFICATIV*** si sunt **NEOFICIALE**... deci nimic mai mult!!!

  Am aratat aici ca se pot obtine date cu OpenCode si ca acestea trebuiesc luate ca si masa de lucru nu ca date sigure.

  Ideea ar fi de a constitui o cale directa catre **sursa de date** originala folosind **AI**-ul ca mai apoi sa le puteti importa in SGBD-ul dumneavoastra preferat/impus.

  Motivul pt care astfel de instrumente sunt necesare este pt ca aceste date sunt supuse unor modificari legale pe care autoritatile fiscale le pun in aplicare.

  Asadar eu nu as constru o BD cu date stabile si sigure si mai degraba as construi un intrument AI(bazat pe agenti-AI sau orice alt instrument AI) in loc sa import o singura datele si sa cred ca treaba s-a incheiat.

  Aceste nomenclatoare si eFactura in sine este supusa modificarilor continue si atunci cand se modifica ceva urmariti buletinele ANAF(eventual automatizat) pt ca acestea urmaresc baza legala.

  Cu alte cuvinte trebuie plecat de la baza legala si nu de la un site ca acesta ce poate contine doar un snapshot(o copie "efemera" sau o imagine de moment) a a acestor date modificabile sau cvasi-modificabile.

  Spre exemplu chiar si datele geografice ale UAT-urilor, pe care ne-am fi asteptat sa fie stabile "for ever.pt totdeauna", astazi prin reorganizarea teritorial-administrativa care este pe buzele tuturor sunt amenintate sa fie "reOrganizate/modificate" si ele!

  In aceiasi masura te astepti ca Leul moneda noastra oficiala sa nu sufere modificari si deja aceasta a suferit o "denominalizare" cnd am trecut de la simbolul ROL la RON.
  <br/>Modificari sunt asteptate cand si daca trecem ofial a "EURO Digital" si la EURO sau cine stie ce la alta moneda/valuta oficiala: "fiat", digitala sau crypto..

  <pre>
În lumea crypto și financiară, monedele tradiționale emise de guverne (precum RON, EUR sau USD) 
se numesc monede fiat(sau valute fiat / fiat currency).
    
• Ce înseamnă: Termenul provine din latină (fiat = „să se facă”) și desemnează banii a căror valoare 
  nu este acoperită de o marfă fizică (cum ar fi aurul sau argintul), ci este garantată exclusiv prin decret guvernamental și 
  prin încrederea în banca centrală emitentă.
• De ce se folosește în crypto: Comunitatea crypto utilizează acest termen pentru a face o distincție clară între banii tradiționali 
  controlați de state (fiat) și criptomonedele descentralizate (precum Bitcoin) sau monedele digitale stabile(stablecoins, 
  precum USDT sau USDC, care doar imită valoarea monedelor fiat).

  </pre>
  

  
