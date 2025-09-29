# Utilise une image officielle Python
FROM python:3.11-slim

# Empêche Python de créer des fichiers .pyc
ENV PYTHONDONTWRITEBYTECODE=1
# Affiche les logs en temps réel
ENV PYTHONUNBUFFERED=1

# Crée et définit le dossier de travail dans le conteneur
WORKDIR /app

# Copie les requirements (à la racine du projet)
COPY requirements.txt .

# Installe les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copie le code Django
COPY tesi/ /app/

# Ouvre le port 8000 pour le serveur Django
EXPOSE 8900

# Commande par défaut (tu peux adapter à ton projet)
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
