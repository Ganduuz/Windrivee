const mongoose = require('mongoose');

const EntrepriseSchema = new mongoose.Schema({
    name: { type: String, required: true },
    email: { type: String, required: true, unique: true },
    password: { type: String, required: true },
    siret: { type: String, required: true },
    resetPasswordToken: String,  // Champ pour le token de réinitialisation
    resetPasswordExpires: Date,  // Champ pour la date d'expiration du token
});
module.exports = mongoose.model('Entreprise', EntrepriseSchema);
