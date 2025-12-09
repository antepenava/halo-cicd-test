-- liquibase formatted sql
-- changeset HALODB:1764329940221 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_table_col_ddl_metadata.sql
-- sqlcl_snapshot src/database/halodb/views/vw_table_col_ddl_metadata.sql:null:25e3a858fb7fc9555412e555d9fa74453236c5e8:create

create or replace force editionable view halodb.vw_table_col_ddl_metadata (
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
        halodb.table_col_ddl_metadata src;

