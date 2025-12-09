-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329971728 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_idap_files_to_create_per_sg.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_idap_files_to_create_per_sg.sql:null:47cad45b3ac038f1d4351530a9063d04a29501f4:create

create or replace force editionable view interface_datamart.vw_idap_files_to_create_per_sg (
    file_type,
    filename_prefix,
    file_extension,
    file_type_description,
    process_order,
    source_rowid
) as
    select
        src.file_type,
        src.filename_prefix,
        src.file_extension,
        src.file_type_description,
        src.process_order,
        src.rowid as source_rowid
    from
        halodb.vw_idap_files_to_create_per_sg src;

