-- liquibase formatted sql
-- changeset HALODB:1764329187139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_soc_abbrev_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_soc_abbrev_u.sql:null:cbae05e3c113cf745bc726d9e266a161316e6d68:create

create index halodb.idx_meddra_seq_hierarchy_soc_abbrev_u on
    halodb.meddra_seq_hierarchy ( upper(soc_abbrev) );

