# E-commerce site

![HTML](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)


Ceci est la réalisation d'un site vitrine E-commerce dans le cadre academique donné par PrimeTek Academy pour le programme Codecamp-french July-26

---

## 📚 Table des matières

- [Aperçu](#aperçu)
  - [Capture d'écran](#capture-décran)
  - [Fonctionnalités](#fonctionnalités)
  - [Liens](#liens)
- [Mon processus](#mon-processus)
  - [Construit avec](#construit-avec)
  - [Ce que j'ai appris](#ce-que-jai-appris)
  - [Développement continu](#développement-continu)
  - [Ressources utiles](#ressources-utiles)
  - [Collaboration avec l'IA](#collaboration-avec-lia)
- [Installation](#installation)
- [Auteur](#auteur)
- [Remerciements](#remerciements)

---

## Aperçu

### Capture d'écran

![Capture du projet](images/screenshot.png)

### Fonctionnalités

- Fonctionnalité 1
- Fonctionnalité 2
- Fonctionnalité 3
- Interface responsive
- Compatible avec les navigateurs modernes

### Liens

- Dépôt GitHub : [Lien du dépôt](#)
- Démonstration en ligne : [Voir le projet](#)

---

## Mon processus

### Construit avec

- HTML5 sémantique
- CSS3
- Flexbox / CSS Grid
- JavaScript (ES6+)
- Design responsive

---

### Ce que j'ai appris

Grâce à ce projet, j'ai appris à :

- Créer une navigation par ancres avec défilement fluide et gestion du décalage de l'en-tmete fixe(scroll-margin-top).


```css
html{
    scroll-behavior: smooth;
}

section{
  scroll-margin-top: 80px;
}
```

- Mettre en place un effet de soulignement animé au survol des liens de navigation.

```css
.menu ul li a{
    text-decoration: none;
    color: #1F2326;
}

.menu ul li a::after{
    content: '';
    position: absolute;
    width: 100%;
    height: 2px;
    left: 0;
    bottom: -5px;
    background: #d76141;
    transform: scaleX(0);
    transform-origin: left;
    transition: transform 0.3s ease;
}

.menu ul li a:hover::after{
    transform: scaleX(1);
}
```

---

### Développement continu

Pour mes prochains projets, je souhaite :

- ...
- ...
- ...

---

### Ressources utiles

- [Nom de la ressource](#) – Ce qu'elle m'a apporté.
- [Nom de la ressource](#) – Pourquoi elle m'a été utile.

---

### Collaboration avec l'IA

Indique comment tu as utilisé l'IA.

Exemple :

> Ce projet a été réalisé sans l'aide de l'IA afin de renforcer mes bases et ma capacité à résoudre les problèmes par moi-même.

ou

> L'IA a uniquement été utilisée pour relire le code et améliorer la documentation.

---

## Installation

Si le projet nécessite une installation :

```bash
git clone https://github.com/...
cd nom-du-projet
npm install
npm run dev
```

Pour un projet HTML/CSS/JavaScript simple, tu peux écrire :

> Aucune installation n'est nécessaire. Il suffit d'ouvrir le fichier `index.html` dans un navigateur.

---

## Auteur

- GitHub : [Ton GitHub](#)
- Frontend Mentor : [Ton profil](#)
- LinkedIn : [Ton LinkedIn](#)
- Portfolio : [Ton portfolio](#)

---

## Remerciements

- Merci à ...
- Merci à ...
- Merci à ...