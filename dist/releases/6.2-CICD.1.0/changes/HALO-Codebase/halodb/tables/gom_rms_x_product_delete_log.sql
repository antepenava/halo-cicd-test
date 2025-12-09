-- liquibase formatted sql
-- changeset HALODB:1764329670784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rms_x_product_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rms_x_product_delete_log.sql:null:e3f4f52ef5c05c633e6c06026971d091a44a76ff:create

create table halodb.gom_rms_x_product_delete_log (
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                   number default ( halo.seq_gom_rms_x_product_delete_log_pk.nextval ) not null enable,
    gom_rms_x_product_id number not null enable
)
    parallel;

alter table halodb.gom_rms_x_product_delete_log
    add constraint gom_rms_x_product_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

