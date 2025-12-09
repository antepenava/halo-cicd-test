-- liquibase formatted sql
-- changeset HALO:1764329003471 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_link_korea_cas.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_link_korea_cas.sql:null:e5cdc56b151f41604e4a5fdb428c1a590127d97f:create

create or replace editionable synonym halo.whodd_b_link_korea_cas for halodb.vw_whodd_b_link_korea_cas;

