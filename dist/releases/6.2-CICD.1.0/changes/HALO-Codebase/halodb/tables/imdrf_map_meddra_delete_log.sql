-- liquibase formatted sql
-- changeset HALODB:1764329685208 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_map_meddra_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_map_meddra_delete_log.sql:null:1eeca7a27b5e309600c29a2d9cb432f26dc7efeb:create

create table halodb.imdrf_map_meddra_delete_log (
    pk                  number default ( halo.seq_imdrf_map_meddra_delete_log_pk.nextval ) not null enable,
    imdrf_map_meddra_id number not null enable,
    deleted_rowid       varchar2(20 char),
    deleted_by          varchar2(60 char),
    session_id          varchar2(20 char),
    deleted_timestamp   timestamp(6),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.imdrf_map_meddra_delete_log
    add constraint imdrf_map_meddra_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

