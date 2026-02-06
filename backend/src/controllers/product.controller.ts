import { Request, Response } from "express";
import * as productService from "../services/product.service";

export const createProduct = async (req: Request, res: Response) => {
    try {
        const product = await productService.createProductService({
            ...req.body,
            userId: req.user!.id, // ✅ from auth middleware
        });

        res.status(201).json({
            message: "Product created successfully",
            product,
        });
    } catch (error: any) {
        if (error.message === "MISSING_FIELDS") {
            return res.status(400).json({ message: "All fields are required" });
        }

        res.status(500).json({ message: "Failed to create product" });
    }
};

export const deleteProduct = async (req: Request, res: Response) => {
    try {
        const { id } = req.params;
        const productId = Array.isArray(id) ? id[0] : id;

        await productService.deleteProductService(
            productId,
            req.user!.id
        );

        res.status(200).json({ message: "Product deleted successfully" });
    } catch (error: any) {
        if (error.message === "PRODUCT_NOT_FOUND") {
            return res.status(404).json({ message: "Product not found" });
        }

        if (error.message === "UNAUTHORIZED") {
            return res.status(403).json({ message: "Not allowed" });
        }

        res.status(500).json({ message: "Delete failed" });
    }
};

export const getAllProducts = async (req: Request, res: Response) => {
    try {
        const { id } = req.params;
        const userId = Array.isArray(id) ? id[0] : id;
        const products = await productService.getNearbyProductsService(
            userId
        );

        res.status(200).json({
            count: products.length,
            products,
        });
    } catch (error: any) {
        res.status(500).json({ message: "Failed to fetch products" });
    }
};
