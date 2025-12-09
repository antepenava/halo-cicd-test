-- liquibase formatted sql
-- changeset HALO:1764328978335 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_other_organizations.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_other_organizations.sql:null:34217f3fc64aa48f2fec7507336501e47d6b38e0:create

create or replace editionable synonym halo.gom_user_other_organizations for halodb.vw_gom_user_other_organizations;

