import mongoose, { Schema, Document } from "mongoose";


const UserSchema = new Schema(
    {
        name: {
            type: String,
            required: true,
            trim: true,
        },

        profileImage: {
            url: {
                type: String,
                default: null,
            },
            publicId: {
                type: String,
                default: null,
            },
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

        rating: {
            type: Number,
            default: 0,
            min: 0,
            max: 5,
        },
        location: {
            type: {
                type: String,
                enum: ["Point"],
                default: "Point"
            },
            coordinates: {
                type: [Number],
                index: '2dsphere'
            }
        },
        locationName: {
            type: String
        }

    },
    {
        timestamps: true,
    }
);

const User = mongoose.model("User", UserSchema);

export default User;
