-- liquibase formatted sql
-- changeset HALODB:1764329669010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_x_territory.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_x_territory.sql:null:741cb984c5c9209cb5e3d918213706a01e5cd06f:create

create table halodb.gom_process_master_x_territory (
    gxt_id             number default halo.gom_process_master_x_territory_seq.nextval not null enable,
    gxt_master_id      number,
    gxt_territory_id   number,
    gxt_revision       number not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    is_primary         number default 0
)
    parallel;

