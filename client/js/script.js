/* ===================================================================
   AJOUT : script.js
   Gère l'ouverture et la fermeture du menu burger (mobile/tablette).
   Le menu et le bouton ne changent que via l'ajout/retrait de la
   classe "active" — tout le style visuel reste géré dans style.css.
=================================================================== */

// On récupère les éléments dont on a besoin
const burger = document.getElementById('burger');
const menu = document.getElementById('menu-mobile');
const overlay = document.getElementById('overlay');
const body = document.body;

// Fonction qui ouvre le menu
function openMenu() {
    burger.classList.add('active');
    menu.classList.add('active');
    overlay.classList.add('active');
    burger.setAttribute('aria-expanded', 'true');
    // On bloque le défilement de la page derrière le menu ouvert
    body.style.overflow = 'hidden';
}

// Fonction qui ferme le menu
function closeMenu() {
    burger.classList.remove('active');
    menu.classList.remove('active');
    overlay.classList.remove('active');
    burger.setAttribute('aria-expanded', 'false');
    body.style.overflow = '';
}

// Clic sur le burger : on ouvre si fermé, on ferme si ouvert
burger.addEventListener('click', () => {
    const isOpen = menu.classList.contains('active');
    if (isOpen) {
        closeMenu();
    } else {
        openMenu();
    }
});

// Clic sur l'overlay (en dehors du menu) : on ferme le menu
overlay.addEventListener('click', closeMenu);

// Clic sur un lien du menu : on ferme le menu (utile en navigation d'une seule page)
const menuLinks = menu.querySelectorAll('a');
menuLinks.forEach((link) => {
    link.addEventListener('click', closeMenu);
});

// Si l'utilisateur agrandit la fenêtre (ex: passage mobile -> desktop)
// et dépasse 1024px, on referme le menu pour éviter un état bloqué.
window.addEventListener('resize', () => {
    if (window.innerWidth > 1024 && menu.classList.contains('active')) {
        closeMenu();
    }
});
