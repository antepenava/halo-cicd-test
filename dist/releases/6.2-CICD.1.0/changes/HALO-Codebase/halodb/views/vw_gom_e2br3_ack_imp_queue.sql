-- liquibase formatted sql
-- changeset HALODB:1764329892555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_ack_imp_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_ack_imp_queue.sql:null:d64dcf64a1e5a723c538289f6ba1a2f99962cd25:create

create or replace force editionable view halodb.vw_gom_e2br3_ack_imp_queue (
    xml_record_id,
    xml_file_name,
    xml_data,
    xml_load_date,
    subm_master_id,
    processed,
    entity_id
) as
    select
        src.xml_record_id,
        src.xml_file_name,
        src.xml_data,
        src.xml_load_date,
        src.subm_master_id,
        src.processed,
        src.entity_id
    from
        halodb.gom_e2br3_ack_imp_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

