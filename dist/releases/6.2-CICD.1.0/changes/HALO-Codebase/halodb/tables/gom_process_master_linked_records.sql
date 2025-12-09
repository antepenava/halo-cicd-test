-- liquibase formatted sql
-- changeset HALODB:1764329667544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_linked_records.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_linked_records.sql:null:ee89008066fbb896839184c2de95659850119e64:create

create table halodb.gom_process_master_linked_records (
    id                 number default halo.gom_process_master_linked_records_seq.nextval,
    master_id          number,
    linked_master_id   number,
    link_type_id       number,
    reason             varchar2(4000 char),
    revision           number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    linked_revision    number not null disable
)
    parallel;

alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_id_nn check ( id is not null ) disable;

alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_master_id_nn check ( master_id is not null ) disable;

alter table halodb.gom_process_master_linked_records add constraint gom_process_master_linked_records_pk primary key ( id ) disable;

alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_revision_nn check ( revision is not null ) disable;

