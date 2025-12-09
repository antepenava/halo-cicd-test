-- liquibase formatted sql
-- changeset HALODB:1764329179043 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_soc_abbrev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_soc_abbrev.sql:null:2ad9bbe513f6c855c0220b129354a04768902545:create

create index halodb.idx_meddra_hierarchy_soc_abbrev on
    halodb.meddra_hierarchy (
        soc_abbrev
    );

