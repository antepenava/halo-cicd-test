-- liquibase formatted sql
-- changeset HALODB:1764329655530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_d_8_r_substance_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_d_8_r_substance_delete_log.sql:null:f49bdce7532972d2f6485c91bde2d7c4f597a123:create

create table halodb.gom_e2br3_d_8_r_substance_delete_log (
    gom_e2br3_d_8_r_substance_id number not null enable,
    master_id                    number not null
        enable novalidate,
    revision                     number,
    deleted_rowid                varchar2(20 char),
    deleted_by                   varchar2(60 char),
    session_id                   varchar2(20 char),
    deleted_timestamp            timestamp(6),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                           number default ( halo.seq_gom_e2br3_d_8_r_substance_delete_log_pk.nextval ) not null enable
);

alter table halodb.gom_e2br3_d_8_r_substance_delete_log
    add constraint gom_e2br3_d_8_r_substance_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

