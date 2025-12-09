-- liquibase formatted sql
-- changeset HALODB:1764329697206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_dev_nb_id_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_dev_nb_id_num_delete_log.sql:null:b69c4d4e98fec90139ec77c8f77a679f21bafc5d:create

create table halodb.mir_dev_nb_id_num_delete_log (
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mir_dev_nb_id_num_id number not null enable,
    pk                   number default ( halo.seq_mir_dev_nb_id_num_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.mir_dev_nb_id_num_delete_log
    add constraint mir_dev_nb_id_num_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

