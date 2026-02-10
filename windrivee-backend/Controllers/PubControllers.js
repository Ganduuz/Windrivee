const Publicite = require('../Models/PubliciteModel');

// Créer une publicité
exports.createPublicite = async (req, res) => {
    try {
        const { conducteurId, description, vehiculeId } = req.body;

        // Vérifier si un conducteur existe avec cet ID
        const conducteur = await Conducteur.findById(conducteurId);
        if (!conducteur) return res.status(404).json({ message: "Conducteur non trouvé" });

        // Créer une nouvelle publicité
        const newPublicite = new Publicite({
            conducteurId,
            description,
            vehiculeId,
            status: 'inactive'  // Par défaut, la publicité est inactive
        });

        await newPublicite.save();
        res.status(201).json({ message: "Publicité créée avec succès", publicite: newPublicite });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Mettre à jour une publicité
exports.updatePublicite = async (req, res) => {
    try {
        const { description, status } = req.body;
        const publicite = await Publicite.findByIdAndUpdate(req.params.id, { description, status }, { new: true });

        if (!publicite) return res.status(404).json({ message: "Publicité non trouvée" });

        res.status(200).json({ message: "Publicité mise à jour", publicite });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Obtenir toutes les publicités
exports.getPublicites = async (req, res) => {
    try {
        const publicites = await Publicite.find().populate('conducteurId', 'name email'); // Optionnel : remplace ID conducteur par ses infos
        res.status(200).json(publicites);
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};

// Supprimer une publicité
exports.deletePublicite = async (req, res) => {
    try {
        const publicite = await Publicite.findByIdAndDelete(req.params.id);

        if (!publicite) return res.status(404).json({ message: "Publicité non trouvée" });

        res.status(200).json({ message: "Publicité supprimée avec succès" });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};
