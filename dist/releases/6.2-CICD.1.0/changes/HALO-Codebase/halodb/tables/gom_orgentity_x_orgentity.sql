-- liquibase formatted sql
-- changeset HALODB:1764329665571 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_orgentity_x_orgentity.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_orgentity_x_orgentity.sql:null:fb349140825b226659327beb4be46a686daa4460:create

create table halodb.gom_orgentity_x_orgentity (
    oxo_id                  number default halo.gom_orgentity_x_orgentity_seq.nextval,
    oxo_orgentity_id        number,
    oxo_orgentity_linked_id number,
    oxo_orgentity_revision  number,
    last_modified_date      timestamp(6) default current_timestamp,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
)
    parallel;

alter table halodb.gom_orgentity_x_orgentity add constraint gom_orgentity_x_orgentity_pk primary key ( oxo_id ) disable;

