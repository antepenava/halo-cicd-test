-- liquibase formatted sql
-- changeset HALO:1764329005241 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_organization_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_organization_cd.sql:null:0df51d21aa3cb9e81219a3fb37ef328aaa0cb768:create

create or replace editionable synonym halo.whodd_c_organization_cd for halodb.vw_whodd_c_organization_cd;

