-- liquibase formatted sql
-- changeset HALODB:1764329204851 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_delete_log_entity_id.sql:null:8dc062be80af75fa22abc522923f5c1055bf3828:create

create index halodb.idx_mir_dev_distrib_country_delete_log_entity_id on
    halodb.mir_dev_distrib_country_delete_log (
        entity_id
    );

