# Conti di coppia

Web app per segnare le spese di coppia e sapere chi deve quanto a chi.
Si installa sul telefono come un'app (icona nella schermata Home) e funziona senza claude.ai:
il sito è ospitato gratis da GitHub Pages e i dati stanno in un database Supabase gratuito.

- **Generale**: Spesa e supermercato, Casa e bollette, Ristoranti e uscite, Trasporti, Svago e abbonamenti, Salute, Regali, Altro
- **Viaggi** (raggruppati per viaggio, es. "Parigi 2026"): Cibo, Trasporti, Alloggio, Altro
- Divisione a metà, tutta a carico dell'altro, o su misura. Rimborsi con il bottone "Salda".

## Messa in funzione (una volta sola, circa 10 minuti)

### 1. Database (Supabase)
1. Crea un account gratuito su https://supabase.com e poi **New project** (scegli una regione europea, es. Frankfurt). Annota la password del database da qualche parte, ma all'app non serve.
2. Apri **SQL Editor > New query**, incolla tutto il file `supabase.sql` e premi **Run**.
3. Vai su **Authentication > Sign In / Providers** e disattiva **Allow new users to sign up**: così nessun altro può registrarsi.
4. Vai su **Authentication > Users > Add user > Create new user** e crea due utenti (tu e la tua ragazza) con email e password. Spunta "Auto Confirm User".
5. Vai su **Project Settings > API** (o **Data API**) e copia **Project URL** e la chiave **anon public**. Inseriscile in `config.js`.

### 2. Sito (GitHub Pages)
1. Nel repository, **Settings > General > Danger Zone > Change visibility > Public**. È sicuro: il codice è pubblico ma i dati sono protetti dal login.
2. **Settings > Pages**: Source **Deploy from a branch**, branch **main**, cartella **/ (root)**, Save.
3. Dopo un minuto il sito è su `https://<tuo-utente>.github.io/conti-di-coppia/`.

### 3. Sul telefono
- **iPhone (Safari)**: apri il link, tasto Condividi, **Aggiungi alla schermata Home**.
- **Android (Chrome)**: apri il link, menu, **Installa app** (o Aggiungi a schermata Home).
- Entra con la tua email e password. Al primo accesso, tocca **Nomi** per impostare i vostri nomi.

## Costi
Tutto gratuito. Nota: Supabase mette in pausa i progetti gratuiti dopo una settimana senza nessun uso;
basta aprire l'app ogni tanto, e se succede si riattiva dalla dashboard con un clic.
