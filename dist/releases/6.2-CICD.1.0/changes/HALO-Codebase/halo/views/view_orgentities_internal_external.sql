-- liquibase formatted sql
-- changeset HALO:1764329057973 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_internal_external.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_internal_external.sql:null:7fa2a0982459255caa6fd7b81d78dbe45d2f36f8:create

create or replace force editionable view halo.view_orgentities_internal_external (
    orgentity,
    orgentity_id,
    master_orgentity_id
) as
    select
        master_title orgentity,
        master_id    orgentity_id,
        master_orgentity_id
    from
        gom_process_master
    where
        master_wf_id in ( 83, 1282 )
        and current_revision = 1
        and nvl(master_deactivated, 0) = 0
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

