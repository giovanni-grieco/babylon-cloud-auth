- Keycloak client | implementare caricamento totale degli utenti tramite paginazione. (FATTO?)

- Implementare il check di concorrenza tramite transazioni (FATTO?)

- Keycloak client | implementare registrazione utente e cancellazione utente (FATTO)

- Implementare il control plane per l'amministratore (pagine web etc) (FATTO)

- Separare l'infrastruttura su file separati (FATTO)

- Implementare strato semplice di autenticazione tra Keycloak Central e Control Plane (FATTO) - Semplice secret

- Implementare strato di sicurezza per control plane: control-plane-keycloak, oauth-proxy, traefik gateway che mette in sicurezza le rotte per il control plane. Rendere gli altri keycloak, clients del control plane keycloak per ottenere i token di accesso da presentare a traefik.

- Scalare orizzontalmente il keycloak centrale (FATTO, però con quantità fissa)

- Passaggio completo a kubernetes (scalabilità orizzontale automatica. Configurazione più semplice!)
-- Passare il blog-svc su k8s
-- aggiungere mailpit al cluster?
-- creare gli auth di reame
-- creare il control-plane + auth di control-plane

- Gestire la collisione tra B2B e B2C se hanno la stessa email. Far scegliere all'utente con quale realm loggarsi.

- Decidere cosa fare con i B2C... Potenzialmente, per adesso, bisogna rimuoverli.

- Cambiare i temi dei keycloak

- Implementare un sistema di notifiche utente che gli dice quando la riconciliazione è state effettuata con successo se ha deciso di cambiare username. Il control plane fa la verifica del caso quando la riconciliazione avviene