import { WABAClient, WABAErrorAPI } from 'whatsapp-business';

const whatsappClient = new WABAClient({
  accountId: process.env.WHATSAPP_ACCOUNT_ID || '',
  apiToken: process.env.WHATSAPP_API_TOKEN || '',
  phoneId: process.env.WHATSAPP_PHONE_ID || '',
});

export const sendMessage = async (to: string, message: string) => {
  try {
    const res = await whatsappClient.sendMessage({
      to,
      type: 'text',
      text: { body: message },
    });
    return res;
  } catch (err) {
    const error: WABAErrorAPI = err;
    console.error(error.message);
    throw error;
  }
};

export default whatsappClient;
