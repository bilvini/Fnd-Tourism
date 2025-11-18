// src/pages/Contact.js
import React from 'react';
import ContactForm from '../components/ContactForm';

function Contact() {
    return (
        <section id="contact">
            <div className="container">
                <h2>Contact Us</h2>
                <p>Have questions? Reach out to us!</p>
                <ContactForm />
            </div>
        </section>
    );
}

export default Contact;
