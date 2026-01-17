# Chargement des bibliothèques nécessaires
library(factoextra)
library(cluster)
# Chargement du jeu de données mtcars
data(mtcars)

dim(mtcars)

df <- mtcars

# Standardisation des données pour les mettre à la même échelle
df_scaled <- scale(df)

summary(df_scaled)
set.seed(123)

# Application de l'algorithme K-means avec k=4 clusters
km4 <- kmeans(df_scaled, centers = 4, nstart = 25)

km4$size

km4$centers

km4$cluster

# Visualisation des clusters
fviz_cluster(km4, data = df_scaled, ellipse.type = "convex", geom= "point", ggtheme = theme_minimal())

# Ajout des résultats du clustering au dataframe original
mtcars_clustred <- mtcars
mtcars_clustred$cluster <- km4$cluster

# Calcul de la moyenne des variables pour chaque cluster
aggregate(mtcars, by = list(cluster = km4$cluster), FUN = mean)
km4$tot.withinss

# Détermination du nombre optimal de clusters
# Méthode "Within Sum of Squares" (Coude)
fviz_nbclust(
  df_scaled,
  kmeans,
  method = "wss"
)

# Méthode de la silhouette
fviz_nbclust(
  df_scaled,
  kmeans,
  method = "silhouette"
)

# Calcul et visualisation de la silhouette pour k=4
sil <- silhouette(km4$cluster, dist(df_scaled))

fviz_silhouette(sil)

mean(sil[, 3])

set.seed(1)
kmA <- kmeans(df_scaled, centers = 4)

set.seed(99)

kmB = kmeans(df_scaled, centers = 4)
kmA$tot.withinss
kmB$tot.withinss

set.seed(123)

# Test avec k=5 clusters
km5 <- kmeans(df_scaled, centers = 5, nstart = 25)

fviz_cluster(km5, data = df_scaled)
