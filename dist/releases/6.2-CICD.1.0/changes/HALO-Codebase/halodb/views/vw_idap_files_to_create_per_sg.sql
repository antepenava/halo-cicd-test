-- liquibase formatted sql
-- changeset HALODB:1764329915303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idap_files_to_create_per_sg.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idap_files_to_create_per_sg.sql:null:cc951ae670450882d1d159a5ae1d2fc89642b1c2:create

create or replace force editionable view halodb.vw_idap_files_to_create_per_sg (
    file_type,
    file_type_description,
    filename_prefix,
    file_extension,
    process_order
) as
    select
        src.file_type,
        src.file_type_description,
        src.filename_prefix,
        src.file_extension,
        src.process_order
    from
        halodb.idap_files_to_create_per_sg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

