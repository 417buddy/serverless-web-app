const { lambdaHandler } = require('./src/hello-world/app');

describe('Lambda Handler Tests', () => {
    test('should return hello world message', async () => {
        const event = {
            httpMethod: 'GET',
            path: '/hello'
        };
        
        const result = await lambdaHandler(event);
        
        expect(result.statusCode).toBe(200);
        expect(result.headers['Access-Control-Allow-Origin']).toBe('*');
        
        const body = JSON.parse(result.body);
        expect(body.message).toBe('Hello World!');
    });
    
    test('should handle OPTIONS preflight request', async () => {
        const event = {
            httpMethod: 'OPTIONS',
            path: '/hello'
        };
        
        const result = await lambdaHandler(event);
        
        expect(result.statusCode).toBe(200);
        expect(result.headers['Access-Control-Allow-Origin']).toBe('*');
        expect(result.headers['Access-Control-Allow-Methods']).toBe('GET, POST, PUT, DELETE, OPTIONS');
    });
});