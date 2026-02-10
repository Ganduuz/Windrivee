const Entreprise = require('../Models/EntrepriseModel');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const crypto = require('crypto');
const nodemailer = require('nodemailer');
const JWT_SECRET = process.env.JWT_SECRET || "secretentreprise";
const sendEmail = require('../mailer');  // Assure-toi que le chemin est correct
// Inscription Entreprise
exports.registerEntreprise = async (req, res) => {
    try {
        const { name, email, password, siret } = req.body;

        // Validation du SIRET
        if (!siret || siret.length !== 14) {
            return res.status(400).json({ message: "Numéro SIRET invalide." });
        }

        const existingUser = await Entreprise.findOne({ email });
        if (existingUser) return res.status(400).json({ message: "Email déjà utilisé." });

        const hashedPassword = await bcrypt.hash(password, 10);
        const newEntreprise = new Entreprise({ name, email, password: hashedPassword, siret });
        await newEntreprise.save();

        res.status(201).json({ message: "Entreprise inscrite avec succès" });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Connexion Entreprise
exports.loginEntreprise = async (req, res) => {
    try {
        const { siret, password } = req.body; // On prend le SIRET et le mot de passe dans la requête
        const entreprise = await Entreprise.findOne({ siret }); // On cherche l'entreprise par SIRET

        if (!entreprise) return res.status(400).json({ message: "Entreprise non trouvée" });

        const isMatch = await bcrypt.compare(password, entreprise.password); // Comparaison du mot de passe
        if (!isMatch) return res.status(400).json({ message: "Mot de passe incorrect" });

        const token = jwt.sign({ id: entreprise._id }, JWT_SECRET, { expiresIn: '7d' }); // Génération du token

        res.json({ 
            token, 
            entreprise: { 
                id: entreprise._id, 
                name: entreprise.name, 
                siret: entreprise.siret // On retourne maintenant le SIRET dans la réponse
            } 
        });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};


// Mettre à jour les informations d'une entreprise
exports.updateEntreprise = async (req, res) => {
    try {
        const { name, email, siret } = req.body;

        // Vérifier si l'entreprise existe
        const entreprise = await Entreprise.findById(req.params.id);
        if (!entreprise) return res.status(404).json({ message: "Entreprise non trouvée" });

        // Mettre à jour les informations
        entreprise.name = name || entreprise.name;
        entreprise.email = email || entreprise.email;
        entreprise.siret = siret || entreprise.siret;

        await entreprise.save();
        res.status(200).json({ message: "Informations de l'entreprise mises à jour", entreprise });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Obtenir les informations d'une entreprise
exports.getEntreprise = async (req, res) => {
    try {
        const entreprise = await Entreprise.findById(req.params.id);

        if (!entreprise) return res.status(404).json({ message: "Entreprise non trouvée" });

        res.status(200).json(entreprise);
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

exports.forgotPassword = async (req, res) => {
    try {
        const { email } = req.body;
        const entreprise = await Entreprise.findOne({ email });

        if (!entreprise) return res.status(404).json({ message: "Entreprise non trouvée." });

        // Générer un token sécurisé
        const resetToken = crypto.randomBytes(32).toString('hex');
        entreprise.resetPasswordToken = resetToken;
        entreprise.resetPasswordExpires = Date.now() + 3600000; // 1 heure

        await entreprise.save();

        // Envoi de l'email de réinitialisation
        const options = {
            email: entreprise.email,
            subject: "Réinitialisation du mot de passe",
            message: `Bonjour ${entreprise.name},\n\nCliquez sur ce lien pour réinitialiser votre mot de passe :\n\n http://localhost:5000/api/entreprise/reset-password/${resetToken} \n\nCe lien est valable pendant 1 heure.`
        };

        // Utiliser sendEmail au lieu de sendResetPasswordEmail
        await sendEmail(options);

        res.json({ message: "Email de réinitialisation envoyé." });

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};


exports.resetPassword = async (req, res) => {
    try {
        const { token } = req.params;  // Récupérer le token
        const { password } = req.body;

        // Log du token pour vérifier si le bon token est envoyé
        console.log("Token reçu : ", token);

        const entreprise = await Entreprise.findOne({
            resetPasswordToken: token,
            resetPasswordExpires: { $gt: Date.now() }  // Vérifier si le token n'est pas expiré
        });

        if (!entreprise) {
            return res.status(400).json({ message: "Token invalide ou expiré." });
        }

        // Log pour voir la date d'expiration du token
        console.log("Expiration du token : ", entreprise.resetPasswordExpires);

        // Hash du nouveau mot de passe
        const hashedPassword = await bcrypt.hash(password, 10);
        entreprise.password = hashedPassword;
        entreprise.resetPasswordToken = undefined;
        entreprise.resetPasswordExpires = undefined;

        await entreprise.save();

        res.json({ message: "Mot de passe mis à jour avec succès." });

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

