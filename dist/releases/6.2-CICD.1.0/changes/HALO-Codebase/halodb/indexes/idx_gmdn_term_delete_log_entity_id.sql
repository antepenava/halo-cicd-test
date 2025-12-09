-- liquibase formatted sql
-- changeset HALODB:1764329106306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_delete_log_entity_id.sql:null:1755f4ff69350ea13cd930677370320eed5824e7:create

create index halodb.idx_gmdn_term_delete_log_entity_id on
    halodb.gmdn_term_delete_log (
        entity_id
    );

