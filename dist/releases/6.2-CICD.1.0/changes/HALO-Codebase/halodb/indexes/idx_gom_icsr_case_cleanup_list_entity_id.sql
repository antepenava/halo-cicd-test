-- liquibase formatted sql
-- changeset HALODB:1764329130063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_icsr_case_cleanup_list_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_icsr_case_cleanup_list_entity_id.sql:null:47ab1e824965ac2e72909809e6c636b09967f547:create

create index halodb.idx_gom_icsr_case_cleanup_list_entity_id on
    halodb.gom_icsr_case_cleanup_list (
        entity_id
    );

