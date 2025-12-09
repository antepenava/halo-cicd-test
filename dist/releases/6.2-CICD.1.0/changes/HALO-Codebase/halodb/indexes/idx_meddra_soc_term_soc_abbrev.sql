-- liquibase formatted sql
-- changeset HALODB:1764329198943 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_soc_abbrev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_soc_abbrev.sql:null:56c085acc79e8066f6d2d1bb31ebfc23da62c31c:create

create index halodb.idx_meddra_soc_term_soc_abbrev on
    halodb.meddra_soc_term (
        soc_abbrev
    );

