const express = require('express');
const router = express.Router();
const { 
    registerConducteur, 
    loginConducteur, 
    updateConducteur, 
    getConducteur, 
    forgotPassword, 
    resetPassword 
} = require('../Controllers/ConducteurControllers');

// Inscription conducteur
router.post('/register', registerConducteur);

// Connexion conducteur
router.post('/login', loginConducteur);

// Mettre à jour un conducteur
router.put('/update/:id', updateConducteur);

// Récupérer un conducteur par ID
router.get('/:id', getConducteur);

// Mot de passe oublié (envoi du lien de réinitialisation)
router.post('/forgot-password', forgotPassword);

// Réinitialisation du mot de passe
router.post('/reset-password/:token', resetPassword);

module.exports = router;
