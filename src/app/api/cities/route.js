import { prisma } from "@/lib/prisma"
export async function GET(request) { 
    const cities = await prisma.city.findMany();
    return Response.json(cities)
}