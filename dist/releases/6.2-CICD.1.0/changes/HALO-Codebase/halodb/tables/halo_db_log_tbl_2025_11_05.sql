-- liquibase formatted sql
-- changeset HALODB:1764329677784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\halo_db_log_tbl_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/tables/halo_db_log_tbl_2025_11_05.sql:null:84b32324b256abebb833e87275d63f7c68103e9c:create

create table halodb.halo_db_log_tbl_2025_11_05 (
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

alter table halodb.halo_db_log_tbl_2025_11_05
    add constraint pk_halo_db_log_tbl_2025_11_05 primary key ( pk )
        using index enable;

