# VAULT ZERO — MANIFEST CANONICO (SINGLE SOURCE OF TRUTH)

Qualsiasi entità, oggetto interagibile, gadget, livello o UI deve usare ESCLUSIVAMENTE gli ID e i nomi definiti in questo documento. È vietato creare oggetti generici o di riempimento non elencati qui.

## 1. PERSONAGGI GIOCABILI (4 Specialisti)
| ID | Nome Completo | Nome in Codice | Origine | Gadget Esclusivi (ID) | Ruolo Gameplay |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `CHAR_ELENA` | Elena | L'Ombra | Ginevra | `GDG_GRAPPLE`, `GDG_INSULATED_SUIT`, `GDG_VIBRATION_SENSOR` | Scalata verticale, attraversamento laser, rilevamento pavimenti allarmati |
| `CHAR_MARCO` | Marco | Il Volto | Londra | `GDG_DISGUISE_KIT`, `GDG_WAX_MOLD`, `GDG_SOUND_DECOY` | Travestimenti, furto badge/chiavi, distrazione guardie e ospiti VIP |
| `CHAR_SORA` | Sora | Il Fantasma | Seoul | `GDG_MICRO_DRONE`, `GDG_THERMAL_VISOR`, `GDG_CAM_LOOPER` | Ricognizione condotti, disattivazione sensori IR, loop telecamere, hacking |
| `CHAR_ARTHUR` | Arthur | L'Artigiano | Praga | `GDG_STETHOSCOPE`, `GDG_THERMAL_LANCE`, `GDG_EMP_CHARGE` | Scasso casseforti meccaniche, taglio grate silenzioso, sabotaggio quadri elettrici |

## 2. PERSONAGGI NON GIOCANTI (NPC)
| ID | Nome Completo | Ruolo nella Storia | Apparizioni |
| :--- | :--- | :--- | :--- |
| `NPC_ELEANOR` | Eleanor Vance | Fondatrice Vault Zero (ex Interpol Lione), guida via radio, catturata nel Cap. 5, liberata nel Cap. 8 | Tutti i capitoli |
| `NPC_THORNE` | Prof. Aris Thorne | Ex mentore di Sora (Seoul), rapito da Vesper e liberato dal treno | Cap. 2, Hub Vienna |
| `ANTAG_VESPER` | Julian Vesper | Antagonista principale, creatore dell'Arca di Ossidiana | Cap. 4, Cap. 5, Cap. 8 |
| `ANTAG_ROSTOVA` | Ingrid Rostova | Capo sicurezza di Vesper; adatta le difese in base alle tattiche dei giocatori | Cap. 1, 3, 5, 7, 8 |
| `ANTAG_MALIPIERO` | Conte Lorenzo Malipiero | Ex diplomatico corrotto, ospita il ballo a Venezia | Cap. 1 |

## 3. GADGET E STRUMENTI (Solo Non Letali)
- `GDG_GRAPPLE`: Rampino silenziato (Elena)
- `GDG_INSULATED_SUIT`: Tuta isolante per griglie laser (Elena)
- `GDG_VIBRATION_SENSOR`: Sensore micro-vibrazioni pavimenti (Elena)
- `GDG_DISGUISE_KIT`: Kit travestimento rapido (Marco)
- `GDG_WAX_MOLD`: Calco in cera rapida per duplicazione chiavi (Marco)
- `GDG_SOUND_DECOY`: Emettitore diversivi sonori (Marco)
- `GDG_MICRO_DRONE`: Micro-drone volante silenzioso per condotti d'aerazione (Sora)
- `GDG_THERMAL_VISOR`: Visore termico per rivelare sensori IR invisibili (Sora)
- `GDG_CAM_LOOPER`: Modulo loop telecamere di sorveglianza (durata base: 45s) (Sora)
- `GDG_STETHOSCOPE`: Stetoscopio acustico per casseforti analogiche a dischi (Arthur)
- `GDG_THERMAL_LANCE`: Lancia termica silenziosa a bassa temperatura (Arthur)
- `GDG_EMP_CHARGE`: Carica EMP direzionale localizzata (Arthur)
- `ITEM_ZERO_COIN`: Vecchia moneta d'ottone con inciso uno `0` (lasciata su ogni piedistallo violato)

