import mongoose, { Schema } from "mongoose";



const tradeRequestSchema = new Schema(
    {
        productId: {
            type: Schema.Types.ObjectId,
            ref: "Product",
            required: true,
        },
        buyerId: {
            type: Schema.Types.ObjectId,
            ref: "User",
            required: true,
        },
        sellerId: {
            type: Schema.Types.ObjectId,
            ref: "User",
            required: true,
        },
        status: {
            type: String,
            enum: ["pending", "accepted", "rejected"],
            default: "pending",
        },
        message: {
            type: String,
            trim: true,
        },
    },
    { timestamps: true }
);
const TradeRequestModel = mongoose.model("TradeRequest", tradeRequestSchema);
export default TradeRequestModel;


