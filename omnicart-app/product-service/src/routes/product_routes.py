"""
OmniCart - Product Service Routes
Defines all REST API endpoints for the product service.
"""

from flask import Blueprint, request, jsonify
import logging

logger = logging.getLogger(__name__)
product_bp = Blueprint("product", __name__)


# ── Example CRUD endpoints ──────────────────────────────────

@product_bp.route("/", methods=["GET"])
def list_products():
    """List all product records."""
    logger.info("GET /products called")
    # TODO: Query RDS and return results
    return jsonify({"data": [], "count": 0, "service": "product"}), 200


@product_bp.route("/<string:item_id>", methods=["GET"])
def get_product(item_id):
    """Get a single product by ID."""
    logger.info("GET /product/%s called", item_id)
    # TODO: Query RDS by ID
    return jsonify({"id": item_id, "service": "product"}), 200


@product_bp.route("/", methods=["POST"])
def create_product():
    """Create a new product record."""
    data = request.get_json()
    if not data:
        return jsonify({"error": "Request body is required"}), 400
    logger.info("POST /product called with: %s", data)
    # TODO: Validate, persist to RDS, publish SNS event
    return jsonify({"message": "Product created", "data": data}), 201


@product_bp.route("/<string:item_id>", methods=["PUT"])
def update_product(item_id):
    """Update an existing product record."""
    data = request.get_json()
    if not data:
        return jsonify({"error": "Request body is required"}), 400
    logger.info("PUT /product/%s called", item_id)
    # TODO: Update RDS record
    return jsonify({"message": "Product updated", "id": item_id}), 200


@product_bp.route("/<string:item_id>", methods=["DELETE"])
def delete_product(item_id):
    """Delete a product record."""
    logger.info("DELETE /product/%s called", item_id)
    # TODO: Soft-delete in RDS
    return jsonify({"message": "Product deleted", "id": item_id}), 200
