-- liquibase formatted sql
-- changeset HALO:1764329073434 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_rep_destinations.sql
-- sqlcl_snapshot src/database/halo/views/view_rep_destinations.sql:null:42c8734d0cf5308fa39b758b86c1306fe5d2a7d8:create

create or replace force editionable view halo.view_rep_destinations (
    orgentity,
    orgentity_id
) as
    select
        gm.master_title orgentity,
        gm.master_id    orgentity_id
    from
             gom_process_master gm
        join gom_orgentities go on go.orgentities_id = gm.master_id
                                   and go.revision = gm.revision
                                   and go.orgentities_rep_destination = 1
    where
        gm.master_wf_id in ( 1221, 83, 1282 )
        and gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

