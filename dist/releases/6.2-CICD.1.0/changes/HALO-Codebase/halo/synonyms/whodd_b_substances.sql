-- liquibase formatted sql
-- changeset HALO:1764329003950 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_substances.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_substances.sql:null:c7f163387cce2e32512f082c3d337ed03321e057:create

create or replace editionable synonym halo.whodd_b_substances for halodb.vw_whodd_b_substances;

