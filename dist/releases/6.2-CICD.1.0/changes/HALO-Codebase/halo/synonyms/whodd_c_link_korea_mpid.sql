-- liquibase formatted sql
-- changeset HALO:1764329004779 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_link_korea_mpid.sql:null:3a80f1710fe04748f80c8d6a6196af3f5edcf868:create

create or replace editionable synonym halo.whodd_c_link_korea_mpid for halodb.vw_whodd_c_link_korea_mpid;

