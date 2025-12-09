-- liquibase formatted sql
-- changeset HALO:1764329006213 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_substance.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_substance.sql:null:7cbad8739534e117b7245f0da35e53ea634f52a5:create

create or replace editionable synonym halo.whodd_c_substance for halodb.vw_whodd_c_substance;

