import { Request, Response } from "express";
import mongoose from "mongoose";
import Product from "../product/product.model";
import TradeRequestModel from "./trade.model";

export const sendTradeRequest = async (
    req: Request,
    res: Response
) => {
    try {
        const { productId, buyerId, message } = req.body;

        // 1️⃣ Validate ObjectIds
        if (
            !mongoose.Types.ObjectId.isValid(productId) ||
            !mongoose.Types.ObjectId.isValid(buyerId)
        ) {
            return res.status(400).json({
                message: "Invalid productId or buyerId",
            });
        }

        const buyerObjectId = new mongoose.Types.ObjectId(buyerId);
        const productObjectId = new mongoose.Types.ObjectId(productId);

        // 2️⃣ Get product
        const product = await Product.findById(productObjectId);

        if (!product) {
            return res.status(404).json({
                message: "Product not found",
            });
        }

        // 3️⃣ Prevent requesting own product
        if (product.userId.toString() === buyerId) {
            return res.status(400).json({
                message: "You cannot request your own product",
            });
        }

        // 4️⃣ Prevent duplicate pending request
        const existingRequest = await TradeRequestModel.findOne({
            productId: productObjectId,
            buyerId: buyerObjectId,
            status: "pending",
        });

        if (existingRequest) {
            return res.status(409).json({
                message: "You already have a pending request for this product",
            });
        }

        // 5️⃣ Create trade request
        const tradeRequest = await TradeRequestModel.create({
            productId: productObjectId,
            buyerId: buyerObjectId,
            sellerId: product.userId,
            message,
        });

        return res.status(201).json({
            message: "Trade request sent successfully",
            tradeRequest,
        });
    } catch (error) {
        console.error("Send trade request error:", error);
        return res.status(500).json({
            message: "Failed to send trade request",
        });
    }
};
