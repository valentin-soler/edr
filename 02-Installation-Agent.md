# Installation des Agents sur Debian

L'installation de l'agents est trés simple, il vous suffit d'appuyez sur "Deploy new agent"

![](img/Capture%20d'écran_20261130_085025.png)

Choisissez votre OS, l'ip de votre serveur et le nom de l'agents

![](img/Capture%20d'écran_20261130_085446.png)

Ce qui nous donne une commande magique

![](img/Capture%20d'écran_20261130_085606.png)

Et vous pouvez démarré votre agents via

```
sudo systemctl daemon-reload
sudo systemctl enable wazuh-agent
sudo systemctl start wazuh-agent
````

![](img/Capture%20d'écran_20261130_090359.png)

Et voila vos agents sont installé !