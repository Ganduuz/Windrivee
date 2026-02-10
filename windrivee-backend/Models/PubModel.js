const mongoose = require('mongoose');

const publiciteSchema = new mongoose.Schema({
    conducteurId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'Conducteur',
        required: true
    },
    description: {
        type: String,
        required: true
    },
    vehiculeId: {
        type: String,
        required: true
    },
    status: {
        type: String,
        enum: ['active', 'inactive'],
        default: 'inactive'
    }
});

const Publicite = mongoose.model('Publicite', publiciteSchema);
module.exports = Publicite;
