<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Ocean View Resort | Paradise Found</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>

    <body style="display: block; background: var(--bg-app);">
        <div class="welcome-container"
            style="min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 2rem;">
            <div class="welcome-card" style="max-width: 800px; width: 100%; animation: slideUp 0.8s ease-out;">
                <div style="text-align: center;">
                    <span
                        style="text-transform: uppercase; letter-spacing: 5px; color: var(--accent); font-weight: 700; font-size: 0.8rem;">THE
                        ULTIMATE ESCAPE</span>
                    <h1 style="margin-top: 1rem; font-size: 3rem; color: var(--primary);">Ocean View Resort</h1>
                    <p
                        style="font-size: 1.1rem; color: #666; margin-bottom: 3rem; max-width: 600px; margin-left: auto; margin-right: auto; line-height: 1.6;">
                        Experience a harmonious blend of luxury and nature on the pristine shores of Galle. Your
                        sanctuary awaits.
                    </p>

                    <div style="display: flex; gap: 1.5rem; justify-content: center; margin-bottom: 4rem;">
                        <a href="login.jsp" class="btn"
                            style="padding: 1.2rem 3.5rem; font-size: 1.1rem; border-radius: 18px; box-shadow: 0 10px 25px rgba(108, 92, 231, 0.3);">Login
                            Portal</a>
                        <a href="register.jsp" class="btn btn-secondary"
                            style="padding: 1.2rem 3.5rem; font-size: 1.1rem; border-radius: 18px; background: white; color: var(--primary); border: 2px solid var(--primary);">Join
                            Now</a>
                    </div>

                    <div
                        style="display: flex; justify-content: center; gap: 3rem; border-top: 1px solid rgba(0,0,0,0.05); padding-top: 3rem;">
                        <div style="text-align: center;">
                            <i class="fas fa-bed" style="color: var(--primary); margin-bottom: 0.5rem;"></i>
                            <div style="font-weight: 800; color: var(--primary); font-size: 1.2rem;">200+</div>
                            <div
                                style="font-size: 0.75rem; color: #aaa; text-transform: uppercase; letter-spacing: 1px;">
                                Luxury Rooms</div>
                        </div>
                        <div style="text-align: center;">
                            <i class="fas fa-star" style="color: var(--accent); margin-bottom: 0.5rem;"></i>
                            <div style="font-weight: 800; color: var(--primary); font-size: 1.2rem;">4.9/5</div>
                            <div
                                style="font-size: 0.75rem; color: #aaa; text-transform: uppercase; letter-spacing: 1px;">
                                Guest Rating</div>
                        </div>
                        <div style="text-align: center;">
                            <i class="fas fa-concierge-bell" style="color: var(--primary); margin-bottom: 0.5rem;"></i>
                            <div style="font-weight: 800; color: var(--primary); font-size: 1.2rem;">24/7</div>
                            <div
                                style="font-size: 0.75rem; color: #aaa; text-transform: uppercase; letter-spacing: 1px;">
                                Concierge</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <style>
            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        </style>
    </body>

    </html>