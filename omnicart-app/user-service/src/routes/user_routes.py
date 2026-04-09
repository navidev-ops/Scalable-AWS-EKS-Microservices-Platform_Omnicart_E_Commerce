"""
OmniCart - User Service Routes
Defines all REST API endpoints for the user service.
"""

from flask import Blueprint, request, jsonify
import logging

logger = logging.getLogger(__name__)
user_bp = Blueprint("user", __name__)


# ── Example CRUD endpoints ──────────────────────────────────

@user_bp.route("/", methods=["GET"])
def list_users():
    """List all user records."""
    logger.info("GET /users called")
    # TODO: Query RDS and return results
    return jsonify({"data": [], "count": 0, "service": "user"}), 200


@user_bp.route("/<string:item_id>", methods=["GET"])
def get_user(item_id):
    """Get a single user by ID."""
    logger.info("GET /user/%s called", item_id)
    # TODO: Query RDS by ID
    return jsonify({"id": item_id, "service": "user"}), 200


@user_bp.route("/", methods=["POST"])
def create_user():
    """Create a new user record."""
    data = request.get_json()
    if not data:
        return jsonify({"error": "Request body is required"}), 400
    logger.info("POST /user called with: %s", data)
    # TODO: Validate, persist to RDS, publish SNS event
    return jsonify({"message": "User created", "data": data}), 201


@user_bp.route("/<string:item_id>", methods=["PUT"])
def update_user(item_id):
    """Update an existing user record."""
    data = request.get_json()
    if not data:
        return jsonify({"error": "Request body is required"}), 400
    logger.info("PUT /user/%s called", item_id)
    # TODO: Update RDS record
    return jsonify({"message": "User updated", "id": item_id}), 200


@user_bp.route("/<string:item_id>", methods=["DELETE"])
def delete_user(item_id):
    """Delete a user record."""
    logger.info("DELETE /user/%s called", item_id)
    # TODO: Soft-delete in RDS
    return jsonify({"message": "User deleted", "id": item_id}), 200
