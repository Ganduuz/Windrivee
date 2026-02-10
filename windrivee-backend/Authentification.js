const jwt = require('jsonwebtoken');
const JWT_SECRET = process.env.JWT_SECRET || "secretconducteur";

const verifyToken = (req, res, next) => {
    const token = req.header('Authorization')?.split(' ')[1]; // Récupérer le token dans le header

    if (!token) return res.status(401).json({ message: "Accès refusé, token manquant" });

    try {
        const decoded = jwt.verify(token, JWT_SECRET);
        req.user = decoded; // Ajouter l'ID du conducteur à la requête
        next(); // Continuer vers la route suivante
    } catch (err) {
        res.status(400).json({ message: "Token invalide" });
    }
};

module.exports = verifyToken;
