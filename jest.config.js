module.exports = {
  testEnvironment: 'node',
  roots: ['<rootDir>/'],
  testMatch: ['**/*.test.js'],
  collectCoverageFrom: [
    'src/**/*.{js,jsx,ts,tsx}',
    '!src/**/node_modules/*',
  ],
};