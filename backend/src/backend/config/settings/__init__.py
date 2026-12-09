import os
from dotenv import load_dotenv, find_dotenv

load_dotenv(find_dotenv())

is_debug = os.getenv("DEBUG", "True").strip().lower() in ("true", "1", "yes")

if is_debug == "prod":
    from .prod import *
else:
    from .dev import *