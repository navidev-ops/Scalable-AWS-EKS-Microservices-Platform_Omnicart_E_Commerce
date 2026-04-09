"""
OmniCart - Admin Service Routes
Defines all REST API endpoints for the admin service.
"""

from flask import Blueprint, request, jsonify
import logging

logger = logging.getLogger(__name__)
admin_bp = Blueprint("admin", __name__)


# ── Example CRUD endpoints ──────────────────────────────────

@admin_bp.route("/", methods=["GET"])
def list_admins():
    """List all admin records."""
    logger.info("GET /admins called")
    # TODO: Query RDS and return results
    return jsonify({"data": [], "count": 0, "service": "admin"}), 200


@admin_bp.route("/<string:item_id>", methods=["GET"])
def get_admin(item_id):
    """Get a single admin by ID."""
    logger.info("GET /admin/%s called", item_id)
    # TODO: Query RDS by ID
    return jsonify({"id": item_id, "service": "admin"}), 200


@admin_bp.route("/", methods=["POST"])
def create_admin():
    """Create a new admin record."""
    data = request.get_json()
    if not data:
        return jsonify({"error": "Request body is required"}), 400
    logger.info("POST /admin called with: %s", data)
    # TODO: Validate, persist to RDS, publish SNS event
    return jsonify({"message": "Admin created", "data": data}), 201


@admin_bp.route("/<string:item_id>", methods=["PUT"])
def update_admin(item_id):
    """Update an existing admin record."""
    data = request.get_json()
    if not data:
        return jsonify({"error": "Request body is required"}), 400
    logger.info("PUT /admin/%s called", item_id)
    # TODO: Update RDS record
    return jsonify({"message": "Admin updated", "id": item_id}), 200


@admin_bp.route("/<string:item_id>", methods=["DELETE"])
def delete_admin(item_id):
    """Delete a admin record."""
    logger.info("DELETE /admin/%s called", item_id)
    # TODO: Soft-delete in RDS
    return jsonify({"message": "Admin deleted", "id": item_id}), 200
