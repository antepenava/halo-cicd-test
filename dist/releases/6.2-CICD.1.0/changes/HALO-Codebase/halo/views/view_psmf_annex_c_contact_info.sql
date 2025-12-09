-- liquibase formatted sql
-- changeset HALO:1764329072311 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_psmf_annex_c_contact_info.sql
-- sqlcl_snapshot src/database/halo/views/view_psmf_annex_c_contact_info.sql:null:de4be29d2e9987f3c3d6361679bc0e35c6007ae2:create

create or replace force editionable view halo.view_psmf_annex_c_contact_info (
    "Affiliate Name",
    "Countries covered by affiliates",
    "Address",
    "City",
    "Postal code",
    "Business telephone",
    "Mailbox (Marketed)",
    "Mailbox (Clinical)",
    "Mailbox (Unblinded)",
    "master_id",
    "24 hour contact",
    "Office phone"
) as
    select
        go.master_title                          "Affiliate Name",
        nvl(ol.territories, go.master_territory) "Countries covered by affiliates",
        go.orgentities_address                   "Address",
        go.orgentities_city                      "City",
        go.orgentities_postal                    "Postal code",
        go.orgentities_phone                     "Business telephone",
        go."Mailbox (Marketed)",
        go."Mailbox (Clinical)",
        go."Mailbox (Unblinded)",
        go.master_id,
        go.orgentities_24h                       "24 hour contact",
        go.orgentities_phone                     "Office phone"
    from
        view_gom_orgentities go
        left join (
            select
                listagg(territory, '; ') within group(
                order by
                    1
                ) territories,
                organization_id
            from
                gom_orgentity_territory_link
            group by
                organization_id
        )                    ol on ol.organization_id = go.master_id
    where
        master_wf_id = 83;

