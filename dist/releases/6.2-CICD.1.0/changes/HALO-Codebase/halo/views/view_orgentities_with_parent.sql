-- liquibase formatted sql
-- changeset HALO:1764329058684 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_with_parent.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_with_parent.sql:null:7da62786da87c544667a52a6f24d0ef0fe924010:create

create or replace force editionable view halo.view_orgentities_with_parent (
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
        join gom_process_master gm on gm.current_revision = 1
                                      and gm.master_id = goe.orgentity_id
                                      and nvl(gm.master_deactivated, 0) = 0
        left join gom_process_master par on par.master_id = gm.master_parent_id
                                            and par.current_revision = 1
                                            and nvl(par.master_deactivated, 0) = 0
    order by
        par.master_title,
        gm.master_title;

