-- liquibase formatted sql
-- changeset HALO:1764329003741 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_link_korea_version.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_link_korea_version.sql:null:be842659a728e3227f375593a2fcd748cd630d0d:create

create or replace editionable synonym halo.whodd_b_link_korea_version for halodb.vw_whodd_b_link_korea_version;

