-- liquibase formatted sql
-- changeset HALODB:1764329677127 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\halo_db_log_tbl_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/tables/halo_db_log_tbl_2025_10_29.sql:null:53494f94117ce93380bf8b113ceca7c4819f9a95:create

create table halodb.halo_db_log_tbl_2025_10_29 (
    pk             number not null enable,
    log_timestamp  timestamp(6) not null enable,
    module_name    varchar2(100 char) not null enable,
    user_name      varchar2(128 char) not null enable,
    package_name   varchar2(128 char),
    procedure_name varchar2(128 char) not null enable,
    log_level      number not null enable,
    log_text       varchar2(4000 char) not null enable,
    session_id     varchar2(30 char) not null enable,
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.halo_db_log_tbl_2025_10_29
    add constraint pk_halo_db_log_tbl_2025_10_29 primary key ( pk )
        using index enable;

