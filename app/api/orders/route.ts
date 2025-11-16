import { NextResponse } from 'next/server';
import { sendMessage } from '@/lib/whatsapp';

export async function GET() {
  return NextResponse.json({
    orders: [],
    message: 'Orders API endpoint ready',
  });
}

export async function POST(request: Request) {
  const body = await request.json();

  if (body.customer && body.customer.phone) {
    try {
      await sendMessage(
        body.customer.phone,
        `Your order has been received! Order ID: ${body.id}`
      );
    } catch (error) {
      console.error(error);
    }
  }

  return NextResponse.json({
    success: true,
    data: body,
  });
}
