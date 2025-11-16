import { NextResponse } from 'next/server'

export async function POST(request: Request) {
  const body = await request.json()
  return NextResponse.json({
    success: true,
    message: 'Support request received',
    data: body
  })
}
