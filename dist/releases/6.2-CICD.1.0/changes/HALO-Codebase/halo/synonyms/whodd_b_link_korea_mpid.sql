-- liquibase formatted sql
-- changeset HALO:1764329003605 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_link_korea_mpid.sql:null:e92c9afb148da09cf5a0ab9f9ad0ebb928599737:create

create or replace editionable synonym halo.whodd_b_link_korea_mpid for halodb.vw_whodd_b_link_korea_mpid;

