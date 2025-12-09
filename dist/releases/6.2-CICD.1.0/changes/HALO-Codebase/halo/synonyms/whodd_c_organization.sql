-- liquibase formatted sql
-- changeset HALO:1764329005179 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_organization.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_organization.sql:null:3bebac75e2981501c4e574c41cbea3cf1b0ac79a:create

create or replace editionable synonym halo.whodd_c_organization for halodb.vw_whodd_c_organization;

