const Conducteur = require('../Models/ConducteurModel');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const crypto = require('crypto');
const sendEmail = require('../mailer'); // Assurez-vous que ce fichier existe et fonctionne correctement.

const JWT_SECRET = process.env.JWT_SECRET || "secretconducteur";

// Inscription Conducteur
exports.registerConducteur = async (req, res) => {
    try {
        const { name, email, password, permis, vehicule } = req.body;

        const existingUser = await Conducteur.findOne({ email });
        if (existingUser) return res.status(400).json({ message: "Email déjà utilisé." });

        const hashedPassword = await bcrypt.hash(password, 10);
        const newConducteur = new Conducteur({ name, email, password: hashedPassword, permis, vehicule });
        await newConducteur.save();

        res.status(201).json({ message: "Conducteur inscrit avec succès" });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Connexion Conducteur
exports.loginConducteur = async (req, res) => {
    try {
        const { email, password } = req.body;
        const conducteur = await Conducteur.findOne({ email });

        if (!conducteur) return res.status(400).json({ message: "Conducteur non trouvé" });

        const isMatch = await bcrypt.compare(password, conducteur.password);
        if (!isMatch) return res.status(400).json({ message: "Mot de passe incorrect" });

        const token = jwt.sign({ id: conducteur._id }, JWT_SECRET, { expiresIn: '7d' });

        res.json({ token, conducteur: { id: conducteur._id, name: conducteur.name, email: conducteur.email, permis: conducteur.permis, vehicule: conducteur.vehicule } });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Mot de passe oublié
exports.forgotPassword = async (req, res) => {
    try {
        const { email } = req.body;
        const conducteur = await Conducteur.findOne({ email });

        if (!conducteur) return res.status(404).json({ message: "Conducteur non trouvé." });

        // Générer un token de réinitialisation
        const resetToken = crypto.randomBytes(32).toString('hex');

        // Enregistrer le token et sa date d'expiration dans la base de données
        conducteur.resetPasswordToken = resetToken;
        conducteur.resetPasswordExpires = Date.now() + 3600000; // 1 heure d'expiration

        await conducteur.save();

        // Envoi de l'email de réinitialisation
        const options = {
            email: conducteur.email,
            subject: "Réinitialisation du mot de passe",
            message: `Bonjour ${conducteur.name},\n\nCliquez sur ce lien pour réinitialiser votre mot de passe :\n\n http://localhost:5000/api/conducteur/reset-password/${resetToken} \n\nCe lien est valable pendant 1 heure.`
        };

        await sendEmail(options);

        res.json({ message: "Email de réinitialisation envoyé." });

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Réinitialisation du mot de passe
exports.resetPassword = async (req, res) => {
    try {
        const { token } = req.params;  // Récupérer le token
        const { password } = req.body;

        // Vérification du token
        const conducteur = await Conducteur.findOne({
            resetPasswordToken: token,
            resetPasswordExpires: { $gt: Date.now() }  // Vérifier si le token n'est pas expiré
        });

        if (!conducteur) {
            return res.status(400).json({ message: "Token invalide ou expiré." });
        }

        // Hash du nouveau mot de passe
        const hashedPassword = await bcrypt.hash(password, 10);
        conducteur.password = hashedPassword;
        conducteur.resetPasswordToken = undefined;
        conducteur.resetPasswordExpires = undefined;

        await conducteur.save();

        res.json({ message: "Mot de passe réinitialisé avec succès." });

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Mettre à jour les informations d'un conducteur
exports.updateConducteur = async (req, res) => {
    try {
        const { name, permis, vehicule } = req.body;
        const conducteur = await Conducteur.findByIdAndUpdate(req.params.id, { name, permis, vehicule }, { new: true });
        if (!conducteur) return res.status(404).json({ message: "Conducteur non trouvé" });
        res.status(200).json({ conducteur });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Obtenir les informations d'un conducteur par ID
exports.getConducteur = async (req, res) => {
    try {
        const conducteur = await Conducteur.findById(req.params.id);
        if (!conducteur) {
            return res.status(404).json({ message: "Conducteur non trouvé" });
        }
        res.status(200).json(conducteur);
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};
