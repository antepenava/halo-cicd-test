-- liquibase formatted sql
-- changeset HALODB:1764329690269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_pt_gender_specific_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_pt_gender_specific_delete_log.sql:null:20719acc750bb577c3d87f2960574c080607be27:create

create table halodb.meddra_pt_gender_specific_delete_log (
    pk                           number default ( halo.seq_meddra_pt_gender_specific_delete_log_pk.nextval ) not null enable,
    meddra_pt_gender_specific_id number,
    deleted_rowid                varchar2(20 char),
    deleted_by                   varchar2(60 char),
    session_id                   varchar2(20 char),
    deleted_timestamp            timestamp(6),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    )
);

