-- liquibase formatted sql
-- changeset HALO:1764329004839 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_link_korea_mpid_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_link_korea_mpid_cd.sql:null:6c847fd8688155021e1a8adee81d815291defb33:create

create or replace editionable synonym halo.whodd_c_link_korea_mpid_cd for halodb.vw_whodd_c_link_korea_mpid_cd;

