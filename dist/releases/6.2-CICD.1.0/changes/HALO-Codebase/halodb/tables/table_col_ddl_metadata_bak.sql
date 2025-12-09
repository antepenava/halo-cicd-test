-- liquibase formatted sql
-- changeset HALODB:1764329717298 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\table_col_ddl_metadata_bak.sql
-- sqlcl_snapshot src/database/halodb/tables/table_col_ddl_metadata_bak.sql:null:523a87866388473c7228a92f66a6072c3726df9a:create

create table halodb.table_col_ddl_metadata_bak (
    table_owner varchar2(128 char) not null enable,
    table_name  varchar2(128 char) not null enable,
    name_mart   varchar2(100 char),
    column_name varchar2(128 char) not null enable,
    data_type   varchar2(128 char),
    data_length number not null enable,
    nullable    varchar2(128 char),
    column_id   number,
    comments    varchar2(4000 char),
    is_dropped  number(1, 0),
    pages       varchar2(2000 char),
    items       varchar2(2000 char)
);

