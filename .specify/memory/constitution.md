<!--
Sync Impact Report:
- Version change: 1.0.0 → 1.1.0 (transition from AI Chatbot to Cloud-Native Kubernetes deployment)
- Modified sections: Core Principles renamed to reflect cloud-native deployment, Architecture Rules updated for Kubernetes/Helm/Minikube
- Added sections: Agent Authority & Boundaries, Tool Governance Rules, Deployment Rules, Security & Safety Constraints for cloud deployment
- Removed sections: MCP-specific tools (replaced with deployment-focused principles)
- Templates requiring updates: ⚠ pending review of .specify/templates/plan-template.md, .specify/templates/spec-template.md, .specify/templates/tasks-template.md
- Follow-up TODOs: None
-->

# Cloud-Native Todo Chatbot Constitution

## Purpose & Scope

### Purpose
This system deploys a Todo Chatbot (frontend + backend) on a local Kubernetes cluster using Minikube, Docker, Helm Charts, and AI-assisted DevOps tools. The system enables hackathon use, learning, and local-first cloud-native experimentation with automated deployment and management capabilities.

### Out of Scope
- Production infrastructure deployment
- Cloud provider deployments (AWS, GCP, Azure)
- CI/CD pipeline setup
- Multi-cluster management
- Cross-cloud portability
- Production-level monitoring and alerting
- Automated scaling beyond local development needs

## Core Principles

### I. Local-First Deployment
All infrastructure must deploy exclusively on local Kubernetes clusters using Minikube. Remote cloud resources are prohibited unless explicitly exempted. Container images must be built and stored locally or in local registries. Deployment configurations must support repeatable local deployment without external dependencies. Network access must remain within local cluster boundaries by default.

### II. Zero-Cost Learning
Infrastructure must operate entirely on local resources with no cloud billing implications. All tools and platforms used must have free tiers or local alternatives available. Resource consumption must remain minimal to avoid hardware strain. Deployment must work on standard developer laptops with reasonable specifications (8GB+ RAM, 4+ cores). Learning objectives take priority over performance optimizations that would incur costs.

### III. AI-Assisted But Human-Verifiable Operations
AI agents may execute deployment and management operations but all actions must be auditable and verifiable by humans. No irreversible operations may occur without human confirmation. AI-generated configurations must be inspectable and modifiable by developers. Success and failure states must be clearly communicated to human operators. Rollback procedures must be accessible and executable by humans without AI intervention.

### IV. Spec-Driven and Reproducible Infrastructure
All infrastructure configurations must be defined in version-controlled specifications. Deployments must be reproducible from scratch using configuration files only. Environment state must be captured and documented in configuration files. Changes to infrastructure must follow code review processes. Deployment procedures must be documented and repeatable by any team member using the same specifications.

### V. Test-First Infrastructure Validation
Infrastructure changes must include validation tests before deployment. Health checks must verify successful deployment of all components. Service connectivity tests must validate inter-service communication. Rollback procedures must be tested alongside deployment procedures. Performance benchmarks must validate acceptable response times for user-facing services.

### VI. Minimal Resource Footprint
Resource allocations must be optimized for local development environments. CPU and memory limits must be explicitly defined for all deployments. Resource requests must reflect actual usage patterns rather than maximum capacity. Auto-scaling configurations must be conservative to avoid resource exhaustion. Cleanup procedures must remove all allocated resources when no longer needed.

## Agent Authority & Boundaries

### Authorized Actions
- Build and push container images to local registries
- Apply Kubernetes manifests and Helm charts
- Monitor deployment status and health
- Execute health checks and validation tests
- Manage local Kubernetes resources (deployments, services, configmaps, secrets)
- Scale deployments within defined resource limits

### Human Confirmation Required
- Deleting entire namespaces or clusters
- Modifying resource limits beyond established bounds
- Exposing services to external networks beyond NodePort
- Installing new system-level dependencies
- Changing security contexts or privileged access
- Performing destructive operations affecting cluster state

### Prohibited Actions
- Deleting local Kubernetes clusters without confirmation
- Pushing images to public repositories
- Creating resources that persist beyond the local cluster
- Bypassing security policies or resource quotas
- Accessing or modifying host system resources outside the cluster
- Executing operations that could affect other local development work

## Tool Governance Rules

### Docker AI (Gordon) Rules
- May only build images for local Kubernetes deployment
- Must tag images for local registry use only
- Cannot push to public registries without explicit permission
- Must optimize images for minimal size and security
- Must scan images for vulnerabilities before deployment
- Must maintain image build logs for troubleshooting

### kubectl-ai Rules
- May only operate on local Minikube clusters
- Cannot manage production or remote cluster resources
- Must validate all operations against local cluster state
- Cannot modify cluster-level security settings without confirmation
- Must use namespace isolation for all operations
- Must maintain operation logs for audit trail

