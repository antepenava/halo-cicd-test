-- liquibase formatted sql
-- changeset HALO:1764329057770 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_all.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_all.sql:null:06e7db165aec588200a6cf74f833c73f403b1325:create

create or replace force editionable view halo.view_orgentities_all (
    orgentity,
    orgentity_id
) as
    select
        gm.master_title orgentity,
        gm.master_id    orgentity_id
    from
        gom_process_master gm
    where
        gm.master_wf_id in ( 83, 1282 )
        and gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

