-- liquibase formatted sql
-- changeset HALODB:1764329643139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_adr_import_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_adr_import_log.sql:null:ed6eaba01e0c3d9ae97d7c685d847530f599a772:create

create table halodb.gom_adr_import_log (
    batch_id              number,
    adr_number            number,
    adr_version           number,
    master_id             number,
    revision              number,
    import_status         varchar2(50 char),
    error_message         clob,
    version_json          clob,
    doc_json              clob,
    import_date           date default sysdate,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_adr_import_log_id number default ( halo.seq_gom_adr_import_log_pk.nextval ) not null enable
)
    parallel;

create unique index halodb.gom_adr_import_log_pk on
    halodb.gom_adr_import_log (
        batch_id,
        adr_number,
        adr_version
    );

alter table halodb.gom_adr_import_log
    add constraint gom_adr_import_log_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_adr_import_log
    add constraint gom_adr_import_log_pk
        primary key ( batch_id,
                      adr_number,
                      adr_version )
            using index halodb.gom_adr_import_log_pk enable;

alter table halodb.gom_adr_import_log
    add constraint gom_adr_import_log_revision_nn check ( revision is not null ) enable;

