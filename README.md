# Projet Clustering avec R

Ce projet utilise le langage R pour effectuer une analyse de clustering sur le jeu de données `mtcars`. L'objectif est de regrouper les voitures en fonction de leurs caractéristiques techniques.

## Description du Code

Le script `app.R` réalise les étapes suivantes :

1. **Chargement des données** : Importation du dataset `mtcars` et standardisation des variables pour qu'elles aient le même poids lors du calcul des distances.
2. **K-Means Clustering** : Application de l'algorithme K-Means pour partitionner les données. Nous testons initialement avec `k=4` clusters.
3. **Analyse du nombre optimal de clusters** : Utilisation de la méthode du coude (Elbow Method) et de la méthode de la silhouette pour déterminer le nombre idéal de groupes.
4. **Visualisation** : Création de graphiques pour visualiser les clusters et valider la segmentation.

## Illustrations

Voici quelques visualisations générées par le script :

### Visualisation des Clusters (k=4)
![Cluster Plot k=4](images/Cluster_plot_km4.png)

### Méthode du Coude (Elbow Method)
Cette méthode aide à choisir le nombre optimal de clusters en observant la diminution de la variance intra-cluster.
![Total Within Sum of Square](images/Total_Within_Sum_of_Square.png)

### Analyse de la Silhouette
La silhouette moyenne mesure la qualité du clustering. Une valeur proche de 1 indique que les points sont bien classés.
![Average Silhouette Width](images/Average_silhouette_width.png)

### Profil des Clusters (Silhouette Plot)
Visualisation détaillée de la silhouette pour chaque observation dans les clusters.
![Clusters Silhouette Plot](images/Clusters_silhouette_plot.png)

## Comment exécuter le projet

Assurez-vous d'avoir installé les packages `factoextra` et `cluster`.
Ouvrez le fichier `app.R` dans RStudio et exécutez le script ligne par ligne ou en entier.
