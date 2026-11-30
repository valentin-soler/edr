# Simulation d'attaque

Maintenant que nous avons toutes nos machines sur notre Wazuh, nous pouvons tester si notre systéme fonctionne.

![](img/Capture%20d'écran_20261130_095853.png)

Debian2 fait tourner un serveur Apache2, nous allons simulé une attaque où l'attaquant tente de récupéré les fichiers d'un .git oublié ou d'un fichier .env qui serais resté.

Le test sera cours, ce n'est qu'un PoC.

(Fichier .sh dans le github --> test.sh)

Nous allons aussi configurer la régles Wazuh pour detecter cela