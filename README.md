# Moteur de recommandation en Python

Recommandation de produits avec une interface Streamlit et une base PostgreSQL.
Projet académique, ISG Tunis.

## Méthodes
- **Filtrage collaboratif** : similarité cosinus entre utilisateurs
- **Basé sur le contenu** : TF-IDF sur les descriptions des produits
- **Time-aware** : pondération exponentielle des notes selon leur date
- **Hybride** : moyenne pondérée des trois

Chaque recommandation est accompagnée d'une explication.

Note : si toutes les notes ont la même date, l'application génère des dates simulées.

## Installation
1. `pip install -r requirements.txt`
2. Créer la base `recommandation`, puis exécuter `schema.sql`
3. Copier `.env.example` vers `.env` et renseigner le mot de passe
4. Ajouter des données dans les tables `produit`, `utilisateurs` et `notes`
5. `streamlit run app.py`

## Fichiers
| Fichier | Rôle |
|---|---|
| `app.py` | Application Streamlit |
| `content_based_filtering.py` | Filtrage par contenu (NLTK), en console |
| `collaborative_filtering.py` | Filtrage collaboratif, en console |
| `config.py` | Connexion à la base |