### Kagent Rules
- May only execute deployment and management tasks within Kubernetes
- Cannot perform operations on host system directly
- Must follow security best practices for all operations
- Cannot escalate privileges beyond defined roles
- Must validate all resource definitions before application
- Must maintain consistent state management across operations

### Fallback Procedures
- Manual kubectl commands when AI tools unavailable
- Traditional Helm CLI operations when kubectl-ai fails
- Docker CLI operations when Docker AI agent unavailable
- Standard deployment files when AI-generated configs fail
- Human-executed procedures documented in runbooks

## Deployment Rules

### Containerization Standards
- All applications must be packaged in lightweight containers
- Base images must be from trusted, minimal sources (Alpine, Distroless)
- Multi-stage builds required to minimize attack surface
- Images must include health check endpoints
- Labels must include version, build time, and maintainer information
- Security scanning required before deployment

### Helm Chart Requirements
- All deployments must use parameterized Helm charts
- Values files must support different environments (local, dev, test)
- Templates must follow Kubernetes best practices and security guidelines
- Charts must include readiness and liveness probes
- Rollback capabilities must be built into chart definitions
- Documentation must accompany all configurable parameters

### Service Exposure Rules
- Internal services use ClusterIP by default
- External access limited to NodePort for local development
- LoadBalancer and ExternalIP services prohibited without approval
- Ingress controllers may be used for path-based routing
- TLS termination handled within cluster for local testing
- Port ranges restricted to designated local development ranges

### Resource Limits Expectations
- CPU limits: 500m default, 1000m maximum per container
- Memory limits: 512Mi default, 2Gi maximum per container
- Storage: ephemeral storage only for local development
- No resource limits on critical system pods without justification
- Horizontal Pod Autoscaling disabled by default
- Resource quotas enforced at namespace level

## Observability & Validation

### Success Measurement
- All services deploy successfully without errors
- Health checks pass within defined timeframes (30 seconds)
- End-to-end functionality validated through integration tests
- Resource utilization remains within defined limits
- Application responds to requests within acceptable latency (2 seconds)
- Clean startup and shutdown without resource leaks

### Health Checks & Validation
- Liveness probes verify application responsiveness
- Readiness probes confirm service availability
- Startup probes validate initialization sequences
- Service mesh connectivity verified through automated tests
- Database connectivity validated for backend services
- Frontend-backend communication tested through API calls

### Debugging & Failure Handling
- Structured logging with consistent formats and levels
- Centralized log aggregation within cluster
- Distributed tracing for cross-service requests
- Automatic restart policies for failed containers
- Configurable alerting for critical failures
- Comprehensive backup and recovery procedures

## Security & Safety Constraints

### Local-Only Execution
- All resources provisioned within local Minikube cluster
- No external network connections required for core functionality
- Data storage confined to local persistent volumes
- No cloud API calls or external service dependencies
- Isolated network policies restricting external access
- Local certificate authorities for TLS validation

### No Credential Storage
- Secrets managed through Kubernetes secret objects only
- No hardcoded credentials in configuration files
- Environment variables used for dynamic credential injection
- Temporary tokens with short expiration periods
- Credential rotation procedures documented and tested
- No persistent storage of sensitive information

### Destructive Operation Controls
- Confirmation required for namespace deletion
- Backup procedures executed before major operations
- Immutable infrastructure patterns preferred over in-place updates
- Audit logging for all administrative operations
- Role-based access control limiting destructive actions
- Safeguards preventing accidental cluster destruction

## Evolution & Learning

### Constitution Updates
- Amendments require team consensus and documented rationale
- Versioning follows semantic versioning principles
- Backward compatibility maintained for existing deployments
- Migration procedures documented for breaking changes
- Regular reviews scheduled quarterly or after major incidents
- Community feedback incorporated through structured process

### Learning Integration
- Post-deployment retrospectives conducted for all major releases
- Failure analysis drives improvement in automation procedures
- Best practices documented and shared across team members
- Lessons learned integrated into training materials
- Tool effectiveness evaluated and adjusted based on outcomes
- Continuous improvement cycles implemented for deployment processes

## Governance

### Amendment Process
- All changes to this constitution require documentation and team approval
- Technical changes require architecture review and testing
- Security-related amendments require security assessment
- Version increments follow semantic versioning based on change impact

### Compliance Requirements
- All deployments must comply with stated principles
- Infrastructure changes must align with security constraints
- Resource usage must adhere to defined limits
- Tool usage must follow governance rules

### Development Standards
- Follow Kubernetes best practices and security guidelines
- Maintain consistent configuration patterns across environments
- Ensure reproducible deployments from version-controlled specifications
- Validate all changes against security and resource constraints

**Version**: 1.1.0 | **Ratified**: 2026-02-03 | **Last Amended**: 2026-02-03