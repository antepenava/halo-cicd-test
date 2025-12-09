-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994840 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_table_col_ddl_metadata.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_table_col_ddl_metadata.sql:null:d2c8ab623e0591e08106eb1ed90d986d5a30f2f5:create

create or replace force editionable view interface_datamart.vw_table_col_ddl_metadata (
    table_owner,
    table_name,
    column_name,
    column_name_mart,
    data_type,
    data_length,
    column_id,
    comments,
    is_dropped,
    is_duplicate,
    is_virtual,
    is_nullable,
    default_val,
    pages,
    items,
    main_page_items,
    nullified_date
) as
    select
        src.table_owner,
        src.table_name,
        src.column_name,
        src.column_name_mart,
        src.data_type,
        src.data_length,
        src.column_id,
        src.comments,
        src.is_dropped,
        src.is_duplicate,
        src.is_virtual,
        src.is_nullable,
        src.default_val,
        src.pages,
        src.items,
        src.main_page_items,
        src.nullified_date
    from
        halodb.vw_table_col_ddl_metadata src;

