-- liquibase formatted sql
-- changeset HALODB:1764329720527 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_countries_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_countries_delete_log.sql:null:b6f56b09fb7b52da3f40a0881772ada08168c83b:create

create table halodb.whodd_b_countries_delete_log (
    pk                   number default ( halo.seq_whodd_b_countries_delete_log_pk.nextval ) not null enable,
    whodd_b_countries_id number not null enable,
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.whodd_b_countries_delete_log
    add constraint whodd_b_countries_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

