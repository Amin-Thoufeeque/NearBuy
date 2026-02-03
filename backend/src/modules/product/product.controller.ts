import Product from "./product.model";
import cloudinary from "../../config/cloudinary";
import { Request, Response } from "express";


export const deleteProduct = async (req:Request, res:Response) => {
    try {
        const productId = req.params.id;
        const userId = req.params.id;

        // 1️⃣ Find product
        const product = await Product.findById(productId);

        if (!product) {
            return res.status(404).json({
                message: "Product not found",
            });
        }

        // 2️⃣ Authorization check
        if (product.userId.toString() !== userId) {
            return res.status(403).json({
                message: "Not allowed to delete this product",
            });
        }

        // 3️⃣ Delete images from Cloudinary
        const publicIds = product.images.map(
            (img) => img.publicId,
        );

        if (publicIds.length > 0) {
            await cloudinary.api.delete_resources(
                publicIds,
                { resource_type: "image" }
            );
        }

        // 4️⃣ Delete product from DB
        await product.deleteOne();

        return res.status(200).json({
            message: "Product deleted successfully",
        });
    } catch (error) {
        console.error("Delete product error:", error);
        return res.status(500).json({
            message: "Internal server error",
        });
    }
};
