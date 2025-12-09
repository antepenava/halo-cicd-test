-- liquibase formatted sql
-- changeset HALO:1764329058620 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_sdea.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_sdea.sql:null:d9b4c70c50c4b1065cf7bd67eb579712c883e9f9:create

create or replace force editionable view halo.view_orgentities_sdea (
    master_title,
    master_id,
    master_parent_title,
    master_parent_id,
    master_wf_id,
    master_parent_wf_id
) as
    select
        m.master_title,
        m.master_id,
        p.master_title master_parent_title,
        p.master_id    master_parent_id,
        m.master_wf_id,
        p.master_wf_id master_parent_wf_id
    from
        gom_process_master m
        left join gom_process_master p on p.master_id = m.master_parent_id
                                          and p.current_revision = 1
    where
            m.master_wf_id = 1221 -- External parties / SDEAs  
        and m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    order by
        1 asc;

