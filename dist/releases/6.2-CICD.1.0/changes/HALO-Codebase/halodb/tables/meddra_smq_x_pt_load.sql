-- liquibase formatted sql
-- changeset HALODB:1764329694184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_x_pt_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_x_pt_load.sql:null:4539be1397cf14f7b00d0c5ef2392acb8e304b44:create

create table halodb.meddra_smq_x_pt_load (
    smq_id             number,
    pt_code            number,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable
)
    parallel;

