// src/components/DestinationCard.js
import React from 'react';

function DestinationCard({ destination }) {
    return (
        <div className="destination-card">
            <div className="img-wrap">
                <img src={destination.image} alt={destination.name} />
                <div className="img-overlay">{destination.name}</div>
            </div>
            <h3>{destination.name}</h3>
            <p>{destination.description}</p>
            <button>Learn More</button>
        </div>
    );
}

export default DestinationCard;
