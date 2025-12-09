-- liquibase formatted sql
-- changeset HALODB:1764329179186 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_soc_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_soc_name.sql:null:7ce4f33e5a57dd6b1150e4cdc0943cdb28b6045d:create

create index halodb.idx_meddra_hierarchy_soc_name on
    halodb.meddra_hierarchy (
        soc_name
    );

