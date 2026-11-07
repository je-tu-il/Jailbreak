# Rapport de travail : comparaison iOS 27.0 et iOS 27.2

Ce document conserve des interprétations antérieures de la comparaison entre **iOS 27.0 (Build 24A437)** et **iOS 27.2 (Build 24B119)** pour **iPhone14,2 (A15/ARM64e)**. Il ne constitue pas une analyse fonctionnelle validée.

> **État des preuves au 6 novembre 2026 :** les différences locales confirmées dans le dossier portent sur les métadonnées et les noms de symboles. Aucune correspondance entre ces différences, une CVE précise et les démonstrations Calif n'est établie. Le billet Calif accessible ne précise ni modèle/build, ni vecteur PDF, ni persistance après redémarrage. Les sections 1 à 6 ci-dessous sont des hypothèses antérieures, pas des résultats confirmés. Aucune validation fonctionnelle, sortie de sandbox, élévation de privilèges ou persistance n'a été démontrée.

---

## 1. Hypothèse de chaîne (non confirmée)

```mermaid
flowchart TD
    subgraph Etape1 ["1. Vecteur Initial (1-Click)"]
        A["Fichier PDF malveillant"] --> B["iMessage / Signal"]
        B --> C["CoreGraphics / QuickLook"]
        C --> D["RCE en bac à sable"]
    end

    subgraph Etape2 ["2. Échappement Sandbox"]
        D --> E["quicklookd / Render Process"]
        E -->|IOHIDLibUserClient| F["Pilotes Noyau IOKit"]
    end

    subgraph Etape3 ["3. Privilèges Noyau"]
        F --> G["Kernel Read/Write (XNU)"]
        G --> H["Manipulation struct task"]
    end

    subgraph Etape4 ["4. Mitigations Matérielles"]
        H --> I["Data-Only Attack (PAC Bypass)"]
        I --> J["DRAM Physical Remapping (PPL Bypass)"]
    end

    subgraph Etape5 ["5. Persistance Untethered"]
        J --> K["CoreTrust / AppleImage4"]
        K --> L["Survie au redémarrage (Root uid=0)"]
    end

    style Etape1 fill:#f9f0ea,stroke:#d97736,stroke-width:2px
    style Etape2 fill:#eef2ff,stroke:#4f46e5,stroke-width:2px
    style Etape3 fill:#fef2f2,stroke:#dc2626,stroke-width:2px
    style Etape4 fill:#f0fdf4,stroke:#16a34a,stroke-width:2px
    style Etape5 fill:#faf5ff,stroke:#9333ea,stroke-width:2px
```

---

## 2. Hypothèse : traitement de documents

### Contexte
Contrairement aux vulnérabilités applicatives de messagerie, les applications comme **Signal** et **iMessage** confient le parsing de structure, l'extraction de métadonnées et la génération de vignettes miniatures (*thumbnails*) aux bibliothèques système partagées : `CoreGraphics.framework`, `PDFKit.framework` et `QuickLookThumbnailing.framework`.

### Diff binaire dans `CoreGraphics`

#### A. Remplacement du filtre naïf par un Graphe d'Accessibilité
Dans `CG::PDFDocumentSerializer` :
* **Supprimé (iOS 27.0)** :
  ```c
  bool CG::PDFDocumentSerializer::shouldSkipObject(CGPDFObject*);
  ```
* **Introduit (iOS 27.2)** :
  ```cpp
  void CG::PDFDocumentSerializer::markReachableObjects();
  bool CG::PDFDocumentSerializer::isTransientObject(CGPDFObject*);
  // Traversal blocks: markReachableObjectsEv_block_invoke_1..4
  ```
* **Impact de sécurité** : L'ancien modèle filtrait les objets au cas par cas lors de la réécriture. Le nouveau moteur applique un algorithme de *Garbage Collection / Reachability Analysis* : tout objet indirect orphelin ou dissimulé en dehors de l'arborescence officielle du catalogue racine est immédiatement élagué.

#### B. Inspection sans déréférencement d'objets (`unresolvedObject`)
* **Nouveau symbole Swift exporté** :
  ```swift
  CGPDFDictionaryRef.unresolvedObject(forKey: String) -> CGPDFObjectRef?
  // _$sSo18CGPDFDictionaryRefa12CoreGraphicsE16unresolvedObject6forKeySo011CGPDFObjectB0aSgSS_tF
  ```
* **Impact de sécurité** : Permet aux routines de validation et de prévisualisation d'inspecter un dictionnaire PDF sans déclencher la résolution des références indirectes (`XRef`), immunisant le parseur contre les bombes de récursion, les boucles circulaires et les confusions de type.

#### C. Extraction sélective de flux sans filtres arbitraires
* **Nouvelle fonction exportée** :
  ```c
  CFDataRef CGPDFStreamCopyDataExcluding(CGPDFStreamRef stream, CGPDFStreamFilterMask excludedMask);
  ```
  Appelant `_CGPDFStreamCreateFilterChainExcluding` avec validation de `_has_crypt_filter`.
* **Impact de sécurité** : Isole la lecture des données de stream des filtres cryptographiques ambigus ou imbriqués.

#### D. Durcissement des dictionnaires de chiffrement `/Encrypt`
* Nouvelles vérifications strictes sur la conformité des révisions et algorithmes :
  * `_CGPDFDocumentGetEncryptionRevision`
  * `_kCGPDFContextEncryptionRevision`
  * `_kCGPDFContextEncryptionVersion`
  * Rejet explicite des désynchronisations de hachage de mot de passe (`reproducing an existing encryption with no /V or /R supplied; writing /V %d /R %d`).

