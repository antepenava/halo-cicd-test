-- liquibase formatted sql
-- changeset HALO:1764329008291 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg.sql:null:89dfd2f42fa0f9db4a28c65617e57b28ad8ab502:create

create or replace editionable synonym halo.whodd_sdg for halodb.vw_whodd_sdg;

