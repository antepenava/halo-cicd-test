-- liquibase formatted sql
-- changeset HALO:1764329058560 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_rep_destinations.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_rep_destinations.sql:null:f4b43ed28eafe24d06a385d79632f7fe95756152:create

create or replace force editionable view halo.view_orgentities_rep_destinations (
    master_id,
    master_title
) as
    select
        gm.master_id,
        gm.master_title
    from
             gom_process_master gm
        join gom_orgentities go on go.orgentities_id = gm.master_id
                                   and go.revision = gm.revision
                                   and go.orgentities_rep_destination = 1
    where
            nvl(gm.master_deactivated, 0) = 0
        and gm.current_revision = 1;

