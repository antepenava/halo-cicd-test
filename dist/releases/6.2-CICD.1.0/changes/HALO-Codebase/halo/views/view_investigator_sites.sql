-- liquibase formatted sql
-- changeset HALO:1764329056498 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_investigator_sites.sql
-- sqlcl_snapshot src/database/halo/views/view_investigator_sites.sql:null:b3c1e09ed2d263e93f77e019c2f73978e302ed88:create

create or replace force editionable view halo.view_investigator_sites (
    site_id,
    revision,
    current_revision,
    site,
    master_type,
    master_wf_id,
    master_coreprocess,
    master_approved_revision,
    master_deactivated,
    orgentities_email,
    orgentities_phone,
    orgentities_name,
    orgentities_address,
    orgentities_city,
    orgentities_postal,
    orgentities_country
) as
    select
        go.orgentities_id      site_id,
        go.revision            revision,
        gm.current_revision,
        gm.master_title        site,
        gm.master_type         master_type,
        gm.master_wf_id,
        gm.master_coreprocess,
        gm.master_approved_revision,
        gm.master_deactivated,
        go.orgentities_email   orgentities_email,
        go.orgentities_phone   orgentities_phone,
        go.orgentities_name    orgentities_name,
        go.orgentities_address orgentities_address,
        go.orgentities_city    orgentities_city,
        go.orgentities_postal  orgentities_postal,
        go.orgentities_country orgentities_country
    from
        gom_process_master gm,
        gom_orgentities    go
    where
            gm.master_type = gom_get_common_profile_value('Investigator sites', 'Master type ID')
        and go.orgentities_id = gm.master_id
        and gm.revision = go.revision
        and gm.current_revision = 1
        and gm.master_id in (
            select
                orgentity_id
            from
                view_orgentities_all
        )
        and nvl(gm.master_deactivated, 0) = 0;

