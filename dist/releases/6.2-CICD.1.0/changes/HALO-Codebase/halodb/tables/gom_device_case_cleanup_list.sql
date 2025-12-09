-- liquibase formatted sql
-- changeset HALODB:1764329648910 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_device_case_cleanup_list.sql:null:228e563f7744982d5c3b6242196aa2fd81be51f1:create

create table halodb.gom_device_case_cleanup_list (
    master_id                       number,
    revision                        number,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_device_case_cleanup_list_id number default ( halo.seq_gom_device_case_cleanup_list_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_device_case_cleanup_list
    add constraint gom_device_case_cleanup_list_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_device_case_cleanup_list
    add constraint gom_device_case_cleanup_list_revision_nn check ( revision is not null ) enable;

