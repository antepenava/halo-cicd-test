-- liquibase formatted sql
-- changeset HALO:1764329057910 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_internal.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_internal.sql:null:6416a861510ea12dd7c115a56ca0aeeca9afea84:create

create or replace force editionable view halo.view_orgentities_internal (
    orgentity,
    orgentity_id
) as
    select
        master_title orgentity,
        master_id    orgentity_id
    from
        gom_process_master
    where
        master_wf_id in ( 83 )
        and current_revision = 1
        and nvl(master_deactivated, 0) = 0;

