-- liquibase formatted sql
-- changeset HALODB:1764329096347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_halo_api_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_halo_api_entity_id.sql:null:35c1d02039dc6e913be9e427c7f5a9fc463cea14:create

create index halodb.gom_halo_api_entity_id on
    halodb.gom_halo_api (
        entity_id
    );

