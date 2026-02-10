const express = require('express');
const { registerEntreprise, loginEntreprise,updateEntreprise ,forgotPassword, resetPassword } = require('../Controllers/EntrepriseControllers');

const router = express.Router();

router.post('/register', registerEntreprise);
router.post('/login', loginEntreprise);
router.put('/update/:id', updateEntreprise);
router.post('/forgot-password', forgotPassword); 
router.post('/reset-password/:token', resetPassword);
module.exports = router;
