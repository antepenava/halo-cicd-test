-- liquibase formatted sql
-- changeset HALODB:1764329103667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_argus_code_list_mapping_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_argus_code_list_mapping_entity_id.sql:null:2daac735968ae04aa1d7345bdc8dd152e0aacbce:create

create index halodb.idx_argus_code_list_mapping_entity_id on
    halodb.argus_code_list_mapping (
        entity_id
    );

