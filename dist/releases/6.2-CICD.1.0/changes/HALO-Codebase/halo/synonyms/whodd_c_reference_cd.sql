-- liquibase formatted sql
-- changeset HALO:1764329005927 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_reference_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_reference_cd.sql:null:b6ff831df578e5fcb59aa9606d328462c739531e:create

create or replace editionable synonym halo.whodd_c_reference_cd for halodb.vw_whodd_c_reference_cd;

