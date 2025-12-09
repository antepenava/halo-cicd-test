-- liquibase formatted sql
-- changeset HALODB:1764329179090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_soc_abbrev_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_soc_abbrev_u.sql:null:156521d7513a9102b4348bda6cdc77d2b5c6ebff:create

create index halodb.idx_meddra_hierarchy_soc_abbrev_u on
    halodb.meddra_hierarchy ( upper(soc_abbrev) );

