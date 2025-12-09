-- liquibase formatted sql
-- changeset HALO:1764329072014 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_psmf_annex_a_qppv.sql
-- sqlcl_snapshot src/database/halo/views/view_psmf_annex_a_qppv.sql:null:52b4581f6e406cba3a27c582ececc4134f30954c:create

create or replace force editionable view halo.view_psmf_annex_a_qppv (
    "Country",
    "Responsible for pv",
    "Phone",
    "Mobile",
    "Email",
    "Backup person(s)",
    "Backup person email",
    "Backup person phone",
    "Backup person mobile",
    master_orgentity_id,
    "Organization",
    "Fax",
    "Address",
    "Postal",
    "City",
    "Address Country",
    "Backup FAX",
    "Mailbox",
    "Responsible person country",
    "Backup person country",
    "Responsible role",
    "Backup role"
) as
    select
        go.master_territory        as "Country",
        vu_qp.user_fullname        as "Responsible for pv",
        vu_qp.user_phone           as "Phone",
        vu_qp.user_mobile          as "Mobile",
        vu_qp.user_email           as "Email",
        vu_back.user_fullname      "Backup person(s)",
        vu_back.user_email         as "Backup person email",
        vu_back.user_phone         as "Backup person phone",
        vu_back.user_mobile        as "Backup person mobile",
        go.orgentity_id            master_orgentity_id,
        go.orgentity               as "Organization",
        vu_qp.user_fax,
        vu_qp.orgentities_address,
        vu_qp.orgentities_postal,
        vu_qp.orgentities_city,
        go_ter.territory,
        vu_back.user_fax           as "Backup FAX",
        go.orgentities_email_other "Mailbox",
        vu_qp.country              as "Responsible person country",
        vu_back.country            as "Backup person country",
        vu_qp.usergroup_name       "Responsible role",
        vu_back.usergroup_name     "Backup role"
    from
             view_orgentities go
        join view_orgentities_internal voi on voi.orgentity_id = go.orgentity_id
        left join view_territories          go_ter on go_ter.territory_id = go.orgentities_country
        left join view_useroverview         vu_qp on vu_qp.orgentities_id = go.orgentity_id
                                             and ( vu_qp.usergroup_name = gom_get_common_profile_value('PSMF Configuration', 'Annex A - QPPV Role'
                                             ) )
        left join view_useroverview         vu_back on vu_back.orgentities_id = go.orgentity_id
                                               and ( vu_back.usergroup_name = gom_get_common_profile_value('PSMF Configuration', 'Annex A - QPPV Backup Role'
                                               ) )
    where
        ( vu_qp.user_fullname is not null
          or vu_qp.user_fullname is not null
          or vu_back.user_fullname is not null );

