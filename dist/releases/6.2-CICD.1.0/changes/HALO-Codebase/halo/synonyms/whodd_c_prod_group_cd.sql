-- liquibase formatted sql
-- changeset HALO:1764329005637 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_prod_group_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_prod_group_cd.sql:null:6b98fcee2b7454195795141a2b163a0355073342:create

create or replace editionable synonym halo.whodd_c_prod_group_cd for halodb.vw_whodd_c_prod_group_cd;

