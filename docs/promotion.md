# Promotion

1. CI builds image and pushes by git SHA
2. Update image tag in environments/dev
3. Verify health checks and dashboards
4. Promote same tag to stage, then prod
5. Tag release platform-YYYY.MM.DD
