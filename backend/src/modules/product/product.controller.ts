import Product from "./product.model";
import cloudinary from "../../config/cloudinary";
import { Request, Response } from "express";
import User from "../user/user.model";



export const createProduct = async (req: Request, res: Response) => {
    try {
        const {
            title,
            description,
            category,
            price,
            images,
            location,
            locationName,
            userId
        } = req.body;

        // basic validation
        if (
            !title ||
            !description ||
            !price ||
            !images ||
            !location ||
            !locationName ||
            !userId
        ) {
            return res.status(400).json({
                message: "All required fields must be provided",
            });
        }

        // create product
        const product = await Product.create({
            title,
            description,
            category,
            price,
            images,
            location,
            locationName,
            userId: userId
        });

        return res.status(201).json({
            message: "Product created successfully",
            product,
        });
    } catch (error) {
        console.error("Create product error:", error);
        return res.status(500).json({
            message: "Something went wrong while creating product",
        });
    }
};

export const deleteProduct = async (req: Request, res: Response) => {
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

export const getAllProducts = async (
    req: Request,
    res: Response
) => {
    try {
        const { userId } = req.params;

        // 1️⃣ get user
        const user = await User.findById(userId).select("location");

        if (!user || !user.location?.coordinates) {
            return res.status(404).json({
                message: "User location not found",
            });
        }

        const [userLng, userLat] = user.location.coordinates;

        // 2️⃣ geo query products near user
        const products = await Product.aggregate([
            {
                $geoNear: {
                    near: {
                        type: "Point",
                        coordinates: [userLng, userLat],
                    },
                    distanceField: "distance", // meters
                    maxDistance: 50 * 1000, // 50 km
                    spherical: true,
                    query: { isActive: true },
                },
            },
            {
                $project: {
                    title: 1,
                    description: 1,
                    category: 1,
                    price: 1,
                    images: 1,
                    userId: 1,
                    locationName: 1,
                    isActive: 1,

                    // meters → km
                    distance: {
                        $divide: ["$distance", 1000],
                    },

                    latitude: {
                        $arrayElemAt: ["$location.coordinates", 1],
                    },
                    longitude: {
                        $arrayElemAt: ["$location.coordinates", 0],
                    },
                },
            },
            {
                $sort: { distance: 1 }, // nearest first
            },
        ]);

        return res.status(200).json({
            count: products.length,
            products,
        });
    } catch (error) {
        console.error("Nearby products error:", error);
        return res.status(500).json({
            message: "Failed to fetch nearby products",
        });
    }
};