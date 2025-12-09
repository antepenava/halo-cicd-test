-- liquibase formatted sql
-- changeset HALO:1764329028878 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_contact_persons.sql
-- sqlcl_snapshot src/database/halo/views/view_contact_persons.sql:null:84a5a63dac6e5c896a18d6ff1be8f2a803db5e39:create

create or replace force editionable view halo.view_contact_persons (
    "Affiliate Country",
    "Affiliate Name",
    "Name",
    "Email",
    "Phone",
    "Mobile",
    "Mailbox (Marketed)",
    "Mailbox (Clinical)",
    "Mailbox (Unblinded)",
    "Country",
    "Role",
    "Agreement contact",
    "master_id"
) as
    select
        go.country          as "Affiliate Country",
        go.master_title     as "Affiliate Name",
        gu.user_fullname    as "Name",
        gu.user_email       "Email",
        gu.user_phone       "Phone",
        gu.user_mobile      "Mobile",
        go."Mailbox (Marketed)",
        go."Mailbox (Clinical)",
        go."Mailbox (Unblinded)",
        gu.country          as "Country",
        gu.usergroup_name   "Role",
        go.orgentities_name "Agreement contact",
        go.master_id
    from
        view_gom_orgentities go
        left join view_useroverview    gu on gu.orgentities_id = go.orgentities_id
    where
        go.master_wf_id = 83 -- Internal entities
        ;

