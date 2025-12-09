-- liquibase formatted sql
-- changeset HALO:1764329050127 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_ethic_committees.sql
-- sqlcl_snapshot src/database/halo/views/view_ethic_committees.sql:null:52ae7d56e3564cda63942d349b0bdc78ac7e3370:create

create or replace force editionable view halo.view_ethic_committees (
    committee_id,
    revision,
    current_revision,
    committee,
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
        go.orgentities_id      committee_id,
        go.revision            revision,
        gm.current_revision,
        gm.master_title        committee,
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
            gm.master_type = gom_get_common_profile_value('Investigator committees', 'Master type ID')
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

