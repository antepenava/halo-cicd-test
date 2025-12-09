-- liquibase formatted sql
-- changeset HALODB:1764329695438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_x_collection_delete_log.sql:null:6159af60053b4016a1152918b1cadd4e4619ac8e:create

create table halodb.meddra_x_collection_delete_log (
    deleted_rowid          varchar2(20 char),
    deleted_by             varchar2(60 char),
    session_id             varchar2(20 char),
    deleted_timestamp      timestamp(6),
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    collection_id          number not null enable,
    collection_revision    number,
    meddra_x_collection_id number not null
        enable novalidate,
    pk                     number default ( halo.seq_meddra_x_collection_delete_log_pk.nextval ) not null enable
)
    parallel;

