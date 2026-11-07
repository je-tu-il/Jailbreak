# Vérification documentaire des démonstrations Calif à Hexacon

Cette note confronte les affirmations du billet public de Calif du 16 octobre 2026 aux éléments explicitement visibles dans cette source. Elle ne reconstitue pas de chaîne technique et ne traite pas les hypothèses précédentes comme des faits.

---

## 1. Contexte de la Présentation

Le billet Calif annonce une série de démonstrations présentées à Hexacon et indique que leur publication viendra « en temps voulu ». Le texte accessible énumère quatre intitulés :

| Démonstration | Ce que le billet dit explicitement |
|---|---|
| 1 | « Signal 1-click » |
| 2 | Une démonstration liée à iMessage, formulée comme une comparaison avec une application tierce |
| 3 | « Can your iPhone do this? » |
| 4 | « APT stands for Apple Persistent Threat » |

Source primaire : [Calif, « iPhone », 16 octobre 2026](https://blog.calif.io/p/iphone). Le billet accessible ne nomme pas le modèle exact, le build iOS, les conditions de redémarrage ni un paquet logiciel publié. Les quatre intitulés ne décrivent pas à eux seuls quatre étapes d'une même chaîne.

---

## 2. Le Vecteur Initial : Le Clic sur un PDF (1-Click)

## 2. Ce que la source ne permet pas de conclure

Le texte ne permet pas d'établir :

- le modèle ou le build précis de l'appareil présenté ;
- qu'un PDF était le vecteur d'entrée ;
- les privilèges obtenus ou la persistance après redémarrage ;
- les vulnérabilités, composants ou mécanismes impliqués ;
- la disponibilité, la date ou la compatibilité d'un outil public.

L'expression « Apple Persistent Threat » est un intitulé de démonstration, pas une preuve technique d'un jailbreak untethered. De même, le mot « 1-click » du premier intitulé ne précise ni le vecteur ni le résultat technique.

---

## 4. L'Approche du "Patch Diffing" (Analyse Comparative des Mises à Jour)

## 3. Liens avec les autres éléments du dossier

La comparaison de symboles CoreGraphics entre iOS 27.0 et 27.2 consignée dans [RAPPORT_PATCH_DIFF_IOS27.md](RAPPORT_PATCH_DIFF_IOS27.md) est une observation locale de métadonnées. Elle ne prouve pas qu'un changement donné corresponde à une démonstration Calif ou à une CVE particulière.

Les CVE-2025-43529, CVE-2025-43400, CVE-2026-112610 et CVE-2026-112611 ont des fiches et des portées documentaires distinctes dans le dossier. Aucune source citée ici ne les relie aux démonstrations Calif, à un modèle précis ou à une chaîne commune.

---

## 5. Résumé et Réalité Technique

## 4. Conclusion

La source primaire confirme que Calif a annoncé quatre démonstrations et une publication ultérieure, mais elle ne documente pas les détails nécessaires pour attribuer un modèle, une version iOS, une persistance untethered ou une compatibilité aux appareils de ce projet.

**Verdict pour iPhone 12 / iOS 18.6 et iPhone 13 Pro / iOS 26.6 : non établi.** Aucun outil public compatible ni aucune reproduction indépendante n'est démontré par ce billet. Les éléments antérieurs plus précis doivent rester des hypothèses tant qu'une source primaire distincte ne les confirme pas.
