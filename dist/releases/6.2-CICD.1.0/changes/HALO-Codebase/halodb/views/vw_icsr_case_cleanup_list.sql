-- liquibase formatted sql
-- changeset HALODB:1764329913734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/views/vw_icsr_case_cleanup_list.sql:null:d61b6eb28bd6d4615298ee22be0588a71f84b02e:create

create or replace force editionable view halodb.vw_icsr_case_cleanup_list (
    master_id,
    version
) as
    select
        master_id,
        version
    from
        halodb.icsr_case_cleanup_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

