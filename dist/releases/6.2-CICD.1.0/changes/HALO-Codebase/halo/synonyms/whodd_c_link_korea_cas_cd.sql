-- liquibase formatted sql
-- changeset HALO:1764329004712 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_link_korea_cas_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_link_korea_cas_cd.sql:null:d286b71a99f9b8922f0fbdb37fc5b52e8ef0f942:create

create or replace editionable synonym halo.whodd_c_link_korea_cas_cd for halodb.vw_whodd_c_link_korea_cas_cd;

