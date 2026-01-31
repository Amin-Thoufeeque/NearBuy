import mongoose, { Schema, Document } from "mongoose";


const UserSchema = new Schema(
    {
        name: {
            type: String,
            required: true,
            trim: true,
        },

        email: {
            type: String,
            required: true,
            unique: true,
            lowercase: true,
            trim: true,
        },

        password: {
            type: String,
            required: true,
            select: false, 
        },

        isVerified: {
            type: Boolean,
            default: false,
        },

        rating: {
            type: Number,
            default: 0,
            min: 0,
            max: 5,
        },

        blockedUsers: [
            {
                type: Schema.Types.ObjectId,
                ref: "User",
            },
        ],
    },
    {
        timestamps: true,
    }
);

const User = mongoose.model("User", UserSchema);

export default User;
