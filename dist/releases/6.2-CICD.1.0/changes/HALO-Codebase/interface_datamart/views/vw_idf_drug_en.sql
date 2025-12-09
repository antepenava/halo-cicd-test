-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329972209 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_idf_drug_en.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_idf_drug_en.sql:null:12f9a1e30e3befed7218dcacc0e4f0ba7d6f8356:create

create or replace force editionable view interface_datamart.vw_idf_drug_en (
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
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_idf_drug_en src;

