import { NextResponse } from 'next/server'

export async function GET() {
  return NextResponse.json({
    challenges: [],
    message: 'Action Challenges API endpoint ready'
  })
}
