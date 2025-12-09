-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329965393 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_crossref.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_crossref.sql:null:f794b43cb9feffdb409e56295b90db7243866e5c:create

create or replace force editionable view interface_datamart.vw_gom_process_crossref (
    gom_process_crossref_id,
    page_id,
    master_id,
    master_revision,
    study_list,
    product_list,
    orgentity_list,
    territory_list,
    custom_1,
    custom_2,
    custom_3,
    custom_4,
    custom_5,
    child_sequence_no,
    source_rowid
) as
    select
        src.crossref_id as gom_process_crossref_id,
        src.page_id,
        src.master_id,
        src.master_revision,
        src.study_list,
        src.product_list,
        src.orgentity_list,
        src.territory_list,
        src.custom_1,
        src.custom_2,
        src.custom_3,
        src.custom_4,
        src.custom_5,
        src.child_sequence_no,
        src.rowid       as source_rowid
    from
        halodb.vw_gom_process_crossref src;

