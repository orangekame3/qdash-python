# QDash Client

A Python client library for the QDash REST API, automatically generated from OpenAPI specification.

> **🤖 Fully Auto-Generated**: Zero maintenance, always up-to-date, 100% type-safe

## Installation

```bash
pip install qdash-client
```

## Quick Start

```python
from qdash_client import AuthenticatedClient
from qdash_client.api.chip import list_chips

# Create client
client = AuthenticatedClient(
    base_url="https://api.qdash.example.com", 
    token="your-api-key"
)

# List chips
chips = list_chips.sync(client=client)
print(f"Found {len(chips)} chips")
```

## Authentication

```python
from qdash_client import AuthenticatedClient, Client
from qdash_client.api.auth import auth_login
from qdash_client.models import BodyAuthLogin

# API key authentication
client = AuthenticatedClient(base_url="https://api.example.com", token="your-key")

# Username/password authentication
public_client = Client(base_url="https://api.example.com")
login_data = BodyAuthLogin(username="user", password="pass")
response = auth_login.sync(client=public_client, body=login_data)
```

## Async Support

```python
import asyncio
from qdash_client import AuthenticatedClient
from qdash_client.api.chip import list_chips

async def main():
    async with AuthenticatedClient(
        base_url="https://api.qdash.example.com", 
        token="your-token"
    ) as client:
        chips = await list_chips.asyncio(client=client)
        print(f"Found {len(chips)} chips")

asyncio.run(main())
```

## API Coverage

This client covers **all** QDash API endpoints:

- **Authentication**: Login, logout, user management  
- **Chips**: List, details, executions, parameters
- **Calibration**: Execute, schedule, cron scheduling
- **Menus**: CRUD operations
- **Device Topology**: Get topology and plots
- **Files**: Download data and ZIP files
- **Settings**: Configuration
- **Tasks & Parameters**: Management
- **Backends**: List available backends

## Regenerating the Client

This project uses [Task](https://taskfile.dev) for automation:

```bash
# Install Task (if not already installed)
# macOS: brew install go-task
# Others: see https://taskfile.dev/installation/

# Generate/regenerate client
task regenerate

# Update only if API spec changed
task update

# Show available tasks
task --list

# Show project info
task info
```

### Manual Generation (if needed)

```bash
uv run openapi-python-client generate \
  --config .openapi-python-client-config.yaml \
  --url https://raw.githubusercontent.com/oqtopus-team/qdash/refs/heads/develop/docs/oas/openapi.json
```

## Why Auto-Generated?

✅ **Zero Maintenance** - API changes automatically reflected  
✅ **100% Coverage** - All endpoints included  
✅ **Type Safe** - Full IDE support and type checking  
✅ **Async Ready** - Built-in sync/async support  
✅ **Battle Tested** - Uses proven `openapi-python-client`

## License

Apache License 2.0
