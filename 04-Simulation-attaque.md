# Simulation d'attaque

Maintenant que nous avons toutes nos machines sur notre Wazuh, nous pouvons tester si notre systéme fonctionne.

![](img/Capture%20d'écran_20261130_095853.png)

Debian2 fait tourner un serveur Apache2, nous allons simulé une attaque où l'attaquant tente de récupéré les fichiers d'un .git oublié ou d'un fichier .env qui serais resté.

Le test sera cours, ce n'est qu'un PoC.

(Fichier .sh dans le github --> test.sh)

Nous allons aussi configurer la régles Wazuh pour detecter cela

sur la vm Apache : `/var/ossec/etc/ossec.conf`

```
<localfile>
  <log_format>apache</log_format>
  <location>/var/log/apache2/access.log</location>
</localfile>
```

Sur la VM Wazuh: `/var/ossec/etc/rules/local_rules.xml`

```
<group name="local,apache,lab_recon,">
  <rule id="100240" level="5">
    <if_sid>31101</if_sid>
    <protocol type="pcre2">^GET$</protocol>
    <id type="pcre2">^(?:403|404)$</id>
    <url type="pcre2">^/(?:\.env(?:\.bak)?|\.git/(?:HEAD|config)|backup\.zip|config\.php\.bak)$</url>
    <description>Apache : tentative d'accès à un chemin sensible à la racine</description>
  </rule>

  <rule id="100241" level="8" frequency="5" timeframe="60">
    <if_matched_sid>100240</if_matched_sid>
    <same_source_ip />
    <description>Apache : tentatives répétées d'accès à des chemins sensibles depuis une même IP</description>
  </rule>
</group>

```

Maintenant que cela est en place, nous pouvons lancer notre "attaque"

![](img/Capture%20d'écran_20261130_103124.png)

![](img/Capture%20d'écran_20261130_103203.png)

Comme on peut voir, notre attaque est bien détécté par le Wazuh et remonte bien dans Threat Hunting