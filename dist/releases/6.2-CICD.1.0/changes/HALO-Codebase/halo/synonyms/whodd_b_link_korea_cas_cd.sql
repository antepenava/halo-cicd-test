-- liquibase formatted sql
-- changeset HALO:1764329003531 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_link_korea_cas_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_link_korea_cas_cd.sql:null:b81e6013e42fbb7234b914ca716536cbb87bd7d2:create

create or replace editionable synonym halo.whodd_b_link_korea_cas_cd for halodb.vw_whodd_b_link_korea_cas_cd;

