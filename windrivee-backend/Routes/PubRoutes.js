const express = require('express');
const router = express.Router();
const { createPublicite, updatePublicite, getPublicites } = require('../Controllers/PubliciteController');

// Créer une publicité
router.post('/create', createPublicite);

// Mettre à jour une publicité
router.put('/update/:id', updatePublicite);

// Obtenir toutes les publicités
router.get('/', getPublicites);

module.exports = router;
