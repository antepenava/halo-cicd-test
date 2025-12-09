-- liquibase formatted sql
-- changeset HALODB:1764329732049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_type_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_type_delete_log.sql:null:341a8041769140c73b400646a8ba52b6dcfdc957:create

create table halodb.whodd_crt_jp_id_type_delete_log (
    pk                      number default ( halo.seq_whodd_crt_jp_id_type_delete_log_pk.nextval ) not null enable,
    whodd_crt_jp_id_type_id number not null enable,
    deleted_rowid           varchar2(20 char),
    deleted_by              varchar2(60 char),
    session_id              varchar2(20 char),
    deleted_timestamp       timestamp(6),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.whodd_crt_jp_id_type_delete_log
    add constraint whodd_crt_jp_id_type_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

