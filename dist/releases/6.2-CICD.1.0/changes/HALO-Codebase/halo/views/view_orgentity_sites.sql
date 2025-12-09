-- liquibase formatted sql
-- changeset HALO:1764329058841 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentity_sites.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentity_sites.sql:null:d1f5c30ea54fbf2bd3de639f95add88e09b213cf:create

create or replace force editionable view halo.view_orgentity_sites (
    master_title,
    revision,
    master_id,
    master_wf_id,
    master_type,
    orgentities_email,
    orgentities_phone,
    orgentities_name,
    orgentities_address,
    orgentities_city,
    orgentities_postal,
    orgentities_country
) as
    select
        gm.master_title        master_title,
        gm.revision            revision,
        gm.master_id,
        1282                   master_wf_id,
        gm.master_type         master_type,
        go.orgentities_email   orgentities_email,
        go.orgentities_phone   orgentities_phone,
        go.orgentities_name    orgentities_name,
        go.orgentities_address orgentities_address,
        go.orgentities_city    orgentities_city,
        go.orgentities_postal  orgentities_postal,
        go.orgentities_country orgentities_country
    from
        gom_process_master gm
        left join gom_orgentities    go on go.orgentities_id = gm.master_id
                                        and gm.revision = go.revision
    where
            gm.master_wf_id = 1282
        and gm.master_type = 1;

