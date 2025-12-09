-- liquibase formatted sql
-- changeset HALO:1764329050207 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_external_parties_in_programs.sql
-- sqlcl_snapshot src/database/halo/views/view_external_parties_in_programs.sql:null:d137475224dcbdf3c08c53cd115bf1dc8a9feeca:create

create or replace force editionable view halo.view_external_parties_in_programs (
    "Program Record ID",
    "Partner Record ID",
    "Actual end date"
) as
    select
        gm.child_id          as "Program Record ID",
        cross.orgentity_list as "Partner Record ID",
        gm.child_date_3      as "Actual end date"
    from
             gom_process_child gm
        join gom_process_master   gma on gma.master_id = gm.child_id
                                       and gma.revision = gm.child_revision
                                       and nvl(gma.master_deactivated, 0) = 0
        left join gom_process_crossref cross on cross.master_id = gm.child_id
                                                and cross.master_revision = gm.child_revision
    where
            gm.child_current_revision = 1
        and gma.master_wf_id = 241 -- Programs  
        ;

