import { Request, Response } from "express";
import * as tradeService from "../services/trade.service";

export const sendTradeRequest = async (
    req: Request,
    res: Response
) => {
    try {
        if (!req.user) {
            return res.status(401).json({ message: "Unauthorized" });
        }

        const { productId, message } = req.body;

        const tradeRequest = await tradeService.sendTradeRequestService({
            productId,
            buyerId: req.user.id, // ✅ from auth middleware
            message,
        });

        res.status(201).json({
            message: "Trade request sent successfully",
            tradeRequest,
        });
    } catch (error: any) {
        if (error.message === "INVALID_IDS") {
            return res.status(400).json({
                message: "Invalid productId",
            });
        }

        if (error.message === "PRODUCT_NOT_FOUND") {
            return res.status(404).json({
                message: "Product not found",
            });
        }

        if (error.message === "OWN_PRODUCT_REQUEST") {
            return res.status(400).json({
                message: "You cannot request your own product",
            });
        }

        if (error.message === "DUPLICATE_REQUEST") {
            return res.status(409).json({
                message: "You already have a pending request",
            });
        }

        res.status(500).json({
            message: "Failed to send trade request",
        });
    }
};
