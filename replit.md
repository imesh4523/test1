# Overview

CloudAcc is a full-stack e-commerce marketplace specializing in premium cloud accounts from major providers like AWS, Google Cloud, Azure, and DigitalOcean. The platform enables users to browse, purchase, and manage cloud accounts with cryptocurrency payments through Cryptomus integration. It features user authentication, shopping cart functionality, order management, and an admin dashboard for managing products, orders, and users.

# User Preferences

Preferred communication style: Simple, everyday language.

# System Architecture

## Frontend Architecture
The client application is built with React and TypeScript using a modern component-based architecture:
- **UI Framework**: React with TypeScript for type safety
- **Styling**: Tailwind CSS with CSS custom properties for theming
- **Component Library**: Radix UI primitives with shadcn/ui components for consistent design
- **State Management**: TanStack Query for server state management and React hooks for local state
- **Routing**: Wouter for lightweight client-side routing
- **Form Handling**: React Hook Form with Zod schema validation
- **Build Tool**: Vite for fast development and optimized production builds

## Backend Architecture
The server follows a RESTful API design pattern:
- **Framework**: Express.js with TypeScript for the web server
- **Architecture Pattern**: Layered architecture with separate route handlers, business logic (storage), and data access layers
- **Authentication**: JWT-based authentication with role-based access control (user/admin)
- **Password Security**: bcrypt for password hashing
- **Middleware**: Custom authentication and authorization middleware
- **Error Handling**: Centralized error handling middleware

## Database Design
The system uses PostgreSQL with Drizzle ORM for type-safe database operations:
- **ORM**: Drizzle ORM with schema-first approach
- **Schema Location**: Shared schema in `/shared/schema.ts` for type consistency across client and server
- **Database Driver**: Neon serverless PostgreSQL driver for cloud deployment
- **Migrations**: Drizzle Kit for database migrations and schema management

### Core Entities:
- **Users**: Authentication, profile information, and role management
- **Products**: Cloud account listings with provider details, pricing, and features
- **Orders**: Purchase transactions with billing information and payment tracking
- **Order Items**: Individual products within orders with quantities and prices
- **Cart Items**: User shopping cart functionality with product relationships

## Authentication & Authorization
- **JWT Tokens**: Stateless authentication using JSON Web Tokens
- **Role-based Access**: User and admin roles with different permission levels
- **Protected Routes**: Client-side route protection based on authentication status
- **API Security**: Server-side middleware for endpoint protection
- **Session Management**: Token-based sessions with localStorage persistence

## Payment Integration
- **Payment Provider**: Cryptomus cryptocurrency payment gateway
- **Supported Currencies**: Bitcoin, Ethereum, USDT, and other cryptocurrencies
- **Payment Flow**: Order creation → Payment gateway redirect → Webhook verification → Order completion
- **Security**: Signature verification for webhook authenticity

## Admin Dashboard
Separate admin interface for business management:
- **Product Management**: CRUD operations for cloud account listings
- **Order Management**: Order tracking, status updates, and fulfillment
- **User Management**: User account administration and role management
- **Analytics**: Dashboard with key metrics and business insights

# External Dependencies

## Database
- **Neon PostgreSQL**: Serverless PostgreSQL database for scalable data storage
- **Drizzle ORM**: Type-safe database toolkit with automatic migrations

## Payment Processing
- **Cryptomus**: Cryptocurrency payment gateway for Bitcoin, Ethereum, and stablecoin transactions
- **Webhook Integration**: Real-time payment status updates

## UI Components
- **Radix UI**: Headless component primitives for accessibility and customization
- **shadcn/ui**: Pre-built component library with consistent design system
- **Lucide React**: Icon library for consistent iconography
- **React Icons**: Additional icon sets for brand logos (AWS, Google Cloud, etc.)

## Development Tools
- **Vite**: Build tool with Hot Module Replacement for development
- **TypeScript**: Static typing for both client and server code
- **TanStack Query**: Server state management and caching
- **React Hook Form**: Efficient form handling with validation
- **Zod**: Runtime type validation and schema parsing
- **Tailwind CSS**: Utility-first CSS framework for rapid UI development

## Authentication & Security
- **bcrypt**: Password hashing for user security
- **jsonwebtoken**: JWT token generation and verification
- **CORS**: Cross-origin request handling for API security