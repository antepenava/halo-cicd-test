-- liquibase formatted sql
-- changeset HALODB:1764329290367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\vw_gom_crs_report_materialized.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/vw_gom_crs_report_materialized.sql:null:940d133491196df4607e606ccbfb679b110c9c55:create

create materialized view halodb.vw_gom_crs_report_materialized (
    entity_id,
    record_id,
    crs_id,
    crs_revision,
    crs_name,
    crs_version_start,
    crs_version_end,
    therapy_name,
    compound_code,
    generic_name,
    safety_topic_name,
    risk_purpose,
    soc,
    domain_name,
    term_collection,
    term_collection_code,
    mq_version,
    crs_comment,
    additional_instructions,
    assigned_project_code,
    project_indication,
    project_code,
    reason,
    adr_status,
    sex_applicability,
    age_applicability,
    age_applicability_lower_limit,
    age_applicability_upper_limit,
    age_applicability_unit,
    last_updated,
    term_type,
    term_scope,
    term_record_id,
    term_revision,
    event_record_id,
    event_revision,
    cluster_ids_60,
    cluster_ids_95,
    cluster_ids_99_75,
    cluster_ids_100
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        vw_gom_crs_report;

