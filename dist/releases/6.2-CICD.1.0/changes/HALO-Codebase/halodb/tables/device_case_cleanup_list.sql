-- liquibase formatted sql
-- changeset HALODB:1764329640284 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/tables/device_case_cleanup_list.sql:null:c2751ddd216298704d1c6145f1b081605bf91e39:create

create table halodb.device_case_cleanup_list (
    master_id number,
    version   number,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.device_case_cleanup_list
    add constraint device_case_cleanup_list_master_id_nn check ( master_id is not null ) enable;

