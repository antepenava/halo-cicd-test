-- liquibase formatted sql
-- changeset HALO:1764329057842 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_external.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_external.sql:null:4b7b9ac6c810da586a63d834643821ea3368dcd8:create

create or replace force editionable view halo.view_orgentities_external (
    master_title,
    master_id
) as
    select
        decode(par.master_title, null, gm.master_title, par.master_title
                                                        || ' > '
                                                        || gm.master_title) master_title,
        gm.master_id
    from
             view_orgentities goe
        join gom_process_master gm
        left join gom_process_master par on par.master_id = gm.master_parent_id
                                            and par.current_revision = 1 on gm.master_id = goe.orgentity_id
                                                                            and gm.current_revision = 1
                                                                            and nvl(gm.master_deactivated, 0) = 0
    where
        nvl(gm.master_wf_id, 0) in ( 1282 ) -- External parties  
        and nvl(goe.rep_destination, 0) = 0
    order by
        1 asc;

