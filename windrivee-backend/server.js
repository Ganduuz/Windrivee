require('dotenv').config();
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

// Import des routes
const conducteurRoutes = require('./Routes/ConducteurRoutes');
const entrepriseRoutes = require('./Routes/EntrepriseRoutes');

// Connexion à MongoDB
mongoose.connect('mongodb://127.0.0.1:27017/WinDrivee')
    .then(() => {
        console.log('Connexion réussie à MongoDB');
        
        // Lancement du serveur après une connexion réussie à MongoDB
        const PORT = process.env.PORT || 5000;
        app.listen(PORT, () => {
            console.log(`🚀 Serveur démarré sur le port ${PORT}`);
        });
    })
    .catch((err) => {
        console.error('Erreur de connexion à MongoDB : ', err);
        process.exit(1); 
    });

app.use('/api/conducteur', conducteurRoutes);
app.use('/api/entreprise', entrepriseRoutes);
