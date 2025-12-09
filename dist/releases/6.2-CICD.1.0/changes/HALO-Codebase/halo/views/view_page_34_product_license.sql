-- liquibase formatted sql
-- changeset HALO:1764329065424 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_34_product_license.sql
-- sqlcl_snapshot src/database/halo/views/view_page_34_product_license.sql:null:048c7d3f35769fa3a3dafc21b89895f2bab8ecb6:create

create or replace force editionable view halo.view_page_34_product_license (
    marketed_authorization_holder,
    tradename,
    license_number,
    item_number,
    procedure_type,
    procedure_number,
    rapporteur_rms,
    license_notes,
    mah_notes,
    registration_currently_on_the_market,
    product_family,
    product_family_id,
    prescription_status,
    first_launch_date,
    license_approval_obtained_date,
    region,
    api,
    therapeutic_area,
    application_status,
    eu_relevant,
    master_id,
    revision,
    current_revision
) as
    select
        (
            select
                orgentity
            from
                view_orgentities_all
            where
                orgentity_id = gpc.child_num_1
        )                                  as marketed_authorization_holder,
        gpc.child_char255_1                as tradename,
        gpc.child_char255_2                as license_number,
        gpc.child_char255_3                as item_number,
        gpc.child_char255_5                as procedure_type,
        gpc.child_char255_6                as procedure_number,
        gpc.child_char255_7                as rapporteur_rms,
        gpc.child_char255_4                as license_notes,
        gpc.child_char255_12               as mah_notes,
        gpc.child_char255_8                as registration_currently_on_the_market,
        gpc.child_char255_9                as product_family,
        gpc.child_char255_10               as product_family_id,
        gpc.child_char255_11               as prescription_status,
        gpc.child_date_1                   as first_launch_date,
        gpc.child_date_2                   as license_approval_obtained_date,
        gpc.child_char255_13               as region,
        gpc.child_char4000_6               as api,
        gpc.child_char255_15               as therapeutic_area,
        gpc.child_char255_16               as application_status,
        gom_decode_yesno(gpc.child_num_20) as eu_relevant,
        gpc.child_id                       as master_id,
        gpc.child_revision                 as revision,
        gpc.child_current_revision         as current_revision
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 34;

