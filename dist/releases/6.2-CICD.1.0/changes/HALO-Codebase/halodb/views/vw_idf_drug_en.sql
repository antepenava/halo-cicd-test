-- liquibase formatted sql
-- changeset HALODB:1764329915824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idf_drug_en.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idf_drug_en.sql:null:6cf5895b9275c7899b302500c83b5c59144d82ab:create

create or replace force editionable view halodb.vw_idf_drug_en (
    idf_drug_en_id,
    release_version,
    release_file_type,
    maintenance_seq,
    maintenance_time,
    maintenance_flag,
    drug_code,
    drug_name,
    jan_flag,
    inn_flag,
    loaded_timestamp,
    processed_timestamp,
    last_modified_date
) as
    select
        src.idf_drug_en_id,
        src.release_version,
        src.release_file_type,
        src.maintenance_seq,
        src.maintenance_time,
        src.maintenance_flag,
        src.drug_code,
        src.drug_name,
        src.jan_flag,
        src.inn_flag,
        src.loaded_timestamp,
        src.processed_timestamp,
        src.last_modified_date
    from
        halodb.idf_drug_en src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

