-- liquibase formatted sql
-- changeset HALODB:1764329717234 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\table_col_ddl_metadata.sql
-- sqlcl_snapshot src/database/halodb/tables/table_col_ddl_metadata.sql:null:daae2da14c552725f7a3f48e879d5295919b0533:create

create table halodb.table_col_ddl_metadata (
    table_owner        varchar2(128 char) not null enable,
    table_name         varchar2(128 char) not null enable,
    column_name_mart   varchar2(100 char),
    column_name        varchar2(128 char) not null enable,
    data_type          varchar2(128 char),
    data_length        number not null enable,
    column_id          number,
    comments           varchar2(4000 char),
    is_dropped         number(1, 0),
    pages              varchar2(2000 char),
    items              varchar2(2000 char),
    main_page_items    varchar2(2000 char),
    nullified_date     timestamp(6),
    is_duplicate       number(1, 0),
    is_natural_key     number(1, 0),
    is_surrogate_key   number(1, 0),
    is_parent_key      number(1, 0),
    last_modified_date timestamp(6),
    is_virtual         number(1, 0),
    default_val        varchar2(4000 char),
    is_nullable        number(1, 0)
)
    parallel;

