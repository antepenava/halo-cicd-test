-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961221 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_es.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_es.sql:null:178145ffb01fb965f591da85b1ee118204bbd85d:create

create or replace force editionable view interface_datamart.vw_gom_es (
    es_id,
    es_user_id,
    es_master_id,
    wf_task_instance_id,
    revision,
    es_createtime,
    es_signing_context,
    es_user_login,
    es_complete,
    current_revision,
    es_completed_time,
    es_role,
    source_rowid
) as
    select
        src.es_id,
        src.es_user_id,
        src.es_master_id,
        src.wf_task_instance_id,
        src.revision,
        src.es_createtime,
        src.es_signing_context,
        src.es_user_login,
        src.es_complete,
        src.current_revision,
        src.es_completed_time,
        src.es_role,
        src.rowid as source_rowid
    from
        halodb.vw_gom_es src;

