-- liquibase formatted sql
-- changeset HALODB:1764329214042 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_pmcfpmpf_id_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_pmcfpmpf_id_entity_id.sql:null:18bc38caf5c3f07e0fde27e30ada493314574dfb:create

create index halodb.idx_mir_pmcfpmpf_id_entity_id on
    halodb.mir_pmcfpmpf_id (
        entity_id
    );

