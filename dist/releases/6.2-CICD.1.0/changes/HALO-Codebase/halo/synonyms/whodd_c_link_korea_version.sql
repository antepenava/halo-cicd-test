-- liquibase formatted sql
-- changeset HALO:1764329004903 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_link_korea_version.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_link_korea_version.sql:null:2e4f2be931603a0c187058075ac5cc8f7c844cf0:create

create or replace editionable synonym halo.whodd_c_link_korea_version for halodb.vw_whodd_c_link_korea_version;

