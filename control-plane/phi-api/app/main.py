from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(
    title="Phi Warehouse API",
    description="Phi Warehouse API",
    version="0.1.0",
)
# Add CORS middleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # configure per environment (use specific orgins in production)
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/health")
async def health_check():
    """Health check endpoint for monitoring and load balancers."""
    return {"status": "healthy"}


@app.get("/")
async def root():
    """Root endpoint."""
    return {"message": "Phi Warehouse control plane API"}
