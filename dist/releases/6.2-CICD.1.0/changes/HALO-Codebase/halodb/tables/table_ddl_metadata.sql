-- liquibase formatted sql
-- changeset HALODB:1764329717393 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\table_ddl_metadata.sql
-- sqlcl_snapshot src/database/halodb/tables/table_ddl_metadata.sql:null:bb97dea9dd7e808c067071b85e0d8ba3c01fd85c:create

create table halodb.table_ddl_metadata (
    table_owner        varchar2(128 char),
    table_name         varchar2(128 char),
    table_name_mart    varchar2(128 char),
    sequence_name      varchar2(128 char),
    pk_column_name     varchar2(128 char),
    trig_pk_name       varchar2(128 char),
    trig_audit_name    varchar2(128 char),
    trig_last_mod_name varchar2(128 char),
    num_rows           number,
    last_analyzed      timestamp(6),
    main_page_num      number,
    is_in_mart         number(1, 0),
    is_root_mastered   number(1, 0),
    is_mastered        number(1, 0),
    is_audit           number(1, 0),
    is_delete_log      number(1, 0),
    is_duplicate       number(1, 0),
    is_dropped         number(1, 0),
    has_audit_trg      number(1, 0),
    has_pk_trg         number(1, 0),
    has_last_mod_trg   number(1, 0),
    has_delete_log_trg number(1, 0),
    tablespace_name    varchar2(32 char),
    logging            varchar2(10 char),
    partitioned        varchar2(10 char),
    is_in_memory       varchar2(10 char),
    comments           varchar2(4000 char),
    nullified_date     timestamp(6),
    pages              varchar2(2000 char),
    last_modified_date timestamp(6)
);

