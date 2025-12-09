-- liquibase formatted sql
-- changeset HALODB:1764329136094 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_crossref_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_crossref_entity_id.sql:null:aeea48ed4985759f6e894295b14360501a3b35bf:create

create index halodb.idx_gom_process_crossref_entity_id on
    halodb.gom_process_crossref (
        entity_id
    );

