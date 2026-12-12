use sdkwork_image_generation_service::ImageGenerationActor;

use crate::RepositoryError;

pub fn parse_scope_id(value: &str, field: &'static str) -> Result<i64, RepositoryError> {
    let value = value.trim();
    if value.is_empty() {
        return Err(RepositoryError::Validation(format!("{field} is required")));
    }
    value
        .parse::<i64>()
        .map_err(|_| RepositoryError::Validation(format!("{field} must be a numeric identifier")))
}

pub fn actor_user_id(actor: &ImageGenerationActor) -> Result<i64, RepositoryError> {
    match actor {
        ImageGenerationActor::User { user_id } => parse_scope_id(user_id, "user_id"),
        ImageGenerationActor::Anonymous { .. } => Ok(0),
        ImageGenerationActor::System { operator_id } => parse_scope_id(operator_id, "operator_id"),
    }
}

/// Parse an organization id into its BIGINT scope.
///
/// Numeric snowflake ids pass through; string-plane ids
/// (`iamorg-<uuid>`) project deterministically via the canonical
/// `sdkwork_utils_rust` mapping instead of failing every enterprise
/// write. Blank and negative values stay invalid.
pub fn parse_organization_scope_id(value: &str) -> Result<i64, RepositoryError> {
    let value = value.trim();
    if value.is_empty() {
        return Err(RepositoryError::Validation(
            "organization_id is required".to_string(),
        ));
    }
    match value.parse::<i64>() {
        Ok(parsed) if parsed >= 0 => Ok(parsed),
        Ok(_) => Err(RepositoryError::Validation(
            "organization_id must be a numeric identifier".to_string(),
        )),
        Err(_) => Ok(sdkwork_utils_rust::mapped_organization_scope_id(value) as i64),
    }
}

pub fn organization_id(
    scope: &sdkwork_image_generation_workflow_service::ImageGenerationScope,
) -> Result<i64, RepositoryError> {
    match scope.organization_id.as_deref() {
        Some(value) if !value.trim().is_empty() => parse_organization_scope_id(value),
        _ => Ok(0),
    }
}
