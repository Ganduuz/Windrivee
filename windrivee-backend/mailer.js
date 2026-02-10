const nodemailer = require('nodemailer');

const sendEmail = async (options) => {
    const transporter = nodemailer.createTransport({
        service: "gmail",
        host: "smtp.gmail.com",
        port: 587,
        auth: {
            user: process.env.EMAIL_USER || "gandouzakrem48@gmail.com",
            pass: process.env.EMAIL_PASS || "qmis bijv xuyd pvuj"
        }
    });

    const emailOptions = {
        from: 'Windrivee <support@windrivee.com>',
        to: options.email,
        subject: options.subject,
        text: options.message
    };

    await transporter.sendMail(emailOptions);
};

module.exports = sendEmail;
