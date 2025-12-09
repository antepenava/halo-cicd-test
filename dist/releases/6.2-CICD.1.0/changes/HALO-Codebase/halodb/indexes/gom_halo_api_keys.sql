-- liquibase formatted sql
-- changeset HALODB:1764329096416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_halo_api_keys.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_halo_api_keys.sql:null:af4b3e417151fc74136e04f7d37fb420effd972e:create

create index halodb.gom_halo_api_keys on
    halodb.gom_halo_api (
        api_module,
        api_group,
        api_endpoint,
        api_method
    );

