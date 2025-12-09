-- liquibase formatted sql
-- changeset HALODB:1764329730477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit_x_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit_x_delete_log.sql:null:fe1e945c9aa3aee777f8b60445ae19cc800b9335:create

create table halodb.whodd_c_unit_x_delete_log (
    pk                number default ( halo.seq_whodd_c_unit_x_delete_log_pk.nextval ) not null enable,
    whodd_c_unit_x_id number not null enable,
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.whodd_c_unit_x_delete_log
    add constraint whodd_c_unit_x_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

