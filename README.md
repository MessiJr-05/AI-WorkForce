# TelephonyExecution Service Deployment Files

This package contains deployment artifacts for AI_WORKFORCE TelephonyExecution Service.

## Port and paths

- Service port: `8124`
- Context path: `/api`
- Internal OpenAPI: `http://ui-governance-service:8124/api/v3/api-docs`
- External Gateway path: `https://dev.api.ai_workforce.com/telephony-execution/v3/api-docs`

## Files included

- `services/ui-governance-service/Dockerfile`
- `helm/ui-governance-service/Chart.yaml`
- `helm/ui-governance-service/values.yaml`
- `helm/ui-governance-service/templates/*`
- `helm/ui-governance-service/ui-governance-service-imageupdater.yaml`
- `k8s/ui-governance-service-argocd-application.yaml`
- `.github/workflows/ui-governance-service-dev.yml`

## Notes

- `deployment.yaml` uses `{{ .Values.service.targetPort }}` for container port.
- Redis env values are pulled from existing `app-config` secret.
- Hikari pool is limited to reduce RDS connection pressure.
