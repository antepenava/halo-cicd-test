-- liquibase formatted sql
-- changeset HALODB:1764329680275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/tables/icsr_case_cleanup_list.sql:null:47621a3adba418becc2f2b942c7f2b35be063362:create

create table halodb.icsr_case_cleanup_list (
    master_id number,
    version   number,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.icsr_case_cleanup_list
    add constraint icsr_case_cleanup_list_master_id_nn check ( master_id is not null ) enable;

