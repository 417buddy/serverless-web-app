/* eslint-disable no-console */

const response = {
    statusCode: 200,
    headers: {
        "Access-Control-Allow-Origin": "*",
        "Access-Control-Allow-Credentials": true,
    },
    body: JSON.stringify({
        message: 'Hello World!',
    }),
};

exports.lambdaHandler = async (event) => {
    console.log(`Event: ${JSON.stringify(event, null, 2)}`);
    
    // Handle CORS preflight requests
    if (event.httpMethod === 'OPTIONS') {
        return {
            statusCode: 200,
            headers: {
                "Access-Control-Allow-Origin": "*",
                "Access-Control-Allow-Methods": "GET, POST, PUT, DELETE, OPTIONS",
                "Access-Control-Allow-Headers": "Content-Type, Authorization, x-api-key",
            },
            body: "",
        };
    }
    
    return response;
};