## 4. HUB E CAPITOLI (Ordine Rigido)
- `HUB_VIENNA`: Sotterranei del Teatro Imperiale di Vienna (tavolo tattico olografico, officina, galleria temporanea).
- `CH_00` — **Prologo: L'Ombra sul Danubio** | Location: Casa d'Aste *Aurelia & Figli*, Vienna (Austria)
  - Reperto primario (`OBJ_00`): **Quaderno di Wardenclyffe di Nikola Tesla (1903)** (rilegatura pelle bruciacchiata, 140 pagine, calcoli risonanza elettromagnetica inversa).
  - Indizio secondario (`CLUE_00`): Lettera con timbro a ceralacca nera (cerchio spezzato — Progetto Arca di Ossidiana, firma Julian Vesper).
- `CH_01` — **Capitolo 1: Il Codice di Vetro** | Location: *Palazzo Contarini-Mocenigo*, Venezia (Italia)
  - Reperto primario (`OBJ_01`): **Astrolabio Sferico di Ipazia e al-Biruni (X Secolo)** (ottone dorato, argento, lapislazzuli, 7 anelli, cilindro d'avorio cifrato interno).
  - Oggetto chiave livello (`KEY_01`): Chiave-cammeo d'oro dell'ambasciatore di Vesper al ballo in maschera.
- `CH_02` — **Capitolo 2: Espresso delle 23:40** | Location: Treno Transalpino *Glacier Sovereign*, Passo del Bernina (Alpi Svizzere)
  - Reperto primario (`OBJ_02`): **Codex Mechanicus di Erone e Leonardo (1498)** (palinsesto pergamenaceo rilegato in noce su turbine geotermiche/vapore).
- `CH_03` — **Capitolo 3: La Serra di Smeraldo** | Location: *Tenuta Kurosawa*, Penisola di Izu (Giappone)
  - Reperto primario (`OBJ_03`): **Erbario Imperiale di Shennong e i 12 Cilindri dei Semi dell'Albero di Giada (Dinastia Tang / Periodo Edo)** (rotolo di seta 6m + 12 cilindri in vetro piombato e lacca urushi).
- `CH_04` — **Capitolo 4: Alta Marea** | Location: Piattaforma Offshore *Kronos*, Mare del Nord
  - Reperti primari (`OBJ_04A`, `OBJ_04B`): **Disco Celeste di Nebra (1600 a.C.)** e **Cronometro Marino H4 di John Harrison (1761)**.
- `CH_05` — **Capitolo 5: La Sinfonia Silenziosa** | Location: *Teatro dell'Opera di Stato*, Vienna (Austria)
  - Reperto primario (`OBJ_05`): **La Tempesta Silente di Giorgione (1508)** (olio su tavola di pioppo con bassorilievo topografico dei monaci Papar sul retro).
- `CH_06` — **Capitolo 6: L'Archivio Sommerso** | Location: *Caveau Subacqueo Helvetia*, Lago di Zurigo (Svizzera)
  - Reperto primario (`OBJ_06`): **Prototipo "Enigma-Z" di Alan Turing (1943)** (5 rotori elettromeccanici) + **Registri dell'Ossidiana**.
- `CH_07` — **Capitolo 7: Il Convoglio Fantasma** | Location: Pista Segreta nel *Deserto di Atacama* (Cile)
  - Reperti primari (`OBJ_07A`, `OBJ_07B`): **40 Tavolette Cuneiformi della Biblioteca di Assurbanipal (VII Secolo a.C.)** e **Globo Celeste di Mercatore (1551)**.
- `CH_08` — **Capitolo 8: L'Arca di Ossidiana** | Location: Fortezza Geotermica sotto il *Vulcano Askja*, Altopiani d'Islanda
  - Obiettivo finale (`OBJ_08`): Disinnesco del **Trasmettitore di Risonanza di Tesla** (40m, rame e ossidiana) e apertura del **Santuario dell'Arca**.
- `CH_09` — **Epilogo: La Moneta con lo Zero** | Location: *Centrale Vault Zero*, Vienna
  - Indizio finale (`CLUE_09`): Foto satellitare di un relitto sommerso al largo delle Azzorre.