-- liquibase formatted sql
-- changeset HALODB:1764329898386 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_es.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_es.sql:null:673344520ca2a66fdf7d8463b0ccd4955b4ecf13:create

create or replace force editionable view halodb.vw_gom_es (
    es_id,
    es_createtime,
    es_user_id,
    es_signing_context,
    es_master_id,
    es_user_login,
    es_complete,
    revision,
    current_revision,
    es_completed_time,
    es_role,
    wf_task_instance_id,
    entity_id
) as
    select
        src.es_id,
        src.es_createtime,
        src.es_user_id,
        src.es_signing_context,
        src.es_master_id,
        src.es_user_login,
        src.es_complete,
        src.revision,
        src.current_revision,
        src.es_completed_time,
        src.es_role,
        src.wf_task_instance_id,
        src.entity_id
    from
        halodb.gom_es src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

