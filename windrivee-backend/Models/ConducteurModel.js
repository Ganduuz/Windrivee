const mongoose = require('mongoose');

const ConducteurSchema = new mongoose.Schema({
    name: { type: String, required: true },
    email: { type: String, required: true, unique: true },
    password: { type: String, required: true },
    permis: { type: String, required: true },
    vehicule: { type: String, required: true },
    resetPasswordToken: { type: String },
    resetPasswordExpires: { type: Date }   
}, { timestamps: true });

module.exports = mongoose.model('Conducteur', ConducteurSchema);
