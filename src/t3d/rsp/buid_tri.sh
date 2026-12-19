set -e

node ~/Documents/projects/rspl/dist/cli.mjs rspq_triangle.rspl \
    --no-rspq-wrapper --reorder --opt-time=30 \
    --patch RDPQ_Triangle_Send_Async \
    -o rspq_triangle_rspl.inc
