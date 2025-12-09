-- liquibase formatted sql
-- changeset HALO:1764329057710 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities.sql:null:0bf6fe3eb2e7c7b5a40c005b81ead3ab30d8a29d:create

create or replace force editionable view halo.view_orgentities (
    orgentity,
    orgentity_id,
    rep_destination,
    master_territory,
    master_wf_id,
    master_parent_id,
    master_parent_title,
    orgentities_country,
    orgentities_email_other,
    master_parent_wf_id,
    master_region
) as
    select
        gm.master_title  orgentity,
        gm.master_id     orgentity_id,
        go.orgentities_rep_destination,
        terr.territory,
        gm.master_wf_id,
        gm.master_parent_id,
        par.master_title as master_parent_title,
        go.orgentities_country,
        go.orgentities_email_other,
        par.master_wf_id,
        terr.region
    from
        gom_process_master gm
        left join (
            select
                gxt.gxt_master_id,
                gxt.gxt_revision,
                listagg(vt.territory_id, ', ') within group(
                order by
                    1
                ) territory_id,
                listagg(vt.territory, ', ') within group(
                order by
                    1
                ) territory,
                listagg(vt.region, ', ') within group(
                order by
                    1
                ) region
            from
                     gom_process_master_x_territory gxt
                join view_territories vt on vt.territory_id = gxt.gxt_territory_id
            group by
                gxt.gxt_master_id,
                gxt.gxt_revision
        )                  terr on terr.gxt_revision = gm.revision
                  and terr.gxt_master_id = gm.master_id
        join gom_orgentities    go on go.orgentities_id = gm.master_id
                                   and go.current_revision = 1
        left join gom_process_master par on par.current_revision = 1
                                            and nvl(par.master_deactivated, 0) = 0
                                            and par.master_id = gm.master_parent_id
    where
        gm.master_wf_id in ( 83, 1282 )
        and gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