---

## 3. Hypothèse : sandbox et communications système

Lors de la génération de miniatures pour Signal ou Messages, le rendu s'effectue dans un bac à sable dédié (`quicklookd` ou daemon équivalent).

### Diff des profils Seatbelt compilés

#### A. Verrouillage de la porte IOKit
Dans le profil de sandbox de `quicklookd` :
```diff
 (allow iokit-open-user-client
-    (iokit-registry-entry-class "IOHIDLibUserClient")
-    (iokit-registry-entry-class "IOHIDEventServiceFastPathUserClient")
+    (require-all
+        (process-attribute is-apple-signed-executable)
+        (iokit-registry-entry-class "IOHIDLibUserClient"))
+    (require-all
+        (process-attribute is-platform-binary)
+        (iokit-registry-entry-class "IOHIDEventServiceFastPathUserClient"))
 )
```
* **Mécanisme neutralisé** : L'attaquant utilisait l'ouverture non filtrée de `IOHIDLibUserClient` pour communiquer directement avec les extensions de pilotes du noyau via `io_connect_method`.
* **Correction** : Le droit d'instancier un client utilisateur HID est désormais réservé aux exécutables officiels signés par Apple (`is-apple-signed-executable`) et aux binaires de plateforme (`is-platform-binary`).

#### B. Authentification étendue des appelants IPC
* Ajout du syscall `SYS_proc_info_extended_id` sur les agents de messagerie (`IMDPersistenceAgent`, `IMTransferAgent`, `IMTranscoderAgent`).
* Empêche l'usurpation de jeton d'audit lors des communications inter-processus XPC.

---

## 4. Hypothèse : privilèges noyau

* **Version du noyau 27.0** : `xnu-13432.2.10~2` (13 août 2026)
* **Version du noyau 27.2** : `xnu-13432.42.3~28` (13 octobre 2026)

### Modifications du noyau XNU

1. **Isolation de la structure `task`** :
   * Intégration du champ de sécurité durci `task_security_config` dans `struct task` pour empêcher la falsification des privilèges de processus en mémoire (`tfp0`).
2. **Sanitization des anneaux Skywalk** :
   * Contrôle strict des drapeaux de bouclage (`dropped packet injected on ring whose wrap flag does not match the ring direction`).
   * Protection contre les corruptions de descripteurs de mémoire réseau `pbufpool_kern.c`.
3. **Contrôle d'accès au niveau des pilotes IOKit** :
   * Insertion de vérifications explicites d'entitlements `TCCService` au sein même de `IOHIDFamily`.

---

## 5. Hypothèse : protections matérielles

Sur les puces Apple récentes (A15+), l'exécution de code noyau est protégée par des mécanismes matériels cryptographiques et physiques :

| Mitigation | Fonction | Méthode de contournement (Calif) | Réponse Apple dans iOS 27.2 |
| :--- | :--- | :--- | :--- |
| **PAC** *(Pointer Auth)* | Signature cryptographique des pointeurs (`autia`, `pacibsp`) | **Data-Only Attack** : Altération directe des structures de droits (`ucred`, `task_security_config`) sans écraser de pointeur exécutable. | Ségrégation des structures en zones mémoires isolées et typées (`kalloc_type`). |
| **PPL** *(Page Protection)* | Verrouillage matériel des tables de pages physiques (`W^X`) | **Physical DRAM Remapping** : Exploitation de désynchronisations entre les limites mémoire iBoot et le gestionnaire PPL. | **Validation croisée iBoot / XNU** : Assertions bloquantes sur les tailles réelles de DRAM (`inconsistent DRAM size reported by iBoot`). |
| **MIE** *(Memory Integrity)* | Détection matérielle des corruptions de mémoire | Exploitation de structures résidant hors des banques vérifiées par MIE. | Alignement systématique des zones critiques du noyau. |

---

## 6. Hypothèse : persistance après redémarrage

### Problématique
Le volume système étant scellé par **SSV**, toute écriture persistante doit obligatoirement résider dans `/private/var`.

### Correctifs identifiés dans les Kexts
* **`com.apple.kext.CoreTrust`** : Passage de la version `207.0.5` à `207.40.4`.
  * Correction des algorithmes de validation de certificats pour interdire l'exécution permanente de binaires tiers non enregistrés dans le TrustCache officiel.
* **`com.apple.security.AppleImage4`** :
  * Renforcement de la validation des conteneurs IMG4 et des manifests de confiance au démarrage.

---

## 7. Tableau des affirmations non vérifiées

Le tableau ci-dessous reprend des interprétations de l'ancien brouillon. Il ne représente ni des résultats confirmés ni une correspondance démontrée entre les binaires comparés et une chaîne Calif.

| Composant | Binaire analysé | Nature du correctif |
| :--- | :--- | :--- |
| **Parsing PDF** | `CoreGraphics` | Algorithme de Reachability Graph (`markReachableObjects`) & `unresolvedObject` |
| **Sandbox Rendu** | `quicklookd.sb` | Fermeture de `IOHIDLibUserClient` aux processus non-Apple |
| **IPC Messagerie** | `IMTransferAgent` | Validation d'identité d'audit via `SYS_proc_info_extended_id` |
| **Noyau XNU** | `com.apple.kernel` | Intégration de `task_security_config` et validation DRAM iBoot |
| **Pilotes Matériels** | `IOHIDFamily` | Exigence d'entitlements `TCCService` au niveau kernel |
| **Signature & Boot** | `CoreTrust` / `AppleImage4` | Durcissement de la chaîne de validation contre la persistance untethered |
