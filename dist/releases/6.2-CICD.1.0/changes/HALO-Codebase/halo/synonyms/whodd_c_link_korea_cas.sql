-- liquibase formatted sql
-- changeset HALO:1764329004649 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_link_korea_cas.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_link_korea_cas.sql:null:72bf072f55e52fb2a04e165273abc4148f9f2840:create

create or replace editionable synonym halo.whodd_c_link_korea_cas for halodb.vw_whodd_c_link_korea_cas;

