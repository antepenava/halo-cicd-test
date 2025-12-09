-- liquibase formatted sql
-- changeset HALODB:1764329213953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_pmcfpmpf_id_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_pmcfpmpf_id_delete_log_entity_id.sql:null:8ff74708e441636dab461137ae786a3c68bc88c6:create

create index halodb.idx_mir_pmcfpmpf_id_delete_log_entity_id on
    halodb.mir_pmcfpmpf_id_delete_log (
        entity_id
    );

