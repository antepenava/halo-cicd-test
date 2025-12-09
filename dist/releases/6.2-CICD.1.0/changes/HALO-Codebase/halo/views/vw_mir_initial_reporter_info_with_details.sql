-- liquibase formatted sql
-- changeset HALO:1764329083837 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mir_initial_reporter_info_with_details.sql
-- sqlcl_snapshot src/database/halo/views/vw_mir_initial_reporter_info_with_details.sql:null:a42b22bb3ba4d12761dd5f43dba6c284fb89b31f:create

create or replace force editionable view halo.vw_mir_initial_reporter_info_with_details (
    mir_initial_reporter_info_id,
    initial_reporter_role,
    initial_reporter_role_other,
    hc_fac_report_num,
    mir_reporter_details_id,
    contact_last_name,
    country,
    postcode,
    phone,
    email_address,
    mir_reporter_details_type_id,
    org_name,
    single_reg_num,
    contact_first_name,
    address,
    street,
    street_num,
    city,
    po_box,
    fax,
    map_org_entities_id
) as
    select
        iri.mir_initial_reporter_info_id,
        iri.initial_reporter_role,
        iri.initial_reporter_role_other,
        iri.hc_fac_report_num,
        rd.mir_reporter_details_id,
        rd.contact_last_name,
        rd.country,
        rd.postcode,
        rd.phone,
        rd.email_address,
        rd.mir_reporter_details_type_id,
        rd.org_name,
        rd.single_reg_num,
        rd.contact_first_name,
        rd.address,
        rd.street,
        rd.street_num,
        rd.city,
        rd.po_box,
        rd.fax,
        rd.map_org_entities_id
    from
             halo.mir_initial_reporter_info iri
        join halo.mir_reporter_details rd on iri.mir_reporter_details_id = rd.mir_reporter_details_id;

