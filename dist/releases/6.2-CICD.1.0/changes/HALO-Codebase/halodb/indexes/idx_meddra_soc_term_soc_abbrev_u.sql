-- liquibase formatted sql
-- changeset HALODB:1764329199004 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_soc_abbrev_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_soc_abbrev_u.sql:null:742890d332ee27352de23d08e07a189faab4664a:create

create index halodb.idx_meddra_soc_term_soc_abbrev_u on
    halodb.meddra_soc_term ( upper(soc_abbrev) );

