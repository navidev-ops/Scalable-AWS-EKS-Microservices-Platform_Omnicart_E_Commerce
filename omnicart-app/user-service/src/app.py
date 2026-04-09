"""
OmniCart - User Service
Entry point for the user microservice.
"""

from flask import Flask
from flask_cors import CORS
from src.config.settings import Config
from src.routes.user_routes import user_bp
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(name)s - %(message)s"
)
logger = logging.getLogger(__name__)


def create_app(config=Config):
    app = Flask(__name__)
    app.config.from_object(config)
    CORS(app)

    # Register blueprints
    app.register_blueprint(user_bp, url_prefix="/api/v1/user")

    # Health check endpoint
    @app.route("/health")
    def health():
        return {"status": "healthy", "service": "user-service", "version": "1.0.0"}, 200

    @app.route("/ready")
    def ready():
        return {"status": "ready"}, 200

    logger.info("User service started on port 8001")
    return app


if __name__ == "__main__":
    app = create_app()
    app.run(host="0.0.0.0", port=8001, debug=app.config.get("DEBUG", False))
